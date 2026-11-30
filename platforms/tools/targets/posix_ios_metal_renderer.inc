/*
 * posix_ios_metal_renderer.inc
 *
 * Native half of HmjeGraphics' flat GPU command ABI for iOS.  The HMJE side
 * owns display-list decoding and falls back by replaying the complete frame on
 * the CPU whenever any command returns ENOSYS.  Consequently this backend must
 * keep BEGIN..END atomic: no target command buffer is committed before END,
 * and ABORT only drops the uncommitted transaction.
 *
 * Keep this file included by posix_ios_window.m rather than compiling it as a
 * separate translation unit.  It deliberately reuses that file's UIKit-owned
 * g_device/g_queue/g_metal_layer and ensure_window(), while keeping renderer
 * state away from input recovery and bundle-font code.
 */

#include <limits.h>
#include <stdio.h>
#include <stdatomic.h>

#define HMJE_IOS_GPU_BEGIN 1
#define HMJE_IOS_GPU_CLIP 2
#define HMJE_IOS_GPU_UPLOAD_GLYPH 3
#define HMJE_IOS_GPU_DRAW 4
#define HMJE_IOS_GPU_IMAGE_BLIT 5
#define HMJE_IOS_GPU_END_PRESENT 6
#define HMJE_IOS_GPU_ABORT 7
#define HMJE_IOS_GPU_SCROLL_SHIFT 8
#define HMJE_IOS_GPU_COMPOSITE_TARGET 9
#define HMJE_IOS_GPU_GRADIENT_FILL 11
#define HMJE_IOS_GPU_IMAGE_SCALE_BLIT 12
#define HMJE_IOS_GPU_LAYER_BEGIN 13
#define HMJE_IOS_GPU_LAYER_END 14
#define HMJE_IOS_GPU_PLANAR_SHIFT 15

#define HMJE_IOS_GPU_LAYER_MAX 8
#define HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT HMJE_IOS_METAL_MAX_FRAMES_IN_FLIGHT

#include "metal_geometry.inc"
typedef HmjeMetalGpuUniforms HmjeIosGpuUniforms;

static id<MTLTexture> g_ios_gpu_screen_target = nil;
static id<MTLTexture> g_ios_gpu_background_target = nil;
static id<MTLTexture>
    g_ios_gpu_scroll_scratch[HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT] = {nil};
static id<MTLTexture> g_ios_gpu_glyph = nil;
static id<MTLRenderPipelineState> g_ios_gpu_shape_pipeline = nil;
static id<MTLRenderPipelineState> g_ios_gpu_glyph_pipeline = nil;
static id<MTLRenderPipelineState> g_ios_gpu_image_pipeline = nil;
static id<MTLRenderPipelineState> g_ios_gpu_layer_pipeline = nil;
static id<MTLRenderPipelineState> g_ios_gpu_gradient_pipeline = nil;

/* Layer and scroll textures are mutable GPU scratch.  A single pool is unsafe
 * once command buffers overlap: later frames can encode writes to a resource
 * still sampled by an earlier frame.  Give every in-flight transaction its own
 * exact-size depth pool. */
static id<MTLTexture>
    g_ios_gpu_layer_texture[HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT]
                           [HMJE_IOS_GPU_LAYER_MAX] = {{nil}};
static id<MTLTexture> g_ios_gpu_layer_saved_target[HMJE_IOS_GPU_LAYER_MAX] = {nil};
static MTLScissorRect g_ios_gpu_layer_saved_clip[HMJE_IOS_GPU_LAYER_MAX];
static u64 g_ios_gpu_layer_x[HMJE_IOS_GPU_LAYER_MAX];
static u64 g_ios_gpu_layer_y[HMJE_IOS_GPU_LAYER_MAX];
static u64 g_ios_gpu_layer_width[HMJE_IOS_GPU_LAYER_MAX];
static u64 g_ios_gpu_layer_height[HMJE_IOS_GPU_LAYER_MAX];
static u64 g_ios_gpu_layer_alpha[HMJE_IOS_GPU_LAYER_MAX];

static id<MTLCommandBuffer> g_ios_gpu_commands = nil;
static id<MTLRenderCommandEncoder> g_ios_gpu_render_encoder = nil;
static MTLScissorRect g_ios_gpu_clip = {0, 0, 1, 1};
static int g_ios_gpu_current_target = 0;
static int g_ios_gpu_layer_depth = 0;
static int g_ios_gpu_layer_transformed[HMJE_IOS_GPU_LAYER_MAX];
static int g_ios_gpu_layer_alpha_mask[8];
static BOOL hmje_ios_gpu_alpha_target(void) {
    for(int i=0;i<g_ios_gpu_layer_depth;++i)if(g_ios_gpu_layer_transformed[i])return YES;
    return NO;
}
/* Fully clipped layers stay inside the Metal transaction but do not allocate
 * textures. Commands are consumed until the matching layer end. */
static int g_ios_gpu_skipped_layer_depth = 0;
static BOOL g_ios_gpu_screen_needs_clear = YES;
static BOOL g_ios_gpu_background_needs_clear = YES;
static BOOL g_ios_gpu_needs_clear_before_transaction = YES;
static BOOL g_ios_gpu_transaction_has_permit = NO;
static int g_ios_gpu_transaction_slot = -1;
static atomic_uint g_ios_gpu_free_frame_slots =
    ATOMIC_VAR_INIT((1u << HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) - 1u);
/* Explicit resource ownership makes upload lifetime independent of Metal's
 * retainedReferences default and of glyph-cache collision replacement. */
static NSMutableArray *g_ios_gpu_transaction_resources = nil;
/* Completion handlers run off the HMJE app thread.  Keep only a target bitmask
 * atomic there; the ordinary renderer state remains single-thread-owned. */
static atomic_uint g_ios_gpu_async_failed_targets = ATOMIC_VAR_INIT(0);
static atomic_bool g_ios_gpu_debug_reported = ATOMIC_VAR_INIT(false);

#include "metal_glyph_cache.inc"

static id<MTLTexture> hmje_ios_gpu_active_target(void) {
    if (g_ios_gpu_layer_depth > 0) {
        if (g_ios_gpu_transaction_slot < 0 ||
            g_ios_gpu_transaction_slot >= HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) return nil;
        return g_ios_gpu_layer_texture[g_ios_gpu_transaction_slot]
                                      [g_ios_gpu_layer_depth - 1];
    }
    return g_ios_gpu_current_target == 1
        ? g_ios_gpu_background_target : g_ios_gpu_screen_target;
}

static BOOL *hmje_ios_gpu_root_needs_clear_flag(void) {
    return g_ios_gpu_current_target == 1
        ? &g_ios_gpu_background_needs_clear : &g_ios_gpu_screen_needs_clear;
}

static void hmje_ios_gpu_mark_active_initialized(void) {
    if (g_ios_gpu_layer_depth == 0) {
        *hmje_ios_gpu_root_needs_clear_flag() = NO;
    }
}

