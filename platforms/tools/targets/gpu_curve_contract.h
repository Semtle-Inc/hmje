/* Normalized HMJE float curve: geometry/flattening is owned by HMJE. */
#ifndef HMJE_GPU_CURVE_CONTRACT_H
#define HMJE_GPU_CURVE_CONTRACT_H
#include <stdint.h>
#include <string.h>
#include <math.h>
typedef struct { float origin[2],size[2],color[4],viewport[2],padding[2],params[4],shadow[4],points[49][4]; } HmjeGpuCurve;
_Static_assert(sizeof(HmjeGpuCurve)==864,"HMJE curve ABI");
static int hmje_gpu_curve_read(const void *bytes,uint64_t length,HmjeGpuCurve *out){
 if(!bytes||length!=sizeof(*out))return 0;
 for(unsigned i=0;i<216;++i){float v;memcpy(&v,(const unsigned char*)bytes+i*4,4);if(!isfinite(v))return 0;}
 memcpy(out,bytes,sizeof(*out));
 if(out->size[0]<=0||out->size[1]<=0||out->size[0]>65536||out->size[1]>65536||out->params[1]<=0||out->params[1]>32768)return 0;
 for(unsigned i=0;i<49;++i)for(unsigned k=0;k<2;++k)if(fabsf(out->points[i][k])>65536)return 0;
 for(unsigned i=0;i<4;++i)if(out->color[i]<0||out->color[i]>1)return 0;
 return 1;
}
#endif
