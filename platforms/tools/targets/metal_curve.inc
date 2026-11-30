/* OS API binding for the normalized HMJE curve payload. */
#include "gpu_curve_contract.h"
static i64 hmje_metal_gpu_curve(const void *request,u64 length,id<MTLCommandBuffer> commands,
 MTLScissorRect clip,id<MTLTexture>(*active_target)(void),id<MTLRenderCommandEncoder>(*render_encoder)(void),BOOL alpha){
 HmjeGpuCurve data;if(!commands||!hmje_gpu_curve_read(request,length,&data))return -22;
 if(!clip.width||!clip.height||data.color[3]==0)return 1;
 id<MTLTexture> target=active_target();id<MTLRenderCommandEncoder> encoder=render_encoder();
 if(!target||!encoder||!hmje_metal_curve_pipeline)return -38;
 data.viewport[0]=(float)target.width;data.viewport[1]=(float)target.height;
 [encoder setRenderPipelineState:hmje_metal_pipeline(hmje_metal_curve_pipeline,alpha)];
 [encoder setVertexBytes:&data length:80 atIndex:0];[encoder setFragmentBytes:&data length:80 atIndex:0];
 [encoder setFragmentBytes:data.points length:sizeof(data.points) atIndex:1];
 [encoder drawPrimitives:MTLPrimitiveTypeTriangleStrip vertexStart:0 vertexCount:4];return 1;
}
