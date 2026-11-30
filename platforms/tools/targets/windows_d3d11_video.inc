/* Typed VIDEO_DRAW v1; identical descriptor to metal_video.inc. Never pass a
 * native texture to the CPU image uploader. Imports own COM references. */
static ID3D11PixelShader *g_d3d_video;
static u64 g_d3d_video_imports;
typedef struct HmjeD3DVideoLease {
    IUnknown *owner;ID3D11Query *query;struct HmjeD3DVideoLease *next;
} HmjeD3DVideoLease;
static HmjeD3DVideoLease *g_d3d_video_head,*g_d3d_video_tail;
static u64 g_d3d_video_pending;
/* Called only by the UI executor; no worker touches the immediate context. */
static i64 hmje_d3d_video_collect(int wait) {
    if(wait&&g_d3d_active)return -16;
    ULONGLONG deadline=GetTickCount64()+2000;
    if(wait&&g_d3d_video_head&&g_context)ID3D11DeviceContext_Flush(g_context);
    i64 result=1;
    while(g_d3d_video_head){
        HmjeD3DVideoLease *item=g_d3d_video_head;BOOL complete=FALSE;
        HRESULT hr=g_context?ID3D11DeviceContext_GetData(g_context,(ID3D11Asynchronous*)item->query,&complete,sizeof(complete),wait?0:D3D11_ASYNC_GETDATA_DONOTFLUSH):E_FAIL;
        if(hr==S_FALSE||(hr==S_OK&&!complete)){
            if(!wait)break;if(GetTickCount64()>=deadline)return -110;Sleep(1);continue;
        }
        if(FAILED(hr))result=-5;
        g_d3d_video_head=item->next;if(!g_d3d_video_head)g_d3d_video_tail=NULL;
        IUnknown_Release(item->owner);ID3D11Query_Release(item->query);free(item);--g_d3d_video_pending;
    }
    return result;
}
static int hmje_d3d_video_shader(void) {
    if(g_d3d_video)return 1;
    static const char shader[]=
    "cbuffer U:register(b0){float2 origin,size;float4 color;float2 viewport,padding;float4 params,shadow,sourceRect,sourceInfo,blurClip,mask,grid;float4 colors[8];};"
    "Texture2D<float4> y:register(t0);Texture2D<float4> uv:register(t1);Texture2D<float4> v:register(t2);"
    "struct O{float4 position:SV_POSITION;float2 local:TEXCOORD0;};"
    "float4 main(O i):SV_TARGET{uint2 dim=uint2(sourceRect.zw);uint a=uint(shadow.y);uint2 display=(a==90||a==270)?dim.yx:dim;uint2 q=min(uint2(floor(i.local))*display/max(uint2(size),uint2(1,1)),display-1);uint2 p=q;if(a==90)p=uint2(dim.x-1-q.y,q.x);else if(a==180)p=dim-1-q;else if(a==270)p=uint2(q.y,dim.y-1-q.x);p+=uint2(sourceRect.xy);if(params.x<.5){float4 c=y.Load(int3(p,0));if(sourceInfo.z>1.5)c.rgb=c.a>0?min(c.rgb/c.a,float3(1,1,1)):float3(0,0,0);return sourceInfo.z>.5?c:float4(c.rgb,1);}float l=(y.Load(int3(p,0)).r-params.y)*params.z;float2 c=params.x<1.5?uv.Load(int3(p/2,0)).rg:float2(uv.Load(int3(p/2,0)).r,v.Load(int3(p/2,0)).r);c=(c-float2(128./255.,128./255.))*params.w;float kr=shadow.x>.5?.2126:.299,kb=shadow.x>.5?.0722:.114,kg=1-kr-kb;return float4(saturate(float3(l+2*(1-kr)*c.y,l-2*kb*(1-kb)/kg*c.x-2*kr*(1-kr)/kg*c.y,l+2*(1-kb)*c.x)),1);}";
    ID3DBlob *code=NULL,*errors=NULL;HRESULT hr=D3DCompile(shader,sizeof(shader)-1,"hmje-video",NULL,NULL,"main","ps_4_0",D3DCOMPILE_ENABLE_STRICTNESS,0,&code,&errors);
    if(errors)ID3D10Blob_Release(errors);if(FAILED(hr))return 0;
    hr=ID3D11Device_CreatePixelShader(g_device,ID3D10Blob_GetBufferPointer(code),ID3D10Blob_GetBufferSize(code),NULL,&g_d3d_video);ID3D10Blob_Release(code);return SUCCEEDED(hr);
}
static i64 hmje_d3d_video_draw(const u64 *r,u64 length) {
    if((length!=104&&length!=112)||!r||!r[0]||r[3]!=0||!g_d3d_active||g_d3d_depth)return -38;
    if(!r[10]||!r[11]||g_d3d_clip.right<=g_d3d_clip.left||g_d3d_clip.bottom<=g_d3d_clip.top)return 1;
    const u64 *d=(const u64*)(uintptr_t)r[0];
    if((d[0]!=1&&d[0]!=2)||!d[3]||!d[4]||d[3]>8192||d[4]>8192||d[3]*d[4]>16777216||d[11]>7||((d[11]>>1)&3)==3||d[12]>1)return -22;
    /* v2 request appends counterclockwise degrees, leaving v1 unchanged. */
    u64 angle=length==112?r[13]:0;
    if(angle!=0&&angle!=90&&angle!=180&&angle!=270)return -22;
    if(!r[6]||!r[7]||r[4]>=d[3]||r[5]>=d[4]||r[6]>d[3]-r[4]||r[7]>d[4]-r[5])return -22;
    if(r[12])return -38;
    if(hmje_d3d_video_collect(0)<0)return -38;
    if(g_d3d_video_pending>=128)return -16;
    ID3D11Texture2D *texture[3]={0};ID3D11ShaderResourceView *view[3]={0};i64 result=-38;int mode=0;
    HmjeD3DVideoLease *lease=NULL;int nativeWorkQueued=0;
    if(d[1]==2){
        static const IID unknownIID={0,0,0,{0xc0,0,0,0,0,0,0,0x46}};
        IUnknown *source=(IUnknown*)(uintptr_t)(d[0]==2?d[14]:d[2]);
        if(!source){result=-22;goto done;}
        lease=(HmjeD3DVideoLease*)calloc(1,sizeof(*lease));if(!lease){result=-12;goto done;}
        D3D11_QUERY_DESC query={D3D11_QUERY_EVENT,0};
        if(FAILED(IUnknown_QueryInterface(source,&unknownIID,(void**)&lease->owner))||FAILED(ID3D11Device_CreateQuery(g_device,&query,&lease->query))){
            goto done;
        }
    }
    if(d[1]==2){
        static const IID textureIID={0x6f15aaf2,0xd208,0x4e89,{0x9a,0xb4,0x48,0x95,0x35,0xd3,0x4f,0x9c}};
        IUnknown *unknown=(IUnknown*)(uintptr_t)d[2];ID3D11Texture2D *input=NULL;
        if(!unknown||FAILED(IUnknown_QueryInterface(unknown,&textureIID,(void**)&input))){result=-22;goto done;}
        ID3D11Device *device=NULL;ID3D11Texture2D_GetDevice(input,&device);
        if(device==g_device){texture[0]=input;ID3D11Texture2D_AddRef(input);}else{
            /* A different device requires an explicitly shareable OS texture. */
            static const IID resourceIID={0x035f3ab4,0x482e,0x4e50,{0xb4,0x1f,0x8a,0x7f,0x8b,0xd8,0x96,0x0b}};
            IDXGIResource *shared=NULL;HANDLE handle=NULL;
            if(SUCCEEDED(ID3D11Texture2D_QueryInterface(input,&resourceIID,(void**)&shared))){
                if(SUCCEEDED(IDXGIResource_GetSharedHandle(shared,&handle)))ID3D11Device_OpenSharedResource(g_device,handle,&textureIID,(void**)&texture[0]);
                IDXGIResource_Release(shared);
            }
        }
        ID3D11Texture2D_Release(input);if(device)ID3D11Device_Release(device);if(!texture[0])goto done;
        D3D11_TEXTURE2D_DESC desc;ID3D11Texture2D_GetDesc(texture[0],&desc);
        if(desc.Width!=d[3]||desc.Height!=d[4]||!desc.ArraySize||!desc.MipLevels||desc.SampleDesc.Count!=1)goto done;
        u64 slice=d[0]==2?d[13]:0;if(slice>=desc.ArraySize)goto done;
        if(desc.ArraySize!=1||desc.MipLevels!=1||!(desc.BindFlags&D3D11_BIND_SHADER_RESOURCE)){
            ID3D11Texture2D *single=NULL;D3D11_TEXTURE2D_DESC copy=desc;copy.ArraySize=copy.MipLevels=1;copy.BindFlags=D3D11_BIND_SHADER_RESOURCE;copy.Usage=D3D11_USAGE_DEFAULT;copy.CPUAccessFlags=copy.MiscFlags=0;
            if(FAILED(ID3D11Device_CreateTexture2D(g_device,&copy,NULL,&single)))goto done;
            nativeWorkQueued=1;
            ID3D11DeviceContext_CopySubresourceRegion(g_context,(ID3D11Resource*)single,0,0,0,0,(ID3D11Resource*)texture[0],(UINT)slice*desc.MipLevels,NULL);
            ID3D11Texture2D_Release(texture[0]);texture[0]=single;
        }
        if(desc.Format==DXGI_FORMAT_NV12){
            mode=1;D3D11_SHADER_RESOURCE_VIEW_DESC srv={0};srv.ViewDimension=D3D11_SRV_DIMENSION_TEXTURE2D;srv.Texture2D.MipLevels=1;srv.Format=DXGI_FORMAT_R8_UNORM;
            if(FAILED(ID3D11Device_CreateShaderResourceView(g_device,(ID3D11Resource*)texture[0],&srv,&view[0])))goto done;
            srv.Format=DXGI_FORMAT_R8G8_UNORM;if(FAILED(ID3D11Device_CreateShaderResourceView(g_device,(ID3D11Resource*)texture[0],&srv,&view[1])))goto done;
        }else if(desc.Format==DXGI_FORMAT_B8G8R8A8_UNORM||desc.Format==DXGI_FORMAT_B8G8R8X8_UNORM||desc.Format==DXGI_FORMAT_R8G8B8A8_UNORM){
            if(FAILED(ID3D11Device_CreateShaderResourceView(g_device,(ID3D11Resource*)texture[0],NULL,&view[0])))goto done;
        }else goto done;
    }else if(d[1]==5){
        if(d[6]<d[3]*4||!hmje_d3d_upload((const unsigned char*)(uintptr_t)d[5],d[3],d[4],d[6],DXGI_FORMAT_B8G8R8A8_UNORM,&texture[0],&view[0]))goto done;
    }else if(d[1]==3||d[1]==4){
        mode=d[1]==3?1:2;u64 cw=(d[3]+1)/2,ch=(d[4]+1)/2;
        if(!d[5]||!d[7]||d[6]<d[3]||d[8]<cw*(mode==1?2:1)||d[6]>SIZE_MAX/d[4]||d[8]>SIZE_MAX/ch)goto done;
        if(!hmje_d3d_upload((const unsigned char*)(uintptr_t)d[5],d[3],d[4],d[6],DXGI_FORMAT_R8_UNORM,&texture[0],&view[0]))goto done;
        if(!hmje_d3d_upload((const unsigned char*)(uintptr_t)d[7],cw,ch,d[8],mode==1?DXGI_FORMAT_R8G8_UNORM:DXGI_FORMAT_R8_UNORM,&texture[1],&view[1]))goto done;
        if(mode==2){
            if(!d[9]||d[10]<cw||d[10]>SIZE_MAX/ch)goto done;
            if(!hmje_d3d_upload((const unsigned char*)(uintptr_t)d[9],cw,ch,d[10],DXGI_FORMAT_R8_UNORM,&texture[2],&view[2]))goto done;
        }
    }else goto done;
    if(!hmje_d3d_video_shader())goto done;
    HmjeD3DUniforms u={0};u.origin[0]=(float)(i64)r[8];u.origin[1]=(float)(i64)r[9];u.size[0]=(float)r[10];u.size[1]=(float)r[11];u.sourceInfo[0]=(float)d[3];u.sourceInfo[1]=(float)d[4];
    /* 설명 11번 칸: 비트 0 전체 범위, 비트 1·2 알파 모드(1 straight, 2 미리곱, BGRA 원본에서만). 알파 프레임만 블렌딩한다. */
    const u64 alphaMode=mode==0?(d[11]>>1)&3:0;u.sourceInfo[2]=(float)alphaMode;
    u.params[0]=(float)mode;u.params[1]=(d[11]&1)?0.f:16.f/255.f;u.params[2]=(d[11]&1)?1.f:255.f/219.f;u.params[3]=(d[11]&1)?1.f:255.f/224.f;u.shadow[0]=(float)d[12];u.shadow[1]=(float)angle;u.sourceRect[0]=(float)r[4];u.sourceRect[1]=(float)r[5];u.sourceRect[2]=(float)r[6];u.sourceRect[3]=(float)r[7];
    ID3D11ShaderResourceView *extra[2]={view[1]?view[1]:view[0],view[2]?view[2]:view[0]};ID3D11DeviceContext_PSSetShaderResources(g_context,1,2,extra);
    hmje_d3d_draw_quad(g_d3d_active_surface,g_d3d_video,&u,view[0],alphaMode?1:0,g_d3d_clip);
    ID3D11ShaderResourceView *none[3]={0};ID3D11DeviceContext_PSSetShaderResources(g_context,0,3,none);
    if(lease)nativeWorkQueued=1;
    ++g_d3d_video_imports;result=1;
done:
    if(lease){
        if(nativeWorkQueued){
            ID3D11DeviceContext_End(g_context,(ID3D11Asynchronous*)lease->query);
            if(g_d3d_video_tail)g_d3d_video_tail->next=lease;else g_d3d_video_head=lease;
            g_d3d_video_tail=lease;++g_d3d_video_pending;
        }else{
            if(lease->owner)IUnknown_Release(lease->owner);if(lease->query)ID3D11Query_Release(lease->query);free(lease);
        }
    }
    for(int i=0;i<3;i++){if(view[i])ID3D11ShaderResourceView_Release(view[i]);if(texture[i])ID3D11Texture2D_Release(texture[i]);}
    return result;
}
static i64 hmje_d3d_video_stats(u64 *r,i64 length) {
    if(!r||length!=16)return -22;hmje_d3d_video_collect(0);r[0]=g_d3d_video_imports;r[1]=g_d3d_video_pending;return 16;
}
static i64 hmje_d3d_video_pixel(const u64 *r,i64 length) {
    if(!r||length!=16||g_d3d_active||!g_d3d_target[0].texture||r[0]>=g_d3d_target[0].width||r[1]>=g_d3d_target[0].height)return -22;
    D3D11_TEXTURE2D_DESC d={0};d.Width=d.Height=d.MipLevels=d.ArraySize=1;d.Format=DXGI_FORMAT_B8G8R8A8_UNORM;d.SampleDesc.Count=1;d.Usage=D3D11_USAGE_STAGING;d.CPUAccessFlags=D3D11_CPU_ACCESS_READ;
    ID3D11Texture2D *copy=NULL;if(FAILED(ID3D11Device_CreateTexture2D(g_device,&d,NULL,&copy)))return -12;
    D3D11_BOX box={(UINT)r[0],(UINT)r[1],0,(UINT)r[0]+1,(UINT)r[1]+1,1};hmje_d3d_unbind();
    ID3D11DeviceContext_CopySubresourceRegion(g_context,(ID3D11Resource*)copy,0,0,0,0,(ID3D11Resource*)g_d3d_target[0].texture,0,&box);
    D3D11_MAPPED_SUBRESOURCE map={0};i64 result=-5;
    if(SUCCEEDED(ID3D11DeviceContext_Map(g_context,(ID3D11Resource*)copy,0,D3D11_MAP_READ,0,&map))){result=*(uint32_t*)map.pData;ID3D11DeviceContext_Unmap(g_context,(ID3D11Resource*)copy,0);}
    ID3D11Texture2D_Release(copy);return result;
}
