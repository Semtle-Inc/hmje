/* Shared Metal shader and pipeline API binding. */
static const char *hmje_metal_gpu_msl =
"#include <metal_stdlib>\n"
"using namespace metal;\n"
"struct U{float2 origin;float2 size;float4 color;float2 viewport;float2 padding;float4 params;float4 shadow;};\n"
"struct O{float4 position [[position]];};\n"
"float sd(float2 l,float2 s,float r){float2 h=s*.5;float2 q=abs(l-h)-h+r;return length(max(q,float2(0)))+min(max(q.x,q.y),0.)-r;}\n"
"uint cv(float2 l,float2 s,float r){return uint(clamp(.5-sd(l,s,r),0.,1.)*255.);}\n"
"float af(uint c,float a){uint x=uint(round(a*255.));return float((c*x)/255u)/255.;}\n"
"vertex O vs(uint i [[vertex_id]],constant U&u [[buffer(0)]]){float2 q=float2(float(i&1u),float((i>>1u)&1u));float2 p=u.origin+q*u.size;O o;o.position=float4(p.x/u.viewport.x*2.-1.,1.-p.y/u.viewport.y*2.,0.,1.);return o;}\n"
"fragment float4 ps(O i [[stage_in]],constant U&u [[buffer(0)]]){int k=int(u.params.x+.5);if(k==0)return u.color;float2 l=i.position.xy-u.origin;if(k==3){float2 a=u.shadow.xy,b=u.shadow.zw,v=b-a;float vv=dot(v,v);float t=vv>1e-6?clamp(dot(i.position.xy-a,v)/vv,0.,1.):0.;float d=length(i.position.xy-(a+t*v));float f=clamp(u.params.y+.5-d,0.,1.);return float4(u.color.rgb,af(uint(f*255.),u.color.a));}if(k==5){float b=u.params.z;float2 so=u.origin+float2(b);float2 ss=u.size-float2(2.*b);float d=sd(i.position.xy-so,ss,u.params.y);float f;if(b<=0.)f=clamp(.5-d,0.,1.);else{float t=clamp((d+b)/(2.*b),0.,1.);f=1.-t*t*(3.-2.*t);}float inner=clamp(.5-sd(i.position.xy-u.shadow.xy,u.shadow.zw,u.params.w),0.,1.);f*=1.-inner;return float4(u.color.rgb,af(uint(f*255.),u.color.a));}uint o=cv(l,u.size,u.params.y);uint c=o;if(k==2){float2 s=u.size-float2(u.params.w*2.);uint n=cv(l-float2(u.params.w),s,u.params.z);c=o>n?o-n:0u;}return float4(u.color.rgb,af(c,u.color.a));}\n"
"fragment float4 pg(O i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float,access::read> g [[texture(0)]]){int2 c=int2(floor((i.position.xy-u.origin)/max(u.params.y,1.)));uint v=uint(round(g.read(uint2(c)).r*255.));return float4(u.color.rgb,af(v,u.color.a));}\n"
"struct OI{float4 position [[position]];float2 uv;};\n"
"vertex OI vi(uint i [[vertex_id]],constant U&u [[buffer(0)]]){float2 q=float2(float(i&1u),float((i>>1u)&1u));float2 p=u.origin+q*u.size;OI o;o.position=float4(p.x/u.viewport.x*2.-1.,1.-p.y/u.viewport.y*2.,0.,1.);o.uv=q;return o;}\n"
#ifdef HMJE_METAL_IMAGE_SAMPLER
"fragment float4 pi(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float> src [[texture(0)]]){constexpr sampler samp(coord::normalized,address::clamp_to_edge,filter::nearest);float4 c=src.sample(samp,i.uv);uint cov=cv(i.position.xy-u.origin,u.size,u.params.y);float a=u.params.z>0.5?af(cov,c.a):float(cov)/255.;return float4(c.rgb,a);}\n"
#else
"fragment float4 pi(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float,access::read> src [[texture(0)]]){uint2 p=uint2(i.position.xy-u.origin);uint2 n=uint2(src.get_width(),src.get_height());uint2 cell=min(p*n/max(uint2(u.size),uint2(1)),n-1u);float4 c=src.read(cell);uint cov=cv(i.position.xy-u.origin,u.size,u.params.y);float a=u.params.z>0.5?af(cov,c.a):float(cov)/255.;return float4(c.rgb,a);}\n"
#endif
/* 층 합성: 그룹 불투명도. 층 텍스처는 시작 시 대상 픽셀을 그대로 떠서
 * 만들었으므로(HMJE_GPU_LAYER_BEGIN) 알파 채널 없이도 결과가 정확하다 —
 * CPU 재생기(command_interpreter.hmje)와 같은 모델이다. */
"fragment float4 pl(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float> src [[texture(0)]]){constexpr sampler samp(coord::normalized,address::clamp_to_edge,filter::nearest);float4 c=src.sample(samp,i.uv);return float4(c.rgb,u.color.a);}\n";

static BOOL hmje_metal_gpu_prepare_pipelines(id<MTLDevice> device,
    id<MTLRenderPipelineState> __strong *shape,
    id<MTLRenderPipelineState> __strong *glyph,
    id<MTLRenderPipelineState> __strong *image,
    id<MTLRenderPipelineState> __strong *layer, const char *label) {
    if (*shape != nil && *glyph != nil && *image != nil &&
        *layer != nil) return YES;
    NSError *error = nil;
    id<MTLLibrary> library = [device newLibraryWithSource:[NSString stringWithUTF8String:hmje_metal_gpu_msl]
                                                    options:nil error:&error];
    if (library == nil) {
        fprintf(stderr, "%s: 셰이더 컴파일 실패: %s\n", label, error.localizedDescription.UTF8String ?: "알 수 없는 오류");
        return NO;
    }
    MTLRenderPipelineDescriptor *description = [MTLRenderPipelineDescriptor new];
    description.vertexFunction = [library newFunctionWithName:@"vs"];
    description.fragmentFunction = [library newFunctionWithName:@"ps"];
    description.colorAttachments[0].pixelFormat = MTLPixelFormatBGRA8Unorm;
    description.colorAttachments[0].blendingEnabled = YES;
    description.colorAttachments[0].rgbBlendOperation = MTLBlendOperationAdd;
    description.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorSourceAlpha;
    description.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorOneMinusSourceAlpha;
    description.colorAttachments[0].alphaBlendOperation = MTLBlendOperationAdd;
    description.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorZero;
    description.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorZero;
    *shape = [device newRenderPipelineStateWithDescriptor:description error:&error];
    if (*shape == nil) return NO;
    description.fragmentFunction = [library newFunctionWithName:@"pg"];
    *glyph = [device newRenderPipelineStateWithDescriptor:description error:&error];
    if (*glyph == nil) return NO;
    description.vertexFunction = [library newFunctionWithName:@"vi"];
    description.fragmentFunction = [library newFunctionWithName:@"pi"];
    *image = [device newRenderPipelineStateWithDescriptor:description error:&error];
    if (*image == nil) return NO;
    description.fragmentFunction = [library newFunctionWithName:@"pl"];
    *layer = [device newRenderPipelineStateWithDescriptor:description error:&error];
    return *layer != nil;
}