#define HMJE_METAL_IMAGE_SAMPLER
#include "metal_pipeline.inc"
#include "metal_curve.inc"
#undef HMJE_METAL_IMAGE_SAMPLER

/* GPU_COMMAND_GRADIENT_FILL: HmjeGraphics의 CPU 기준과 같은 균등 정지점
 * 보간과 rounded-box coverage를 한 Metal pass에서 계산한다. */
static const char *hmje_ios_gpu_gradient_msl =
"#include <metal_stdlib>\n"
"using namespace metal;\n"
"struct GU{float2 origin;float2 size;float2 viewport;float2 misc;float4 params;float4 colors[8];};\n"
"struct O{float4 position [[position]];};\n"
"float sd(float2 l,float2 s,float r){float2 h=s*.5;float2 q=abs(l-h)-h+r;return length(max(q,float2(0)))+min(max(q.x,q.y),0.)-r;}\n"
"vertex O vs(uint i [[vertex_id]],constant GU&u [[buffer(0)]]){float2 q=float2(float(i&1u),float((i>>1u)&1u));float2 p=u.origin+q*u.size;O o;o.position=float4(p.x/u.viewport.x*2.-1.,1.-p.y/u.viewport.y*2.,0.,1.);return o;}\n"
"fragment float4 fs(O i [[stage_in]],constant GU&u [[buffer(0)]]){float2 l=i.position.xy-u.origin;float x=floor(l.x),y=floor(l.y);int d=int(u.misc.x+.5),n=int(u.misc.y+.5);float p=d==1?y:(d==3?x+y:x);float den=d==1?(u.size.y-1.):(d==3?((u.size.x-1.)+(u.size.y-1.)):(u.size.x-1.));float t=den>0.?clamp(p/den,0.,1.):0.;float s=t*float(n-1);int k=clamp(int(floor(s)),0,n-2);float4 c=round(u.colors[k]+(u.colors[k+1]-u.colors[k])*(s-float(k)));uint cov=uint(saturate(.5-sd(l,u.size,u.params.x))*255.);uint a=(cov*uint(c.a))/255u;return float4(c.rgb/255.,float(a)/255.);}\n";

typedef HmjeMetalGpuGradientUniforms HmjeIosGpuGradientUniforms;

static void hmje_ios_gpu_set_blending(MTLRenderPipelineColorAttachmentDescriptor *attachment,
                                      BOOL enabled) {
    attachment.blendingEnabled = enabled;
    if (!enabled) return;
    attachment.rgbBlendOperation = MTLBlendOperationAdd;
    attachment.sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
    attachment.destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
    attachment.alphaBlendOperation = MTLBlendOperationAdd;
    /* HMJE's screen targets are canonical XRGB, so their stored alpha stays 0. */
    attachment.sourceAlphaBlendFactor = MTLBlendFactorZero;
    attachment.destinationAlphaBlendFactor = MTLBlendFactorZero;
}

static BOOL hmje_ios_gpu_prepare_pipelines(void) {
    return hmje_metal_gpu_prepare_pipelines(g_device, &g_ios_gpu_shape_pipeline,
        &g_ios_gpu_glyph_pipeline, &g_ios_gpu_image_pipeline, &g_ios_gpu_layer_pipeline,
        "posix-ios-gpu");
}

static BOOL hmje_ios_gpu_prepare_gradient_pipeline(void) {
    if (g_ios_gpu_gradient_pipeline != nil) return YES;
    NSError *error = nil;
    id<MTLLibrary> library = [g_device
        newLibraryWithSource:[NSString stringWithUTF8String:hmje_ios_gpu_gradient_msl]
                     options:nil error:&error];
    if (library == nil) {
        fprintf(stderr, "posix-ios-gpu: 그라디언트 셰이더 컴파일 실패: %s\n",
                error.localizedDescription.UTF8String ?: "알 수 없는 오류");
        return NO;
    }
    MTLRenderPipelineDescriptor *description = [MTLRenderPipelineDescriptor new];
    description.vertexFunction = [library newFunctionWithName:@"vs"];
    description.fragmentFunction = [library newFunctionWithName:@"fs"];
    description.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    hmje_ios_gpu_set_blending(description.colorAttachments[0], YES);
    g_ios_gpu_gradient_pipeline =
        hmje_metal_new_pipeline(g_device, description, &error);
    if (g_ios_gpu_gradient_pipeline == nil) {
        fprintf(stderr, "posix-ios-gpu: 그라디언트 파이프라인 생성 실패: %s\n",
                error.localizedDescription.UTF8String ?: "알 수 없는 오류");
    }
    return g_ios_gpu_gradient_pipeline != nil;
}

static void hmje_ios_gpu_end_render_encoder(void) {
    if (g_ios_gpu_render_encoder != nil) {
        [g_ios_gpu_render_encoder endEncoding];
        g_ios_gpu_render_encoder = nil;
    }
}

