/* Shared Metal shader and pipeline API binding. */
/* Transparent offscreen targets accumulate alpha; XRGB roots keep their ABI. */
static id<MTLRenderPipelineState> hmje_metal_original[16], hmje_metal_preserving[16];
static unsigned hmje_metal_pipeline_count;
static id<MTLRenderPipelineState> hmje_metal_mask_pipeline, hmje_metal_curve_pipeline;
static id<MTLRenderPipelineState> hmje_metal_gaussian_pipeline[2];
static id<MTLTexture> hmje_metal_gaussian_scratch[8];
static u64 hmje_metal_surface_allocations;
/* Detached private surfaces retain exact dimensions; reuse never changes UVs.
 * Only the renderer thread touches this bounded cache. GPU work is queue ordered. */
#define HMJE_METAL_SURFACE_CACHE 32
static id<MTLTexture> hmje_metal_surface_cache[HMJE_METAL_SURFACE_CACHE];
static u64 hmje_metal_cached_bytes;
static unsigned hmje_metal_surface_cursor;
static u64 hmje_metal_surface_bytes(id<MTLTexture> texture) {
    return texture ? (u64)texture.width*(u64)texture.height*(texture.pixelFormat==MTLPixelFormatRGBA32Float?16:4) : 0;
}
static id<MTLTexture> hmje_metal_surface_reuse(id<MTLDevice> device,id<MTLTexture> current,
    u64 width,u64 height,MTLPixelFormat format) {
    if(current && current.device==device && current.width==width && current.height==height && current.pixelFormat==format)return current;
    id<MTLTexture> next=nil;
    for(unsigned i=0;i<HMJE_METAL_SURFACE_CACHE;++i){
        id<MTLTexture> cached=hmje_metal_surface_cache[i];
        if(cached && cached.device==device && cached.width==width && cached.height==height && cached.pixelFormat==format){
            next=cached;hmje_metal_cached_bytes-=hmje_metal_surface_bytes(cached);hmje_metal_surface_cache[i]=nil;break;
        }
    }
    if(!next){
        MTLTextureDescriptor *d=[MTLTextureDescriptor texture2DDescriptorWithPixelFormat:format width:width height:height mipmapped:NO];
        d.usage=MTLTextureUsageRenderTarget|MTLTextureUsageShaderRead;d.storageMode=MTLStorageModePrivate;
        next=[device newTextureWithDescriptor:d];if(!next)return nil;++hmje_metal_surface_allocations;
    }
    u64 bytes=hmje_metal_surface_bytes(current),limit=64ULL*1024*1024;
    if(bytes && bytes<=limit){
        while(hmje_metal_cached_bytes+bytes>limit){
            unsigned slot=hmje_metal_surface_cursor;hmje_metal_cached_bytes-=hmje_metal_surface_bytes(hmje_metal_surface_cache[slot]);
            hmje_metal_surface_cache[slot]=nil;hmje_metal_surface_cursor=(slot+1)%HMJE_METAL_SURFACE_CACHE;
        }
        unsigned slot=hmje_metal_surface_cursor;
        for(unsigned i=0;i<HMJE_METAL_SURFACE_CACHE;++i){unsigned candidate=(slot+i)%HMJE_METAL_SURFACE_CACHE;if(!hmje_metal_surface_cache[candidate]){slot=candidate;break;}}
        hmje_metal_cached_bytes-=hmje_metal_surface_bytes(hmje_metal_surface_cache[slot]);
        hmje_metal_surface_cache[slot]=current;hmje_metal_cached_bytes+=bytes;
        hmje_metal_surface_cursor=(slot+1)%HMJE_METAL_SURFACE_CACHE;
    }
    return next;
}

