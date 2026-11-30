/* GPU VIDEO_DRAW (21), v1. A video descriptor is never a pixel address.
 * IMAGE_SCALE with pitch=0 is the display-list adapter for this typed operation.
 * Descriptor: version, kind(CV=1,D3D=2,NV12=3,I420=4), native, w,h,
 * p0,stride0,p1,stride1,p2,stride2,full_range,matrix709.
 * Owners remain alive through the command buffer's completion handler. */
#import <CoreVideo/CoreVideo.h>
#include <dlfcn.h>
/* Load only on the optional video path. Legacy link commands need no new framework. */
static struct {
    void *module;
    __typeof__(&CVPixelBufferGetWidth) width;
    __typeof__(&CVPixelBufferGetTypeID) type;
    __typeof__(&CVPixelBufferGetHeight) height;
    __typeof__(&CVPixelBufferGetPixelFormatType) format;
    __typeof__(&CVMetalTextureCacheCreate) cache;
    __typeof__(&CVMetalTextureCacheCreateTextureFromImage) texture;
    __typeof__(&CVMetalTextureGetTexture) metal;
    __typeof__(&CVMetalTextureCacheFlush) flush;
} hmje_video_cv;
static BOOL hmje_video_corevideo(void) {
    if(hmje_video_cv.module)return hmje_video_cv.type&&hmje_video_cv.width&&hmje_video_cv.height&&hmje_video_cv.format&&hmje_video_cv.cache&&hmje_video_cv.texture&&hmje_video_cv.metal;
    hmje_video_cv.module=dlopen("/System/Library/Frameworks/CoreVideo.framework/CoreVideo",RTLD_LAZY|RTLD_LOCAL);
    if(!hmje_video_cv.module)return NO;
#define HMJE_VIDEO_SYMBOL(field,name) hmje_video_cv.field=(__typeof__(hmje_video_cv.field))dlsym(hmje_video_cv.module,#name)
    HMJE_VIDEO_SYMBOL(type,CVPixelBufferGetTypeID);HMJE_VIDEO_SYMBOL(width,CVPixelBufferGetWidth);HMJE_VIDEO_SYMBOL(height,CVPixelBufferGetHeight);HMJE_VIDEO_SYMBOL(format,CVPixelBufferGetPixelFormatType);
    HMJE_VIDEO_SYMBOL(cache,CVMetalTextureCacheCreate);HMJE_VIDEO_SYMBOL(texture,CVMetalTextureCacheCreateTextureFromImage);HMJE_VIDEO_SYMBOL(metal,CVMetalTextureGetTexture);HMJE_VIDEO_SYMBOL(flush,CVMetalTextureCacheFlush);
#undef HMJE_VIDEO_SYMBOL
    return hmje_video_corevideo();
}
static u64 g_video_imports, g_video_inflight;
@interface HMJEVideoTextures : NSObject
@property(nonatomic) id<MTLTexture> y;
@property(nonatomic) id<MTLTexture> uv;
@property(nonatomic) id<MTLTexture> v;
@property(nonatomic) id pixelOwner;
@property(nonatomic) BOOL tracked;
@end
@implementation HMJEVideoTextures
- (void)dealloc { if(_tracked)__atomic_sub_fetch(&g_video_inflight,1,__ATOMIC_RELAXED); }
@end
static CVMetalTextureCacheRef g_video_cache;
static id<MTLRenderPipelineState> g_video_pipeline;
/* 알파 프레임 전용(원본에 알파가 있을 때만 쓴다). 알파 없는 영상은 블렌딩 없는 g_video_pipeline 그대로다. */
static id<MTLRenderPipelineState> g_video_pipeline_alpha;
static id<MTLLibrary> g_video_library;
static id<MTLTexture> hmje_video_plane(const void *p,u64 pitch,u64 w,u64 h,MTLPixelFormat format,u64 bytes) {
    if(!p||!w||!h||pitch<w*bytes||pitch>SIZE_MAX/h)return nil;
    MTLTextureDescriptor *d=[MTLTextureDescriptor texture2DDescriptorWithPixelFormat:format width:w height:h mipmapped:NO];
    d.usage=MTLTextureUsageShaderRead;d.storageMode=MTLStorageModeShared;
    id<MTLTexture> texture=[g_device newTextureWithDescriptor:d];
    if(texture)[texture replaceRegion:MTLRegionMake2D(0,0,w,h) mipmapLevel:0 withBytes:p bytesPerRow:pitch];
    return texture;
}
static BOOL hmje_video_pipeline_prepare(void) {
    if(g_video_pipeline)return YES;
    NSString *source=@"#include <metal_stdlib>\nusing namespace metal;\n"
    "struct U{float4 rect;float4 view;float4 convert;float4 crop;float4 rotate;};struct O{float4 position [[position]];float2 uv;};"
    "vertex O vv(uint i [[vertex_id]],constant U&u [[buffer(0)]]){float2 p=float2(i&1,i>>1);O o;o.position=float4((u.rect.xy+p*u.rect.zw)/u.view.xy*float2(2.,-2.)+float2(-1.,1.),0.,1.);o.uv=p;return o;}"
    "uint2 sp(O o,constant U&u){uint2 dim=uint2(u.crop.zw);uint a=uint(u.rotate.x);uint2 display=(a==90||a==270)?dim.yx:dim;uint2 q=min(uint2(floor(o.position.xy-u.rect.xy))*display/max(uint2(u.rect.zw),uint2(1)),display-1u);uint2 p=q;if(a==90)p=uint2(dim.x-1u-q.y,q.x);else if(a==180)p=dim-1u-q;else if(a==270)p=uint2(q.y,dim.y-1u-q.x);return p+uint2(u.crop.xy);}"
    /* 알파 프레임: convert.w 1=straight, 2=미리곱. 파이프라인은 기존 이미지와 같은 straight source-over(SourceAlpha, OneMinusSourceAlpha)라 미리곱은 여기서 풀어 내보낸다. */
    "fragment float4 va(O o [[stage_in]],constant U&u [[buffer(0)]],texture2d<float,access::read> y [[texture(0)]],texture2d<float,access::read> uv [[texture(1)]],texture2d<float,access::read> v [[texture(2)]]){float4 c=y.read(sp(o,u));if(u.convert.w>1.5)c.rgb=c.a>0.?min(c.rgb/c.a,float3(1.)):float3(0.);return c;}"
    "fragment float4 vf(O o [[stage_in]],constant U&u [[buffer(0)]],texture2d<float,access::read> y [[texture(0)]],texture2d<float,access::read> uv [[texture(1)]],texture2d<float,access::read> v [[texture(2)]]){uint2 dim=uint2(u.crop.zw);uint a=uint(u.rotate.x);uint2 display=(a==90||a==270)?dim.yx:dim;uint2 q=min(uint2(floor(o.position.xy-u.rect.xy))*display/max(uint2(u.rect.zw),uint2(1)),display-1u);uint2 p=q;if(a==90)p=uint2(dim.x-1u-q.y,q.x);else if(a==180)p=dim-1u-q;else if(a==270)p=uint2(q.y,dim.y-1u-q.x);p+=uint2(u.crop.xy);if(u.view.z<.5)return float4(y.read(p).rgb,1.);float l=y.read(p).r;float2 c=u.view.z<1.5?uv.read(p/2u).rg:float2(uv.read(p/2u).r,v.read(p/2u).r);l=(l-u.convert.x)*u.convert.y;c=(c-float2(128./255.))*u.convert.z;float kr=u.view.w>.5?.2126:.299;float kb=u.view.w>.5?.0722:.114;float kg=1.-kr-kb;return float4(clamp(float3(l+2.*(1.-kr)*c.y,l-2.*kb*(1.-kb)/kg*c.x-2.*kr*(1.-kr)/kg*c.y,l+2.*(1.-kb)*c.x),0.,1.),1.);}";
    NSError *error=nil;id<MTLLibrary> library=[g_device newLibraryWithSource:source options:nil error:&error];
    if(!library)return NO;
    g_video_library=library;
    MTLRenderPipelineDescriptor *d=[MTLRenderPipelineDescriptor new];d.vertexFunction=[library newFunctionWithName:@"vv"];d.fragmentFunction=[library newFunctionWithName:@"vf"];d.colorAttachments[0].pixelFormat=MTLPixelFormatBGRA8Unorm;
    g_video_pipeline=[g_device newRenderPipelineStateWithDescriptor:d error:&error];return g_video_pipeline!=nil;
}
static BOOL hmje_video_alpha_prepare(void) {
    if(g_video_pipeline_alpha)return YES;
    if(!g_video_library)return NO;
    MTLRenderPipelineDescriptor *d=[MTLRenderPipelineDescriptor new];d.vertexFunction=[g_video_library newFunctionWithName:@"vv"];d.fragmentFunction=[g_video_library newFunctionWithName:@"va"];
    d.colorAttachments[0].pixelFormat=MTLPixelFormatBGRA8Unorm;d.colorAttachments[0].blendingEnabled=YES;
    d.colorAttachments[0].rgbBlendOperation=MTLBlendOperationAdd;d.colorAttachments[0].sourceRGBBlendFactor=MTLBlendFactorSourceAlpha;d.colorAttachments[0].destinationRGBBlendFactor=MTLBlendFactorOneMinusSourceAlpha;
    d.colorAttachments[0].alphaBlendOperation=MTLBlendOperationAdd;d.colorAttachments[0].sourceAlphaBlendFactor=MTLBlendFactorZero;d.colorAttachments[0].destinationAlphaBlendFactor=MTLBlendFactorZero;
    NSError *error=nil;g_video_pipeline_alpha=hmje_metal_new_pipeline(g_device,d,&error);return g_video_pipeline_alpha!=nil;
}
static i64 hmje_gpu_video_draw(const u64 *r,u64 length) {
    if((length!=104&&length!=112)||!r||!r[0]||r[3]!=0||!g_gpu_command_buffer||!g_device||g_gpu_layer_depth)return -38;
    if(!r[10]||!r[11]||!g_gpu_clip.width||!g_gpu_clip.height)return 1;
    const u64 *d=(const u64 *)(uintptr_t)r[0];
    if((d[0]!=1&&d[0]!=2)||!d[3]||!d[4]||d[3]>8192||d[4]>8192||d[3]*d[4]>16777216||d[11]>7||((d[11]>>1)&3)==3||d[12]>1)return -22;
    /* v2 request appends counterclockwise degrees, leaving v1 unchanged. */
    u64 angle=length==112?r[13]:0;
    if(angle!=0&&angle!=90&&angle!=180&&angle!=270)return -22;
    if(!r[6]||!r[7]||r[4]>=d[3]||r[5]>=d[4]||r[6]>d[3]-r[4]||r[7]>d[4]-r[5])return -22;
    if(r[12])return -38;
    HMJEVideoTextures *owner=[HMJEVideoTextures new];u64 mode=0,fullRange=d[11]&1;
    if(d[1]==1){
        if(!hmje_video_corevideo())return -38;
        CVPixelBufferRef pixel=(CVPixelBufferRef)(uintptr_t)d[2];if(!pixel||CFGetTypeID(pixel)!=hmje_video_cv.type()||hmje_video_cv.width(pixel)!=d[3]||hmje_video_cv.height(pixel)!=d[4])return -22;
        if(!g_video_cache&&hmje_video_cv.cache(NULL,NULL,g_device,NULL,&g_video_cache)!=kCVReturnSuccess)return -38;
        OSType format=hmje_video_cv.format(pixel);CVMetalTextureRef first=NULL,second=NULL;
        if(format==kCVPixelFormatType_32BGRA){
            if(hmje_video_cv.texture(NULL,g_video_cache,pixel,NULL,MTLPixelFormatBGRA8Unorm,d[3],d[4],0,&first)!=kCVReturnSuccess)return -38;
        }else if(format==kCVPixelFormatType_420YpCbCr8BiPlanarVideoRange||format==kCVPixelFormatType_420YpCbCr8BiPlanarFullRange){
            mode=1;fullRange=format==kCVPixelFormatType_420YpCbCr8BiPlanarFullRange;
            if(hmje_video_cv.texture(NULL,g_video_cache,pixel,NULL,MTLPixelFormatR8Unorm,d[3],d[4],0,&first)!=kCVReturnSuccess)return -38;
            if(hmje_video_cv.texture(NULL,g_video_cache,pixel,NULL,MTLPixelFormatRG8Unorm,(d[3]+1)/2,(d[4]+1)/2,1,&second)!=kCVReturnSuccess){CFRelease(first);return -38;}
        }else return -38;
        owner.y=hmje_video_cv.metal(first);if(second)owner.uv=hmje_video_cv.metal(second);
        owner.pixelOwner=CFBridgingRelease(CFRetain(pixel));CFRelease(first);if(second)CFRelease(second);
    }else if(d[1]==5){
        owner.y=hmje_video_plane((const void*)(uintptr_t)d[5],d[6],d[3],d[4],MTLPixelFormatBGRA8Unorm,4);
    }else if(d[1]==3||d[1]==4){
        mode=d[1]==3?1:2;u64 cw=(d[3]+1)/2,ch=(d[4]+1)/2;
        owner.y=hmje_video_plane((const void*)(uintptr_t)d[5],d[6],d[3],d[4],MTLPixelFormatR8Unorm,1);
        owner.uv=hmje_video_plane((const void*)(uintptr_t)d[7],d[8],cw,ch,mode==1?MTLPixelFormatRG8Unorm:MTLPixelFormatR8Unorm,mode==1?2:1);
        if(mode==2)owner.v=hmje_video_plane((const void*)(uintptr_t)d[9],d[10],cw,ch,MTLPixelFormatR8Unorm,1);
        if(!owner.uv||(mode==2&&!owner.v))return -38;
    }else return -38;
    if(!owner.y||!hmje_video_pipeline_prepare())return -38;
    /* 설명 11번 칸 비트 1·2: 알파 모드(1 straight, 2 미리곱). BGRA 원본(mode 0)에서만 뜻이 있다. */
    u64 alphaMode=mode==0?(d[11]>>1)&3:0;
    if(alphaMode&&!hmje_video_alpha_prepare())return -38;
    id<MTLTexture> target=hmje_gpu_active_target();float u[20]={(float)(i64)r[8],(float)(i64)r[9],(float)r[10],(float)r[11],(float)target.width,(float)target.height,(float)mode,(float)d[12],fullRange?0.f:16.f/255.f,fullRange?1.f:255.f/219.f,fullRange?1.f:255.f/224.f,(float)alphaMode,(float)r[4],(float)r[5],(float)r[6],(float)r[7],(float)angle,0,0,0};
    id<MTLRenderCommandEncoder> encoder=hmje_gpu_encoder();
    [encoder setRenderPipelineState:alphaMode?hmje_metal_pipeline(g_video_pipeline_alpha,hmje_gpu_alpha_target()):g_video_pipeline];[encoder setVertexBytes:u length:sizeof(u) atIndex:0];[encoder setFragmentBytes:u length:sizeof(u) atIndex:0];
    [encoder setFragmentTexture:owner.y atIndex:0];[encoder setFragmentTexture:owner.uv?:owner.y atIndex:1];[encoder setFragmentTexture:owner.v?:owner.y atIndex:2];
    [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
    owner.tracked=YES;__atomic_add_fetch(&g_video_inflight,1,__ATOMIC_RELAXED);++g_video_imports;
    [g_gpu_command_buffer addCompletedHandler:^(id<MTLCommandBuffer> buffer){(void)buffer;(void)owner.y;}];
    return 1;
}
/* Explicit diagnostics: no collection/readback on normal frames. */
static i64 hmje_gpu_video_stats(const u64 *r,u64 length) {
    if(!r||length!=16)return -22;u64 *out=(u64*)(uintptr_t)r;
    out[0]=g_video_imports;out[1]=__atomic_load_n(&g_video_inflight,__ATOMIC_RELAXED);return 16;
}
static i64 hmje_gpu_video_pixel(const u64 *r,u64 length) {
    if(!r||length!=16||g_gpu_command_buffer||!g_gpu_target||r[0]>=g_gpu_target.width||r[1]>=g_gpu_target.height)return -22;
    id<MTLBuffer> bytes=[g_device newBufferWithLength:256 options:MTLResourceStorageModeShared];if(!bytes)return -12;
    id<MTLCommandBuffer> commands=[g_queue commandBuffer];id<MTLBlitCommandEncoder> blit=[commands blitCommandEncoder];
    [blit copyFromTexture:g_gpu_target sourceSlice:0 sourceLevel:0 sourceOrigin:MTLOriginMake(r[0],r[1],0) sourceSize:MTLSizeMake(1,1,1) toBuffer:bytes destinationOffset:0 destinationBytesPerRow:256 destinationBytesPerImage:256];
    [blit endEncoding];[commands commit];[commands waitUntilCompleted];
    if(commands.status==MTLCommandBufferStatusError)return -5;
    return *(uint32_t*)bytes.contents;
}

static i64 hmje_gpu_video_drain(void) {
    if(g_gpu_command_buffer)return -16;
    if(!g_queue)return 1;
    id<MTLCommandBuffer> fence=[g_queue commandBuffer];[fence commit];[fence waitUntilCompleted];
    if(g_video_cache&&hmje_video_cv.flush)hmje_video_cv.flush(g_video_cache,0);
    return fence.status==MTLCommandBufferStatusError?-5:1;
}