static i64 hmje_ios_gpu_gradient_fill(const u64 *request, u64 length) {
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (length != 120 || request == NULL || g_ios_gpu_commands == nil || target == nil ||
        !hmje_ios_gpu_prepare_gradient_pipeline()) return HMJE_POSIX_ENOSYS_LOCAL;

    HmjeIosGpuGradientUniforms uniforms = {{0}};
    _Static_assert(sizeof(HmjeIosGpuGradientUniforms) == 176, "HMJE gradient uniform ABI");
    if (!hmje_policy_gpu_gradient((uint64_t)(uintptr_t)request, target.width,
        target.height, (uint64_t)(uintptr_t)&uniforms)) return 1;

    hmje_ios_gpu_end_render_encoder();
    BOOL clear = g_ios_gpu_layer_depth == 0 && *hmje_ios_gpu_root_needs_clear_flag();
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = target;
    pass.colorAttachments[0].loadAction = clear ? MTLLoadActionClear : MTLLoadActionLoad;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> encoder =
        [g_ios_gpu_commands renderCommandEncoderWithDescriptor:pass];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    if (g_ios_gpu_clip.width > 0 && g_ios_gpu_clip.height > 0)
        [encoder setScissorRect:g_ios_gpu_clip];
    [encoder setRenderPipelineState:hmje_metal_pipeline(g_ios_gpu_gradient_pipeline,hmje_ios_gpu_alpha_target())];
    [encoder setVertexBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [encoder endEncoding];
    if (clear) *hmje_ios_gpu_root_needs_clear_flag() = NO;
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static int hmje_ios_gpu_take_frame_slot(void) {
    unsigned available = atomic_load_explicit(&g_ios_gpu_free_frame_slots,
                                              memory_order_acquire);
    while (available != 0) {
        unsigned bit = available & (0u - available);
        unsigned desired = available & ~bit;
        if (atomic_compare_exchange_weak_explicit(&g_ios_gpu_free_frame_slots,
                                                  &available, desired,
                                                  memory_order_acq_rel,
                                                  memory_order_acquire)) {
            return __builtin_ctz(bit);
        }
    }
    return -1;
}

static void hmje_ios_gpu_release_frame_slot(int slot) {
    if (slot < 0 || slot >= HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) return;
    atomic_fetch_or_explicit(&g_ios_gpu_free_frame_slots, 1u << slot,
                             memory_order_release);
}

static void hmje_ios_gpu_hold_resource(id resource) {
    if (resource != nil && g_ios_gpu_transaction_resources != nil) {
        [g_ios_gpu_transaction_resources addObject:resource];
    }
}

static id<MTLRenderCommandEncoder> hmje_ios_gpu_encoder(void) {
    if (g_ios_gpu_render_encoder != nil) return g_ios_gpu_render_encoder;
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (target == nil || g_ios_gpu_commands == nil) return nil;

    BOOL clear = g_ios_gpu_layer_depth == 0 && *hmje_ios_gpu_root_needs_clear_flag();
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = target;
    pass.colorAttachments[0].loadAction = clear ? MTLLoadActionClear : MTLLoadActionLoad;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    g_ios_gpu_render_encoder = [g_ios_gpu_commands renderCommandEncoderWithDescriptor:pass];
    if (g_ios_gpu_render_encoder == nil) return nil;
    if (clear) *hmje_ios_gpu_root_needs_clear_flag() = NO;
    if (g_ios_gpu_clip.width > 0 && g_ios_gpu_clip.height > 0) {
        [g_ios_gpu_render_encoder setScissorRect:g_ios_gpu_clip];
    }
    return g_ios_gpu_render_encoder;
}

/* A layer may be the first operation on a newly allocated root target.  Clear
 * before copying it; otherwise the layer snapshot reads undefined pixels. */
static BOOL hmje_ios_gpu_ensure_root_initialized(void) {
    if (g_ios_gpu_layer_depth > 0 || !*hmje_ios_gpu_root_needs_clear_flag()) return YES;
    hmje_ios_gpu_end_render_encoder();
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (target == nil || g_ios_gpu_commands == nil) return NO;
    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = target;
    pass.colorAttachments[0].loadAction = MTLLoadActionClear;
    pass.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> encoder =
        [g_ios_gpu_commands renderCommandEncoderWithDescriptor:pass];
    if (encoder == nil) return NO;
    [encoder endEncoding];
    *hmje_ios_gpu_root_needs_clear_flag() = NO;
    return YES;
}

static i64 hmje_ios_gpu_begin(const u64 *request, u64 length) {
    if ((length != 16 && length != 24) || request == NULL || g_ios_gpu_commands != nil) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    const char *enabled = getenv("HMJE_POSIX_GPU");
    if (enabled != NULL && strcmp(enabled, "0") == 0) return HMJE_POSIX_ENOSYS_LOCAL;

    ensure_window();
    u64 width = request[0], height = request[1];
    int target_index = length == 24 && request[2] == 1 ? 1 : 0;
    if (g_device == nil || g_queue == nil || g_metal_layer == nil || width == 0 || height == 0 ||
        width > (u64)NSUIntegerMax || height > (u64)NSUIntegerMax ||
        !hmje_ios_gpu_prepare_pipelines()) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }

    g_ios_gpu_current_target = target_index;
    __strong id<MTLTexture> *slot = target_index == 1
        ? &g_ios_gpu_background_target : &g_ios_gpu_screen_target;
    BOOL *needs_clear = target_index == 1
        ? &g_ios_gpu_background_needs_clear : &g_ios_gpu_screen_needs_clear;

    /* GPU execution errors are asynchronous once END stops waiting.  Consume
     * only this target's failure and reject one BEGIN: the HMJE renderer then
     * clears its own target-synchronized flag and presents the always-current
     * CPU canvas.  The following GPU attempt is necessarily a full resync;
     * merely clearing the native texture here would corrupt a partial frame. */
    unsigned failed_target_bit = target_index == 1 ? 2u : 1u;
    unsigned prior_failures = atomic_fetch_and_explicit(&g_ios_gpu_async_failed_targets,
                                                        ~failed_target_bit,
                                                        memory_order_acq_rel);
    if ((prior_failures & failed_target_bit) != 0) {
        *needs_clear = YES;
        return HMJE_POSIX_ENOSYS_LOCAL;
    }

    if (*slot == nil || (u64)(*slot).width != width || (u64)(*slot).height != height) {
        id<MTLTexture> previous = *slot;
        MTLTextureDescriptor *description = [MTLTextureDescriptor
            texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                     width:(NSUInteger)width
                                    height:(NSUInteger)height
                                 mipmapped:NO];
        description.usage = MTLTextureUsageRenderTarget | MTLTextureUsageShaderRead;
        description.storageMode = MTLStorageModePrivate;
        id<MTLTexture> replacement = [g_device newTextureWithDescriptor:description];
        if (replacement == nil) return HMJE_POSIX_ENOSYS_LOCAL;
        *slot = replacement;
        *needs_clear = YES;

        if (previous != nil) {
            id<MTLCommandBuffer> copy_commands = [g_queue commandBuffer];
            id<MTLBlitCommandEncoder> blit = [copy_commands blitCommandEncoder];
            NSUInteger copy_width = MIN(previous.width, replacement.width);
            NSUInteger copy_height = MIN(previous.height, replacement.height);
            if (copy_commands != nil && blit != nil && copy_width > 0 && copy_height > 0) {
                [blit copyFromTexture:previous sourceSlice:0 sourceLevel:0
                         sourceOrigin:MTLOriginMake(0, 0, 0)
                           sourceSize:MTLSizeMake(copy_width, copy_height, 1)
                            toTexture:replacement destinationSlice:0 destinationLevel:0
                    destinationOrigin:MTLOriginMake(0, 0, 0)];
                [blit endEncoding];
                [copy_commands commit];
                /* Same queue ordering makes this visible to the new transaction. */
                *needs_clear = NO;
            }
        }
    }

    /* Acquire before encoding and before END asks CAMetalLayer for a drawable;
     * this is the usual triple-buffer bound, rather than letting nextDrawable
     * become an accidental fourth-frame throttle. */
    if (!hmje_ios_metal_take_in_flight_permit()) return HMJE_POSIX_ENOSYS_LOCAL;
    g_ios_gpu_transaction_has_permit = YES;
    g_ios_gpu_transaction_slot = hmje_ios_gpu_take_frame_slot();
    if (g_ios_gpu_transaction_slot < 0) {
        hmje_ios_metal_release_in_flight_permit();
        g_ios_gpu_transaction_has_permit = NO;
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    g_ios_gpu_commands = [g_queue commandBuffer];
    if (g_ios_gpu_commands == nil) {
        hmje_ios_gpu_release_frame_slot(g_ios_gpu_transaction_slot);
        g_ios_gpu_transaction_slot = -1;
        hmje_ios_metal_release_in_flight_permit();
        g_ios_gpu_transaction_has_permit = NO;
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    g_ios_gpu_transaction_resources = [NSMutableArray array];
    if (g_ios_gpu_transaction_resources == nil) {
        g_ios_gpu_commands = nil;
        hmje_ios_gpu_release_frame_slot(g_ios_gpu_transaction_slot);
        g_ios_gpu_transaction_slot = -1;
        hmje_ios_metal_release_in_flight_permit();
        g_ios_gpu_transaction_has_permit = NO;
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    hmje_ios_gpu_hold_resource(*slot);
    g_ios_gpu_render_encoder = nil;
    g_ios_gpu_glyph = nil;
    g_ios_gpu_layer_depth = 0;
    g_ios_gpu_skipped_layer_depth = 0;
    g_ios_gpu_clip = (MTLScissorRect){0, 0, (NSUInteger)width, (NSUInteger)height};
    g_ios_gpu_needs_clear_before_transaction = *needs_clear;
    return 1;
}

static i64 hmje_ios_gpu_set_clip(const u64 *request, u64 length) {
    if (length != 32 || request == NULL || g_ios_gpu_commands == nil) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (target == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    hmje_policy_gpu_clip((uint64_t)(uintptr_t)request, target.width, target.height,
        (uint64_t)(uintptr_t)&g_ios_gpu_clip);
    if (g_ios_gpu_render_encoder != nil && g_ios_gpu_clip.width > 0 &&
        g_ios_gpu_clip.height > 0) {
        [g_ios_gpu_render_encoder setScissorRect:g_ios_gpu_clip];
    }
    return 1;
}

static i64 hmje_ios_gpu_upload_glyph(const u64 *request, u64 length) {
    if (length != 32 || request == NULL || g_ios_gpu_commands == nil)
        return HMJE_POSIX_ENOSYS_LOCAL;
    g_ios_gpu_glyph = hmje_metal_glyph_texture(g_device,
        (const unsigned char *)(uintptr_t)request[0], request[1], request[2], request[3]);
    if (g_ios_gpu_glyph == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    hmje_ios_gpu_hold_resource(g_ios_gpu_glyph);
    return 1;
}

static i64 hmje_ios_gpu_draw(const u64 *request, u64 length) {
    return hmje_metal_gpu_draw(request, length, g_ios_gpu_commands, g_ios_gpu_clip,
        g_ios_gpu_glyph, hmje_ios_gpu_active_target, hmje_ios_gpu_encoder,
        hmje_metal_pipeline(g_ios_gpu_shape_pipeline,hmje_ios_gpu_alpha_target()), hmje_metal_pipeline(g_ios_gpu_glyph_pipeline,hmje_ios_gpu_alpha_target()));
}


static i64 hmje_ios_gpu_image_blit(const u64 *request, u64 length) {
    if (length != 80 || request == NULL || g_ios_gpu_commands == nil || request[0] == 0) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (target == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    u64 source_width = request[1], source_height = request[2], source_pitch = request[3];
    i64 destination_x = (i64)request[8], destination_y = (i64)request[9];
    if (source_height != 0 && source_pitch > UINT64_MAX / source_height) return HMJE_POSIX_ENOSYS_LOCAL;
    if (source_width > UINT64_MAX / 4 || source_pitch < source_width * 4 ||
        source_pitch > (u64)NSUIntegerMax) return HMJE_POSIX_ENOSYS_LOCAL;
    u64 source_x = request[4], source_y = request[5];
    u64 copy_width = request[6], copy_height = request[7];
    if (!hmje_metal_gpu_crop_copy(source_width, source_height, (u64)target.width,
                                (u64)target.height, g_ios_gpu_clip, &source_x, &source_y,
                                &copy_width, &copy_height, &destination_x, &destination_y)) {
        return 1;
    }
    if (copy_width > (u64)NSUIntegerMax || copy_height > (u64)NSUIntegerMax) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }

    /* A temporary shared texture accepts arbitrary source pitch and avoids the
     * buffer-to-texture row-alignment restrictions that differ by Metal GPU. */
    MTLTextureDescriptor *description = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                 width:(NSUInteger)copy_width
                                height:(NSUInteger)copy_height
                             mipmapped:NO];
    description.usage = MTLTextureUsageShaderRead;
    description.storageMode = MTLStorageModeShared;
    id<MTLTexture> upload = [g_device newTextureWithDescriptor:description];
    if (upload == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    hmje_ios_gpu_hold_resource(upload);
    const unsigned char *source = (const unsigned char *)(uintptr_t)request[0]
        + source_y * source_pitch + source_x * 4;
    [upload replaceRegion:MTLRegionMake2D(0, 0, (NSUInteger)copy_width,
                                          (NSUInteger)copy_height)
             mipmapLevel:0 withBytes:source bytesPerRow:(NSUInteger)source_pitch];

    hmje_ios_gpu_end_render_encoder();
    id<MTLBlitCommandEncoder> encoder = [g_ios_gpu_commands blitCommandEncoder];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder copyFromTexture:upload sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake(0, 0, 0)
                  sourceSize:MTLSizeMake((NSUInteger)copy_width, (NSUInteger)copy_height, 1)
                   toTexture:target destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake((NSUInteger)destination_x,
                                           (NSUInteger)destination_y, 0)];
    [encoder endEncoding];
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static i64 hmje_ios_gpu_image_scale_blit(const u64 *request, u64 length) {
    /* 120바이트는 [13] 원본 알파(0/1)·[14] 보간 선명하게(1)를 더한 요청이다. */
    if ((length != 104 && length != 112 && length != 120) || request == NULL || (length == 112 && request[13] != 1) ||
        (length == 120 && (request[13] > 1 || request[14] > 1)) || g_ios_gpu_commands == nil || request[0] == 0) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    if (g_ios_gpu_clip.width == 0 || g_ios_gpu_clip.height == 0) return 1;
    u64 source_width = request[1], source_height = request[2], source_pitch = request[3];
    u64 source_x = request[4], source_y = request[5];
    u64 copy_width = request[6], copy_height = request[7];
    u64 destination_width = request[10], destination_height = request[11];
    if (source_width > UINT64_MAX / 4 || source_pitch < source_width * 4 ||
        source_pitch > (u64)NSUIntegerMax || source_x >= source_width ||
        source_y >= source_height || destination_width == 0 || destination_height == 0) {
        return source_x >= source_width || source_y >= source_height ||
            destination_width == 0 || destination_height == 0
            ? 1 : HMJE_POSIX_ENOSYS_LOCAL;
    }
    if (copy_width > source_width - source_x) copy_width = source_width - source_x;
    if (copy_height > source_height - source_y) copy_height = source_height - source_y;
    if (copy_width == 0 || copy_height == 0) return 1;
    if (copy_width > (u64)NSUIntegerMax || copy_height > (u64)NSUIntegerMax) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }

    /* A fresh texture per command is intentional.  Replacing a reused texture
     * before the queued draw executes would make earlier image draws sample the
     * last upload in the transaction. */
    MTLTextureDescriptor *description = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                 width:(NSUInteger)copy_width
                                height:(NSUInteger)copy_height
                             mipmapped:NO];
    description.usage = MTLTextureUsageShaderRead;
    description.storageMode = MTLStorageModeShared;
    id<MTLTexture> source_texture = [g_device newTextureWithDescriptor:description];
    if (source_texture == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    hmje_ios_gpu_hold_resource(source_texture);
    const unsigned char *source = (const unsigned char *)(uintptr_t)request[0]
        + source_y * source_pitch + source_x * 4;
    [source_texture replaceRegion:MTLRegionMake2D(0, 0, (NSUInteger)copy_width,
                                                  (NSUInteger)copy_height)
                       mipmapLevel:0 withBytes:source bytesPerRow:(NSUInteger)source_pitch];

    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (target == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    HmjeIosGpuUniforms uniforms = {0};
    hmje_policy_gpu_imageuniform((uint64_t)(uintptr_t)request, length,
        target.width, target.height, (uint64_t)(uintptr_t)&uniforms);
    id<MTLRenderCommandEncoder> encoder = hmje_ios_gpu_encoder();
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder setRenderPipelineState:hmje_metal_pipeline(g_ios_gpu_image_pipeline,hmje_ios_gpu_alpha_target())];
    [encoder setVertexBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentTexture:source_texture atIndex:0];
    [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    return 1;
}

static i64 hmje_ios_gpu_composite_target(const u64 *request, u64 length) {
    if (length != 56 || request == NULL || g_ios_gpu_commands == nil || request[0] > 1) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    unsigned source_failed_bit = request[0] == 1 ? 2u : 1u;
    /* A source target can fail after END already returned success to HMJE.
     * Do not consume its bit here: BEGIN for that source owns acknowledgement
     * and native clear/resync.  Rejecting the composite makes the common
     * renderer invalidate the source synchronization flag.  HmjeUI then
     * rebuilds any lazy CPU background shadow before software fallback; a
     * later screen transaction may safely upload that recovered shadow. */
    if ((atomic_load_explicit(&g_ios_gpu_async_failed_targets,
                              memory_order_acquire) & source_failed_bit) != 0) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> source = request[0] == 1
        ? g_ios_gpu_background_target : g_ios_gpu_screen_target;
    id<MTLTexture> destination = hmje_ios_gpu_active_target();
    if (source == nil || destination == nil || source == destination) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    hmje_ios_gpu_hold_resource(source);
    u64 source_x = request[1], source_y = request[2];
    u64 copy_width = request[3], copy_height = request[4];
    i64 destination_x = (i64)request[5], destination_y = (i64)request[6];
    if (!hmje_metal_gpu_crop_copy((u64)source.width, (u64)source.height,
                                (u64)destination.width, (u64)destination.height,
                                g_ios_gpu_clip, &source_x, &source_y, &copy_width,
                                &copy_height, &destination_x, &destination_y)) {
        return 1;
    }
    hmje_ios_gpu_end_render_encoder();
    id<MTLBlitCommandEncoder> encoder = [g_ios_gpu_commands blitCommandEncoder];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder copyFromTexture:source sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake((NSUInteger)source_x, (NSUInteger)source_y, 0)
                  sourceSize:MTLSizeMake((NSUInteger)copy_width, (NSUInteger)copy_height, 1)
                   toTexture:destination destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake((NSUInteger)destination_x,
                                           (NSUInteger)destination_y, 0)];
    [encoder endEncoding];
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static BOOL hmje_ios_gpu_ensure_scroll_scratch(u64 width, u64 height) {
    if (g_ios_gpu_transaction_slot < 0 ||
        g_ios_gpu_transaction_slot >= HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) return NO;
    __strong id<MTLTexture> *scratch =
        &g_ios_gpu_scroll_scratch[g_ios_gpu_transaction_slot];
    u64 allocated_width = width, allocated_height = height;
    if (*scratch != nil) {
        allocated_width = MAX(allocated_width, (u64)(*scratch).width);
        allocated_height = MAX(allocated_height, (u64)(*scratch).height);
    }
    if (*scratch == nil || (u64)(*scratch).width < width ||
        (u64)(*scratch).height < height) {
        MTLTextureDescriptor *description = [MTLTextureDescriptor
            texture2DDescriptorWithPixelFormat:MTLPixelFormatBGRA8Unorm
                                     width:(NSUInteger)allocated_width
                                    height:(NSUInteger)allocated_height
                                 mipmapped:NO];
        description.usage = MTLTextureUsageShaderRead;
        description.storageMode = MTLStorageModePrivate;
        *scratch = [g_device newTextureWithDescriptor:description];
    }
    hmje_ios_gpu_hold_resource(*scratch);
    return *scratch != nil;
}

static i64 hmje_ios_gpu_scroll_shift(const u64 *request, u64 length) {
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (length != 48 || request == NULL || g_ios_gpu_commands == nil || target == nil) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    u64 planned[6];
    u64 shift[] = {request[0], request[1], request[2], request[3], 0, request[4], 0, request[5]};
    if (!hmje_policy_gpu_shift((uint64_t)(uintptr_t)shift, target.width,
        target.height, (uint64_t)(uintptr_t)planned)) return 1;
    u64 x=planned[0], source_y=planned[1], width=planned[2], copy_height=planned[3], destination_y=planned[5];
    if (!hmje_ios_gpu_ensure_scroll_scratch(width, copy_height)) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> scratch = g_ios_gpu_scroll_scratch[g_ios_gpu_transaction_slot];
    hmje_ios_gpu_end_render_encoder();
    id<MTLBlitCommandEncoder> encoder = [g_ios_gpu_commands blitCommandEncoder];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder copyFromTexture:target sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake((NSUInteger)x, (NSUInteger)source_y, 0)
                  sourceSize:MTLSizeMake((NSUInteger)width, (NSUInteger)copy_height, 1)
                   toTexture:scratch destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake(0, 0, 0)];
    [encoder copyFromTexture:scratch sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake(0, 0, 0)
                  sourceSize:MTLSizeMake((NSUInteger)width, (NSUInteger)copy_height, 1)
                   toTexture:target destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake((NSUInteger)x, (NSUInteger)destination_y, 0)];
    [encoder endEncoding];
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static i64 hmje_ios_gpu_planar_shift(const u64 *request, u64 length) {
    id<MTLTexture> target = hmje_ios_gpu_active_target();
    if (length != 64 || request == NULL || g_ios_gpu_commands == nil || target == nil) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    u64 planned[6];
    if (!hmje_policy_gpu_shift((uint64_t)(uintptr_t)request, target.width,
        target.height, (uint64_t)(uintptr_t)planned)) return 1;
    u64 source_x=planned[0], source_y=planned[1], copy_width=planned[2], copy_height=planned[3], destination_x=planned[4], destination_y=planned[5];
    if (!hmje_ios_gpu_ensure_scroll_scratch(copy_width, copy_height)) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> scratch = g_ios_gpu_scroll_scratch[g_ios_gpu_transaction_slot];
    hmje_ios_gpu_end_render_encoder();
    id<MTLBlitCommandEncoder> encoder = [g_ios_gpu_commands blitCommandEncoder];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder copyFromTexture:target sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake((NSUInteger)source_x, (NSUInteger)source_y, 0)
                  sourceSize:MTLSizeMake((NSUInteger)copy_width, (NSUInteger)copy_height, 1)
                   toTexture:scratch destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake(0, 0, 0)];
    [encoder copyFromTexture:scratch sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake(0, 0, 0)
                  sourceSize:MTLSizeMake((NSUInteger)copy_width, (NSUInteger)copy_height, 1)
                   toTexture:target destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake((NSUInteger)destination_x,
                                           (NSUInteger)destination_y, 0)];
    [encoder endEncoding];
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static u64 g_ios_gpu_layer_mask[HMJE_IOS_GPU_LAYER_MAX][8];
static int g_ios_gpu_layer_masked[HMJE_IOS_GPU_LAYER_MAX];
static double g_ios_gpu_layer_matrix[HMJE_IOS_GPU_LAYER_MAX][6];
static i64 hmje_ios_gpu_layer_begin(const u64 *request, u64 length) {
    int transformed = length == 64;
    if ((length != 40 && length != 64) || request == NULL || g_ios_gpu_commands == nil ||
        g_ios_gpu_layer_depth >= HMJE_IOS_GPU_LAYER_MAX ||
        g_ios_gpu_transaction_slot < 0 ||
        g_ios_gpu_transaction_slot >= HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    id<MTLTexture> source = hmje_ios_gpu_active_target();
    if (source == nil || !hmje_ios_gpu_ensure_root_initialized()) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    u64 x = transformed ? 0 : request[0], y = transformed ? 0 : request[1];
    u64 width = transformed ? request[0] : request[2], height = transformed ? request[1] : request[3];
    u64 alpha = transformed ? 255 : (request[4] > 255 ? 255 : request[4]);
    /* The software display-list interpreter treats a layer whose intersection
     * with the target is empty as an omitted layer. Keep the transaction on
     * Metal and consume its balancing end marker as a no-op. */
    if (!transformed && (x >= (u64)source.width || y >= (u64)source.height)) {
        g_ios_gpu_skipped_layer_depth = 1;
        return 1;
    }
    if (!transformed && width > (u64)source.width - x) width = (u64)source.width - x;
    if (!transformed && height > (u64)source.height - y) height = (u64)source.height - y;
    if (width == 0 || height == 0) {
        g_ios_gpu_skipped_layer_depth = 1;
        return 1;
    }

    int slot = g_ios_gpu_layer_depth;
    id<MTLTexture> layer =
        g_ios_gpu_layer_texture[g_ios_gpu_transaction_slot][slot];
    /* UVs cover the whole texture.  Exact-size reuse prevents a prior larger
     * layer from being rescaled (and leaking stale pixels) into a smaller one. */
    layer=hmje_metal_surface_reuse(g_device,layer,width,height,MTLPixelFormatBGRA8Unorm);
    if(!layer)return HMJE_POSIX_ENOSYS_LOCAL;
    g_ios_gpu_layer_texture[g_ios_gpu_transaction_slot][slot]=layer;
    hmje_ios_gpu_hold_resource(layer);

    hmje_ios_gpu_end_render_encoder();
    if (transformed || hmje_ios_gpu_alpha_target()) {
        MTLRenderPassDescriptor *clear = [MTLRenderPassDescriptor renderPassDescriptor];
        clear.colorAttachments[0].texture = layer;
        clear.colorAttachments[0].loadAction = MTLLoadActionClear;
        clear.colorAttachments[0].storeAction = MTLStoreActionStore;
        clear.colorAttachments[0].clearColor = MTLClearColorMake(0, 0, 0, 0);
        id<MTLRenderCommandEncoder> encoder = [g_ios_gpu_commands renderCommandEncoderWithDescriptor:clear];
        if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
        [encoder endEncoding];
    } else {
    id<MTLBlitCommandEncoder> encoder = [g_ios_gpu_commands blitCommandEncoder];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder copyFromTexture:source sourceSlice:0 sourceLevel:0
                sourceOrigin:MTLOriginMake((NSUInteger)x, (NSUInteger)y, 0)
                  sourceSize:MTLSizeMake((NSUInteger)width, (NSUInteger)height, 1)
                   toTexture:layer destinationSlice:0 destinationLevel:0
           destinationOrigin:MTLOriginMake(0, 0, 0)];
    [encoder endEncoding];
    }
    g_ios_gpu_layer_transformed[slot] = transformed;
    g_ios_gpu_layer_alpha_mask[slot] = 0;
    if (transformed) memcpy(g_ios_gpu_layer_matrix[slot], request + 2, 48);

    g_ios_gpu_layer_masked[slot] = 0;
    g_ios_gpu_layer_saved_target[slot] = source;
    g_ios_gpu_layer_saved_clip[slot] = g_ios_gpu_clip;
    g_ios_gpu_layer_x[slot] = x;
    g_ios_gpu_layer_y[slot] = y;
    g_ios_gpu_layer_width[slot] = width;
    g_ios_gpu_layer_height[slot] = height;
    g_ios_gpu_layer_alpha[slot] = alpha;
    g_ios_gpu_layer_depth = slot + 1;
    g_ios_gpu_clip = (MTLScissorRect){0, 0, (NSUInteger)width, (NSUInteger)height};
    return 1;
}

static i64 hmje_ios_gpu_layer_end(u64 length) {
    if (length != 0 || g_ios_gpu_commands == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    if (g_ios_gpu_layer_depth <= 0) return 1;
    if (g_ios_gpu_transaction_slot < 0 ||
        g_ios_gpu_transaction_slot >= HMJE_IOS_GPU_MAX_FRAMES_IN_FLIGHT) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    int slot = --g_ios_gpu_layer_depth;
    id<MTLTexture> layer =
        g_ios_gpu_layer_texture[g_ios_gpu_transaction_slot][slot];
    id<MTLTexture> target = g_ios_gpu_layer_saved_target[slot];
    g_ios_gpu_clip = g_ios_gpu_layer_saved_clip[slot];
    g_ios_gpu_layer_saved_target[slot] = nil;
    if (layer == nil || target == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    hmje_ios_gpu_end_render_encoder();
    if (g_ios_gpu_clip.width == 0 || g_ios_gpu_clip.height == 0) return 1;

    MTLRenderPassDescriptor *pass = [MTLRenderPassDescriptor renderPassDescriptor];
    pass.colorAttachments[0].texture = target;
    pass.colorAttachments[0].loadAction = MTLLoadActionLoad;
    pass.colorAttachments[0].storeAction = MTLStoreActionStore;
    id<MTLRenderCommandEncoder> encoder =
        [g_ios_gpu_commands renderCommandEncoderWithDescriptor:pass];
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder setScissorRect:g_ios_gpu_clip];
    HmjeIosGpuUniforms uniforms = {0};
    uniforms.origin[0] = (float)g_ios_gpu_layer_x[slot];
    uniforms.origin[1] = (float)g_ios_gpu_layer_y[slot];
    uniforms.size[0] = (float)g_ios_gpu_layer_width[slot];
    uniforms.size[1] = (float)g_ios_gpu_layer_height[slot];
    uniforms.viewport[0] = (float)target.width;
    uniforms.viewport[1] = (float)target.height;
    uniforms.color[3] = (float)g_ios_gpu_layer_alpha[slot] / 255.0f;
    if (hmje_ios_gpu_alpha_target()) uniforms.padding[1] = -1;
    if (g_ios_gpu_layer_transformed[slot]) {
        const double *m = g_ios_gpu_layer_matrix[slot];
        uniforms.padding[1] = 1;
        for (int i=0;i<4;++i) uniforms.params[i] = (float)m[i];
        uniforms.shadow[0] = (float)m[4]; uniforms.shadow[1] = (float)m[5];
    }
    if (g_ios_gpu_layer_masked[slot]) {
        const u64 *m = g_ios_gpu_layer_mask[slot];
        uniforms.padding[0] = 1;
        uniforms.shadow[0] = (float)(i64)m[0]; uniforms.shadow[1] = (float)(i64)m[1];
        uniforms.shadow[2] = (float)m[2]; uniforms.shadow[3] = (float)m[3];
        for (int i=0;i<4;++i) uniforms.params[i]=(float)m[4+i];
    }
    [encoder setRenderPipelineState:(g_ios_gpu_layer_alpha_mask[slot] ? hmje_metal_mask_pipeline : hmje_metal_pipeline(g_ios_gpu_layer_pipeline,hmje_ios_gpu_alpha_target()))];
    [encoder setVertexBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentTexture:layer atIndex:0];
    [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    [encoder endEncoding];
    hmje_ios_gpu_mark_active_initialized();
    return 1;
}

static void hmje_ios_gpu_drop_transaction(void) {
    hmje_ios_gpu_end_render_encoder();
    g_ios_gpu_commands = nil;
    for (int index = 0; index < HMJE_IOS_GPU_LAYER_MAX; ++index) {
        g_ios_gpu_layer_saved_target[index] = nil;
    }
    g_ios_gpu_layer_depth = 0;
    g_ios_gpu_skipped_layer_depth = 0;
    g_ios_gpu_transaction_resources = nil;
    if (g_ios_gpu_transaction_has_permit) {
        hmje_ios_gpu_release_frame_slot(g_ios_gpu_transaction_slot);
        g_ios_gpu_transaction_slot = -1;
        hmje_ios_metal_release_in_flight_permit();
        g_ios_gpu_transaction_has_permit = NO;
    }
}

static i64 hmje_ios_gpu_abort(void) {
    if (g_ios_gpu_commands != nil) {
        *hmje_ios_gpu_root_needs_clear_flag() = g_ios_gpu_needs_clear_before_transaction;
    }
    hmje_ios_gpu_drop_transaction();
    return 1;
}

static i64 hmje_ios_gpu_finish_committed(BOOL presented) {
    if (!g_ios_gpu_transaction_has_permit) {
        hmje_ios_gpu_abort();
        return HMJE_POSIX_ENOSYS_LOCAL;
    }

    /* A single Metal command queue preserves all dependencies between
     * persistent targets and successive frames.  The permit transfers from the
     * active transaction to this completion handler at commit. */
    id<MTLCommandBuffer> commands = g_ios_gpu_commands;
    NSArray *resources = [g_ios_gpu_transaction_resources copy];
    int frame_slot = g_ios_gpu_transaction_slot;
    unsigned failed_target_bit = g_ios_gpu_current_target == 1 ? 2u : 1u;
    BOOL screen_transaction = g_ios_gpu_current_target == 0;
    BOOL report_debug = presented && getenv("HMJE_POSIX_DEBUG_GPU") != NULL;
    g_ios_gpu_commands = nil;
    g_ios_gpu_transaction_resources = nil;
    g_ios_gpu_transaction_slot = -1;
    g_ios_gpu_transaction_has_permit = NO;
    [commands addCompletedHandler:^(id<MTLCommandBuffer> completed) {
        @autoreleasepool {
            /* Capturing the immutable array retains every texture until the GPU
             * has consumed the command buffer. */
            (void)resources;
            if (completed.status != MTLCommandBufferStatusCompleted) {
                atomic_fetch_or_explicit(&g_ios_gpu_async_failed_targets, failed_target_bit,
                                         memory_order_release);
                fprintf(stderr, "posix-ios-gpu: 명령 버퍼 실패: %s\n",
                        completed.error.localizedDescription.UTF8String ?: "알 수 없는 오류");
            } else if (report_debug &&
                       !atomic_exchange_explicit(&g_ios_gpu_debug_reported, true,
                                                 memory_order_acq_rel)) {
                fprintf(stderr,
                        "posix-ios-gpu: direct command rendering active (%llux%llu, scale=%llu)\n",
                        g_width, g_height, g_scale);
            }
            hmje_ios_gpu_release_frame_slot(frame_slot);
            hmje_ios_metal_release_in_flight_permit();
        }
    }];
    if (screen_transaction) {
        /* This persistent screen transaction is ordered after every earlier
         * software upload on the shared queue.  Supersede its pending epoch
         * even when nextDrawable was temporarily nil: otherwise that older CPU
         * snapshot could flush on foreground and roll back the newer target.
         * Background-only transactions must not invalidate screen pending. */
        hmje_ios_present_supersede_software();
    }
    [commands commit];
    return 1;
}

static i64 hmje_ios_gpu_end_present(u64 length) {
    if (length != 0 || g_ios_gpu_commands == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    if (g_ios_gpu_layer_depth != 0 || g_ios_gpu_skipped_layer_depth != 0) {
        hmje_ios_gpu_abort();
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    if (!hmje_ios_gpu_ensure_root_initialized()) {
        hmje_ios_gpu_abort();
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    hmje_ios_gpu_end_render_encoder();
    if (g_ios_gpu_current_target == 1) return hmje_ios_gpu_finish_committed(NO);

    id<CAMetalDrawable> drawable = [g_metal_layer nextDrawable];
    if (drawable == nil) {
        /* The app may be temporarily backgrounded.  Commit the persistent
         * target anyway so its synchronization state remains truthful. */
        return hmje_ios_gpu_finish_committed(NO);
    }
    id<MTLTexture> target = g_ios_gpu_screen_target;
    NSUInteger copy_width = MIN(target.width, drawable.texture.width);
    NSUInteger copy_height = MIN(target.height, drawable.texture.height);
    if (copy_width > 0 && copy_height > 0) {
        id<MTLBlitCommandEncoder> blit = [g_ios_gpu_commands blitCommandEncoder];
        if (blit == nil) {
            hmje_ios_gpu_abort();
            return HMJE_POSIX_ENOSYS_LOCAL;
        }
        [blit copyFromTexture:target sourceSlice:0 sourceLevel:0
                 sourceOrigin:MTLOriginMake(0, 0, 0)
                   sourceSize:MTLSizeMake(copy_width, copy_height, 1)
                    toTexture:drawable.texture destinationSlice:0 destinationLevel:0
            destinationOrigin:MTLOriginMake(0, 0, 0)];
        [blit endEncoding];
    }
    [g_ios_gpu_commands presentDrawable:drawable];
    return hmje_ios_gpu_finish_committed(YES);
}

/* The same downsample/convolution/composite implementation as macOS. */
#define g_gpu_command_buffer g_ios_gpu_commands
#define g_gpu_clip g_ios_gpu_clip
#define hmje_gpu_active_target hmje_ios_gpu_active_target
#define hmje_gpu_end_render_encoder hmje_ios_gpu_end_render_encoder
#define HMJE_METAL_BLUR_MARK_INITIALIZED() hmje_ios_gpu_mark_active_initialized()
#include "metal_backdrop_blur.inc"
#undef HMJE_METAL_BLUR_MARK_INITIALIZED
#undef hmje_gpu_end_render_encoder
#undef hmje_gpu_active_target
#undef g_gpu_clip
#undef g_gpu_command_buffer

i64 hmje_posix_gpu_command(i64 kind, i64 request_address, i64 request_length) {
    @autoreleasepool {
        const u64 *request = (const u64 *)(uintptr_t)(u64)request_address;
        u64 length = request_length < 0 ? 0 : (u64)request_length;
        if (kind == 0) {
            if (length != 32 || request == NULL) return HMJE_POSIX_ENOSYS_LOCAL;
            u64 *output = (u64 *)(uintptr_t)(u64)request_address;
            output[0]=2; output[1]=1; output[2]=UINT64_C(0x00000000001ffffe); output[3]=0;
            return 32;
        }
        if (g_ios_gpu_skipped_layer_depth > 0) {
            if (kind == HMJE_IOS_GPU_LAYER_BEGIN || kind == 16 || kind == 17) {
                ++g_ios_gpu_skipped_layer_depth;
                return 1;
            }
            if (kind == HMJE_IOS_GPU_LAYER_END) {
                --g_ios_gpu_skipped_layer_depth;
                return 1;
            }
            if (kind != HMJE_IOS_GPU_ABORT && kind != HMJE_IOS_GPU_END_PRESENT) {
                return 1;
            }
        }
        switch (kind) {
            case HMJE_IOS_GPU_BEGIN:
                return hmje_ios_gpu_begin(request, length);
            case HMJE_IOS_GPU_CLIP:
                return hmje_ios_gpu_set_clip(request, length);
            case HMJE_IOS_GPU_UPLOAD_GLYPH:
                return hmje_ios_gpu_upload_glyph(request, length);
            case 20:
                return hmje_metal_gpu_curve(request,length,g_ios_gpu_commands,g_ios_gpu_clip,hmje_ios_gpu_active_target,hmje_ios_gpu_encoder,hmje_ios_gpu_alpha_target());
            case HMJE_IOS_GPU_DRAW:
                return hmje_ios_gpu_draw(request, length);
            case HMJE_IOS_GPU_IMAGE_BLIT:
                return hmje_ios_gpu_image_blit(request, length);
            case HMJE_IOS_GPU_IMAGE_SCALE_BLIT:
                return hmje_ios_gpu_image_scale_blit(request, length);
            case HMJE_IOS_GPU_COMPOSITE_TARGET:
                return hmje_ios_gpu_composite_target(request, length);
            case HMJE_GPU_BACKDROP_BLUR:
                if (!hmje_ios_gpu_ensure_root_initialized()) return HMJE_POSIX_ENOSYS_LOCAL;
                return hmje_gpu_backdrop_blur(request, length);
            case HMJE_IOS_GPU_GRADIENT_FILL:
                return hmje_ios_gpu_gradient_fill(request, length);
            case HMJE_IOS_GPU_SCROLL_SHIFT:
                return hmje_ios_gpu_scroll_shift(request, length);
            case HMJE_IOS_GPU_PLANAR_SHIFT:
                return hmje_ios_gpu_planar_shift(request, length);
            case 16: {
                if (length != 104 || request == NULL) return HMJE_POSIX_ENOSYS_LOCAL;
                int slot = g_ios_gpu_layer_depth;
                i64 result = hmje_ios_gpu_layer_begin(request, 40);
                if (result <= 0) return result;
                memcpy(g_ios_gpu_layer_mask[slot], request + 5, 64);
                g_ios_gpu_layer_masked[slot] = 1;
                return result;
            }
            case 19: {
            if(g_ios_gpu_layer_depth<=0 || !g_ios_gpu_layer_transformed[g_ios_gpu_layer_depth-1])return HMJE_POSIX_ENOSYS_LOCAL;
            hmje_ios_gpu_end_render_encoder();
            return hmje_metal_source_gaussian(g_device,g_ios_gpu_commands,hmje_ios_gpu_active_target(),g_ios_gpu_layer_depth-1,request,length)?1:HMJE_POSIX_ENOSYS_LOCAL;
        }
        case 18: {
            if (length != 64 || request == NULL || g_ios_gpu_layer_depth <= 0 || !g_ios_gpu_layer_transformed[g_ios_gpu_layer_depth-1]) return HMJE_POSIX_ENOSYS_LOCAL;
            int slot = g_ios_gpu_layer_depth;
            i64 result = hmje_ios_gpu_layer_begin(request, length);
            if (result > 0) g_ios_gpu_layer_alpha_mask[slot] = 1;
            return result;
        }
        case 17: return length==64?hmje_ios_gpu_layer_begin(request, length):HMJE_POSIX_ENOSYS_LOCAL;
            case HMJE_IOS_GPU_LAYER_BEGIN:
                return hmje_ios_gpu_layer_begin(request, length);
            case HMJE_IOS_GPU_LAYER_END:
                return hmje_ios_gpu_layer_end(length);
            case HMJE_IOS_GPU_END_PRESENT:
                return hmje_ios_gpu_end_present(length);
            case HMJE_IOS_GPU_ABORT:
                return length == 0 ? hmje_ios_gpu_abort() : HMJE_POSIX_ENOSYS_LOCAL;
            default:
                /* Unsupported effects deliberately reject the whole frame;
                 * HmjeGraphics then replays it through the CPU framebuffer. */
                return HMJE_POSIX_ENOSYS_LOCAL;
        }
    }
}