static id<MTLRenderPipelineState> hmje_metal_new_pipeline(id<MTLDevice> device,
    MTLRenderPipelineDescriptor *d, NSError **error) {
    id<MTLRenderPipelineState> original=[device newRenderPipelineStateWithDescriptor:d error:error];
    if(original==nil || hmje_metal_pipeline_count>=16)return nil;
    MTLBlendFactor src=d.colorAttachments[0].sourceAlphaBlendFactor, dst=d.colorAttachments[0].destinationAlphaBlendFactor;
    d.colorAttachments[0].sourceAlphaBlendFactor=MTLBlendFactorOne;
    d.colorAttachments[0].destinationAlphaBlendFactor=MTLBlendFactorOneMinusSourceAlpha;
    id<MTLRenderPipelineState> preserving=[device newRenderPipelineStateWithDescriptor:d error:error];
    d.colorAttachments[0].sourceAlphaBlendFactor=src;d.colorAttachments[0].destinationAlphaBlendFactor=dst;
    if(preserving==nil)return nil;
    hmje_metal_original[hmje_metal_pipeline_count]=original;
    hmje_metal_preserving[hmje_metal_pipeline_count++]=preserving;
    return original;
}
static id<MTLRenderPipelineState> hmje_metal_pipeline(id<MTLRenderPipelineState> p, BOOL alpha) {
    if(alpha)for(unsigned i=0;i<hmje_metal_pipeline_count;++i)if(hmje_metal_original[i]==p)return hmje_metal_preserving[i];
    return p;
}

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
"vertex OI vi(uint i [[vertex_id]],constant U&u [[buffer(0)]]){float2 q=float2(float(i&1u),float((i>>1u)&1u));float2 p=u.origin+q*u.size;if(u.padding.y>0.){float2 l=q*u.size;p=u.shadow.xy+float2(u.params.x*l.x+u.params.z*l.y,u.params.y*l.x+u.params.w*l.y);}OI o;o.position=float4(p.x/u.viewport.x*2.-1.,1.-p.y/u.viewport.y*2.,0.,1.);o.uv=q;return o;}\n"
/* 이미지 블릿 `pi`(읽기판)는 줄일 때, 곧 원본 칸이 대상 픽셀보다 많은 축에서 대상 픽셀이 덮는
 * 원본 칸을 상자 평균으로 거른다(한 축 16칸 넘게 겹치면 간격을 두고 읽는다). 늘릴 때는 최근접
 * 그대로다. 알파가 있는 원본은 알파로 가중해 평균한다. CPU 재생기
 * (hmje-ui core.hmje 그래픽이미지상자평균)와 같은 규칙이다. params.w가 1이면 이미지 보간
 * `선명하게`라 줄일 때도 최근접이다. 샘플러판(iOS)도 같은 정수 칸 규칙을 샘플러로 읽는다. */
#ifdef HMJE_METAL_IMAGE_SAMPLER
"fragment float4 pi(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float> src [[texture(0)]]){constexpr sampler samp(coord::normalized,address::clamp_to_edge,filter::nearest);float4 c;if(u.padding.y>0.)c=src.sample(samp,i.uv);else{float2 nf=float2(src.get_width(),src.get_height());uint2 n=uint2(nf);uint2 p=uint2(i.position.xy-u.origin);uint2 dz=max(uint2(u.size),uint2(1));uint2 c0=min(p*n/dz,n-1u);uint2 c1=max(min(((p+1u)*n+dz-1u)/dz,n),c0+1u);c1=c0+1u+uint2(n.x>dz.x&&u.params.w<.5?1u:0u,n.y>dz.y&&u.params.w<.5?1u:0u)*(c1-c0-1u);uint2 sp=1u+(c1-c0-1u)/16u;bool pm=u.params.z>.5;float4 sm=float4(0.);float cnt=0.;for(uint y=c0.y;y<c1.y;y+=sp.y)for(uint x=c0.x;x<c1.x;x+=sp.x){float4 t=src.sample(samp,(float2(float(x),float(y))+.5)/nf);sm+=pm?float4(t.rgb*t.a,t.a):t;cnt+=1.;}c=sm/cnt;if(pm)c=float4(c.a>0.?c.rgb/c.a:float3(0.),c.a);}uint cov=cv(i.position.xy-u.origin,u.size,u.params.y);float a=u.params.z>0.5?af(cov,c.a):float(cov)/255.;if(u.padding.y!=0.)return float4(c.a>0.?c.rgb/c.a:float3(0.),c.a*a);return float4(c.rgb,a);}\n"
#else
"fragment float4 pi(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float,access::read> src [[texture(0)]]){uint2 p=uint2(i.position.xy-u.origin);uint2 n=uint2(src.get_width(),src.get_height());uint2 dz=max(uint2(u.size),uint2(1));uint2 c0=min(p*n/dz,n-1u);uint2 c1=max(min(((p+1u)*n+dz-1u)/dz,n),c0+1u);c1=c0+1u+uint2(n.x>dz.x&&u.params.w<.5?1u:0u,n.y>dz.y&&u.params.w<.5?1u:0u)*(c1-c0-1u);uint2 sp=1u+(c1-c0-1u)/16u;bool pm=u.params.z>.5&&u.padding.y==0.;float4 sm=float4(0.);float cnt=0.;for(uint y=c0.y;y<c1.y;y+=sp.y)for(uint x=c0.x;x<c1.x;x+=sp.x){float4 t=src.read(uint2(x,y));sm+=pm?float4(t.rgb*t.a,t.a):t;cnt+=1.;}float4 c=sm/cnt;if(pm)c=float4(c.a>0.?c.rgb/c.a:float3(0.),c.a);uint cov=cv(i.position.xy-u.origin,u.size,u.params.y);float a=u.params.z>0.5?af(cov,c.a):float(cov)/255.;if(u.padding.y!=0.)return float4(c.a>0.?c.rgb/c.a:float3(0.),c.a*a);return float4(c.rgb,a);}\n"
#endif
/* 변형 층은 premultiplied RGBA를 확대 시 선형, 축소 시 역변환 화소의 축별
 * 상자 평균으로 합성한다(최대 16x16 그룹). hmje-ui 그래픽변형표본과 같은 규칙이다.
 * 층 합성: 그룹 불투명도. 층 텍스처는 시작 시 대상 픽셀을 그대로 떠서
 * 만들었으므로(HMJE_GPU_LAYER_BEGIN) 알파 채널 없이도 결과가 정확하다 —
 * CPU 재생기(command_interpreter.hmje)와 같은 모델이다. */
