/* Shared scalar-to-Metal bridge; geometry policy lives in gpu_encoder.hmje. */
#include "gpu_encoder_policy.h"

typedef struct {
    float origin[2], size[2], color[4], viewport[2], padding[2], params[4], shadow[4];
} HmjeMetalGpuUniforms;
typedef struct {
    float origin[2], size[2], viewport[2], misc[2], params[4], colors[8][4];
} HmjeMetalGpuGradientUniforms;
_Static_assert(sizeof(MTLScissorRect) == 32, "HMJE Metal scissor ABI");

static i64 hmje_metal_gpu_draw(const u64 *request, u64 length,
    id<MTLCommandBuffer> commands, MTLScissorRect clip, id<MTLTexture> glyph,
    id<MTLTexture> (*active_target)(void),
    id<MTLRenderCommandEncoder> (*render_encoder)(void),
    id<MTLRenderPipelineState> shape_pipeline, id<MTLRenderPipelineState> glyph_pipeline) {
    if (length != 104 || request == NULL || commands == nil) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    int kind = (int)request[0];
    if (kind != 0 && kind != 1 && kind != 2 && kind != 3 && kind != 4 && kind != 5) {
        return HMJE_POSIX_ENOSYS_LOCAL;
    }
    if (clip.width == 0 || clip.height == 0) return 1;
    if (kind != 3 && (request[3] == 0 || request[4] == 0)) return 1;
    if (kind == 3 && request[7] == 0) return 1;
    if (kind == 4 && glyph == nil) return HMJE_POSIX_ENOSYS_LOCAL;

    id<MTLTexture> target = active_target();
    if (target == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    HmjeMetalGpuUniforms uniforms = {0};
    _Static_assert(sizeof(HmjeMetalGpuUniforms) == 80, "HMJE Metal uniform ABI");
    i64 prepared = hmje_policy_gpu_draw((uint64_t)(uintptr_t)request,
        (uint64_t)(uintptr_t)&clip, target.width, target.height,
        (uint64_t)(uintptr_t)&uniforms);
    if (prepared <= 0) return prepared < 0 ? prepared : 1;

    id<MTLRenderCommandEncoder> encoder = render_encoder();
    if (encoder == nil) return HMJE_POSIX_ENOSYS_LOCAL;
    [encoder setRenderPipelineState:kind == 4
        ? glyph_pipeline : shape_pipeline];
    [encoder setVertexBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    [encoder setFragmentBytes:&uniforms length:sizeof(uniforms) atIndex:0];
    if (kind == 4) [encoder setFragmentTexture:glyph atIndex:0];
    [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    return 1;
}

static BOOL hmje_metal_gpu_crop_copy(u64 source_width, u64 source_height,
    u64 target_width, u64 target_height, MTLScissorRect clip,
    u64 *source_x, u64 *source_y, u64 *copy_width, u64 *copy_height,
    i64 *destination_x, i64 *destination_y) {
    u64 bounds[] = {source_width, source_height, target_width, target_height};
    u64 copy[] = {*source_x, *source_y, *copy_width, *copy_height,
                 (u64)*destination_x, (u64)*destination_y};
    if (!hmje_policy_gpu_crop((uint64_t)(uintptr_t)bounds,
        (uint64_t)(uintptr_t)&clip, (uint64_t)(uintptr_t)copy)) return NO;
    *source_x = copy[0]; *source_y = copy[1];
    *copy_width = copy[2]; *copy_height = copy[3];
    *destination_x = (i64)copy[4]; *destination_y = (i64)copy[5];
    return YES;
}