"float aw(int cell,int cells,float center,float span){if(span<=1.)return max(0.,1.-abs(float(cell)+.5-center));return max(0.,min(float(cell+cells),center+span*.5)-max(float(cell),center-span*.5));}\n"
"fragment float4 pl(OI i [[stage_in]],constant U&u [[buffer(0)]],texture2d<float> src [[texture(0)]]){constexpr sampler samp(coord::normalized,address::clamp_to_edge,filter::nearest);float4 c;if(u.padding.y>0.){float2 p=i.position.xy-u.shadow.xy;float det=u.params.x*u.params.w-u.params.y*u.params.z;float2 v=float2(u.params.w*p.x-u.params.z*p.y,u.params.x*p.y-u.params.y*p.x)/det;if(any(v<float2(0.))||any(v>=u.size))discard_fragment();float2 span=(abs(float2(u.params.w,u.params.x))+abs(float2(u.params.z,u.params.y)))/abs(det);float2 halfSpan=max(span,float2(1.))*.5;int2 first=int2(max(floor(v-halfSpan),float2(0.)));int2 end=int2(min(floor(v+halfSpan)+1.,u.size));int2 step=(end-first+15)/16;float4 sum=float4(0.);float weight=0.;for(int y=first.y;y<end.y;y+=step.y){int cy=min(step.y,end.y-y);float wy=aw(y,cy,v.y,span.y);for(int x=first.x;x<end.x;x+=step.x){int cx=min(step.x,end.x-x);float w=wy*aw(x,cx,v.x,span.x);sum+=src.read(uint2(x+(cx-1)/2,y+(cy-1)/2))*w;weight+=w;}}c=weight>0.?floor(sum/weight*255.+.5)/255.:float4(0.);}else c=src.sample(samp,i.uv);float a=u.color.a;if(u.padding.x>0.){float2 p=i.position.xy-u.shadow.xy;float r=p.y<u.shadow.w*.5?(p.x<u.shadow.z*.5?u.params.x:u.params.y):(p.x<u.shadow.z*.5?u.params.z:u.params.w);r=min(r,min(floor(u.shadow.z*.5),floor(u.shadow.w*.5)));a=af(cv(p,u.shadow.zw,r),a);}if(u.padding.y!=0.)return float4(c.a>0.?c.rgb/c.a:float3(0.),c.a*a);return float4(c.rgb,a);}\n"
"fragment float4 curve(O i [[stage_in]],constant U&u [[buffer(0)]],constant float4*p [[buffer(1)]]){float2 local=i.position.xy-u.origin;float nearest=1e30;for(int n=0;n<48;++n){float2 v=p[n+1].xy-p[n].xy;float vv=dot(v,v);float t=vv>1e-6?clamp(dot(local-p[n].xy,v)/vv,0.,1.):0.;float2 d=local-(p[n].xy+t*v);nearest=min(nearest,dot(d,d));}uint cov=uint(floor(clamp(u.params.y+.5-sqrt(nearest),0.,1.)*255.+.5));uint a=uint(round(u.color.a*255.));return float4(u.color.rgb,float((cov*a)/255u)/255.);}\n"
"fragment float4 gaussian(O i [[stage_in]],constant U&u [[buffer(0)]],constant float*w [[buffer(1)]],texture2d<float,access::read>src [[texture(0)]]){int2 p=int2(i.position.xy);int2 size=int2(src.get_width(),src.get_height());float4 sum=0.;int r=int(u.params.x);for(int k=-r;k<=r;++k){int2 q=p+(u.params.y<.5?int2(k,0):int2(0,k));if(all(q>=int2(0))&&all(q<size))sum+=src.read(uint2(q))*w[abs(k)];}return sum;}\n";

static BOOL hmje_metal_gpu_prepare_pipelines(id<MTLDevice> device,
    id<MTLRenderPipelineState> __strong *shape,
    id<MTLRenderPipelineState> __strong *glyph,
    id<MTLRenderPipelineState> __strong *image,
    id<MTLRenderPipelineState> __strong *layer, const char *label) {
    if (*shape != nil && *glyph != nil && *image != nil &&
        *layer != nil && hmje_metal_gaussian_pipeline[0] != nil && hmje_metal_gaussian_pipeline[1] != nil) return YES;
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
    *shape = hmje_metal_new_pipeline(device, description, &error);
    if (*shape == nil) return NO;
    description.fragmentFunction = [library newFunctionWithName:@"curve"];
    hmje_metal_curve_pipeline = hmje_metal_new_pipeline(device, description, &error);
    if (hmje_metal_curve_pipeline == nil) return NO;
    description.fragmentFunction = [library newFunctionWithName:@"pg"];
    *glyph = hmje_metal_new_pipeline(device, description, &error);
    if (*glyph == nil) return NO;
    description.vertexFunction = [library newFunctionWithName:@"vi"];
    description.fragmentFunction = [library newFunctionWithName:@"pi"];
    *image = hmje_metal_new_pipeline(device, description, &error);
    if (*image == nil) return NO;
    description.fragmentFunction = [library newFunctionWithName:@"pl"];
    *layer = hmje_metal_new_pipeline(device, description, &error);
    if (*layer == nil) return NO;
    description.colorAttachments[0].sourceRGBBlendFactor = MTLBlendFactorZero;
    description.colorAttachments[0].destinationRGBBlendFactor = MTLBlendFactorSourceAlpha;
    description.colorAttachments[0].sourceAlphaBlendFactor = MTLBlendFactorZero;
    description.colorAttachments[0].destinationAlphaBlendFactor = MTLBlendFactorSourceAlpha;
    hmje_metal_mask_pipeline = [device newRenderPipelineStateWithDescriptor:description error:&error];
    if(hmje_metal_mask_pipeline == nil)return NO;
    description.vertexFunction=[library newFunctionWithName:@"vs"];
    description.fragmentFunction=[library newFunctionWithName:@"gaussian"];
    description.colorAttachments[0].blendingEnabled=NO;
    description.colorAttachments[0].pixelFormat=MTLPixelFormatRGBA32Float;
    hmje_metal_gaussian_pipeline[0]=[device newRenderPipelineStateWithDescriptor:description error:&error];
    description.colorAttachments[0].pixelFormat=MTLPixelFormatBGRA8Unorm;
    hmje_metal_gaussian_pipeline[1]=[device newRenderPipelineStateWithDescriptor:description error:&error];
    return hmje_metal_gaussian_pipeline[0]!=nil && hmje_metal_gaussian_pipeline[1]!=nil;
}

/* Weights and support are computed in HMJE. This binding only moves premultiplied
 * texels through a float intermediate; source and destination never alias. */
static BOOL hmje_metal_source_gaussian(id<MTLDevice> device,id<MTLCommandBuffer> commands,
    id<MTLTexture> source,int slot,const u64 *request,u64 length) {
    if(length!=24 || !request || request[0]>128 || request[1]!=request[0]+1 || !request[2] ||
       slot<0 || slot>=8 || !commands || !source)return NO;
    const float *weights=(const float *)(uintptr_t)request[2];
    for(u64 i=0;i<request[1];++i)if(!isfinite(weights[i]) || weights[i]<0)return NO;
    id<MTLTexture> scratch=hmje_metal_surface_reuse(device,hmje_metal_gaussian_scratch[slot],source.width,source.height,MTLPixelFormatRGBA32Float);
    if(!scratch)return NO;hmje_metal_gaussian_scratch[slot]=scratch;
    HmjeMetalGpuUniforms u={0};u.size[0]=u.viewport[0]=(float)source.width;
    u.size[1]=u.viewport[1]=(float)source.height;u.params[0]=(float)request[0];
    for(int axis=0;axis<2;++axis){
        u.params[1]=(float)axis;
        MTLRenderPassDescriptor *pass=[MTLRenderPassDescriptor renderPassDescriptor];
        pass.colorAttachments[0].texture=axis?source:scratch;
        pass.colorAttachments[0].loadAction=MTLLoadActionDontCare;
        pass.colorAttachments[0].storeAction=MTLStoreActionStore;
        id<MTLRenderCommandEncoder> encoder=[commands renderCommandEncoderWithDescriptor:pass];if(!encoder)return NO;
        [encoder setRenderPipelineState:hmje_metal_gaussian_pipeline[axis]];
        [encoder setVertexBytes:&u length:sizeof(u) atIndex:0];
        [encoder setFragmentBytes:&u length:sizeof(u) atIndex:0];
        [encoder setFragmentBytes:weights length:(NSUInteger)request[1]*sizeof(float) atIndex:1];
        [encoder setFragmentTexture:axis?scratch:source atIndex:0];
        [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];
        [encoder endEncoding];
    }
    return YES;
}
