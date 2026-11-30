/* COM is the transport; HmjeUI builds roles, labels, bounds and action IDs. */
#include <uiautomation.h>
#include <stddef.h>
#include "accessibility_snapshot.h"
#pragma comment(lib, "uiautomationcore.lib")
#pragma comment(lib, "oleaut32.lib")
typedef struct AxWin {
    LONG refs; SRWLOCK lock; HWND hwnd; u64 scale;
    AxSnapshot *snapshot; AxQueue queue;
} AxWin;
typedef struct AxProvider {
    IRawElementProviderSimple simple;
    IRawElementProviderFragment fragment;
    IRawElementProviderFragmentRoot root;
    IInvokeProvider invoke;
    IValueProvider value;
    IToggleProvider toggle;
    LONG refs; AxWin *host; u64 id;
} AxProvider;
static void ax_win_release(AxWin *h) {
    if (InterlockedDecrement(&h->refs)==0) { ax_snapshot_free(h->snapshot); ax_queue_clear(&h->queue); free(h); }
}
static HRESULT ax_query(AxProvider *p, REFIID iid, void **out) {
    if (!out) return E_POINTER;
    *out=NULL;
    if (IsEqualIID(iid,&IID_IUnknown) || IsEqualIID(iid,&IID_IRawElementProviderSimple)) *out=&p->simple;
    else if (IsEqualIID(iid,&IID_IRawElementProviderFragment)) *out=&p->fragment;
    else if (!p->id && IsEqualIID(iid,&IID_IRawElementProviderFragmentRoot)) *out=&p->root;
    else if (IsEqualIID(iid,&IID_IInvokeProvider)) *out=&p->invoke;
    else if (IsEqualIID(iid,&IID_IValueProvider)) *out=&p->value;
    else if (IsEqualIID(iid,&IID_IToggleProvider)) *out=&p->toggle;
    else return E_NOINTERFACE;
    InterlockedIncrement(&p->refs); return S_OK;
}
static ULONG ax_release(AxProvider *p) {
    LONG refs=InterlockedDecrement(&p->refs);
    if (!refs) { ax_win_release(p->host); free(p); }
    return refs;
}
static AxProvider *ax_provider(AxWin *host,u64 id);
static AxNode *ax_win_node(AxProvider *p) { return ax_find(p->host->snapshot,p->id); }
static int ax_win_live(AxProvider *p) { return p->host->hwnd && (!p->id || ax_win_node(p)); }
static BSTR ax_bstr(const char *s) {
    int length=MultiByteToWideChar(CP_UTF8,MB_ERR_INVALID_CHARS,s,-1,NULL,0);
    if (!length) return NULL;
    BSTR result=SysAllocStringLen(NULL,length-1);
    if (result) MultiByteToWideChar(CP_UTF8,MB_ERR_INVALID_CHARS,s,-1,result,length);
    return result;
}
static HRESULT ax_options(AxProvider *p,enum ProviderOptions *out) { (void)p; *out=ProviderOptions_ServerSideProvider; return S_OK; }
static HRESULT ax_pattern(AxProvider *p,PATTERNID pattern,IUnknown **out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock); AxNode *n=ax_win_node(p);
    if (n) {
        if (pattern==UIA_InvokePatternId && (n->r[4]&1) && n->r[2]!=4) *out=(IUnknown *)&p->invoke;
        if (pattern==UIA_TogglePatternId && n->r[2]==4 && (n->r[4]&1)) *out=(IUnknown *)&p->toggle;
        if (pattern==UIA_ValuePatternId && n->r[2]==3) *out=(IUnknown *)&p->value;
    }
    if (*out) InterlockedIncrement(&p->refs);
    ReleaseSRWLockShared(&p->host->lock); return S_OK;
}
static HRESULT ax_property(AxProvider *p,PROPERTYID property,VARIANT *out) {
    VariantInit(out); AcquireSRWLockShared(&p->host->lock);
    if (!ax_win_live(p)) { ReleaseSRWLockShared(&p->host->lock); return UIA_E_ELEMENTNOTAVAILABLE; }
    AxNode *n=ax_win_node(p); u64 role=n?n->r[2]:7,state=n?n->r[3]:0;
    if (property==UIA_ControlTypePropertyId) {
        static const int roles[]={0,UIA_TextControlTypeId,UIA_ButtonControlTypeId,UIA_EditControlTypeId,UIA_CheckBoxControlTypeId,UIA_ButtonControlTypeId,UIA_SliderControlTypeId,UIA_GroupControlTypeId};
        out->vt=VT_I4; out->lVal=roles[role];
    } else if (property==UIA_NamePropertyId || property==UIA_AutomationIdPropertyId) {
        char id[64]; snprintf(id,sizeof(id),"hmje.%llu",p->id);
        out->vt=VT_BSTR; out->bstrVal=ax_bstr(property==UIA_NamePropertyId?(n?n->name:"HmjeUI"):id);
    } else if (property==UIA_IsEnabledPropertyId || property==UIA_HasKeyboardFocusPropertyId ||
               property==UIA_IsKeyboardFocusablePropertyId || property==UIA_IsPasswordPropertyId ||
               property==UIA_IsControlElementPropertyId || property==UIA_IsContentElementPropertyId) {
        out->vt=VT_BOOL; int value=1;
        if (property==UIA_IsEnabledPropertyId) value=!(state&1);
        if (property==UIA_HasKeyboardFocusPropertyId) value=(state&16)!=0;
        if (property==UIA_IsKeyboardFocusablePropertyId) value=n && (n->r[4]&2);
        if (property==UIA_IsPasswordPropertyId) value=(state&32)!=0;
        out->boolVal=value?VARIANT_TRUE:VARIANT_FALSE;
    }
    ReleaseSRWLockShared(&p->host->lock); return S_OK;
}
static HRESULT ax_host_provider(AxProvider *p,IRawElementProviderSimple **out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock);
    HRESULT hr=p->host->hwnd?(!p->id?UiaHostProviderFromHwnd(p->host->hwnd,out):S_OK):UIA_E_ELEMENTNOTAVAILABLE;
    ReleaseSRWLockShared(&p->host->lock); return hr;
}
static HRESULT ax_navigate(AxProvider *p,enum NavigateDirection direction,IRawElementProviderFragment **out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock);
    if (!ax_win_live(p)) { ReleaseSRWLockShared(&p->host->lock); return UIA_E_ELEMENTNOTAVAILABLE; }
    AxSnapshot *s=p->host->snapshot; AxNode *n=ax_win_node(p); u64 id=0; int found=0;
    if (direction==NavigateDirection_Parent && n) { id=n->r[1]; found=1; }
    else if (s && (direction==NavigateDirection_FirstChild || direction==NavigateDirection_LastChild)) {
        for(size_t i=0;i<s->count;i++) if(s->nodes[i].r[1]==p->id) { id=s->nodes[i].r[0]; found=1; if(direction==NavigateDirection_FirstChild) break; }
    } else if (n && s) {
        size_t index=(size_t)(n-s->nodes);
        if(direction==NavigateDirection_NextSibling) for(size_t i=index+1;i<s->count;i++) if(s->nodes[i].r[1]==n->r[1]) { id=s->nodes[i].r[0]; found=1; break; }
        if(direction==NavigateDirection_PreviousSibling) for(size_t i=index;i>0;i--) if(s->nodes[i-1].r[1]==n->r[1]) { id=s->nodes[i-1].r[0]; found=1; break; }
    }
    if(found) { AxProvider *next=ax_provider(p->host,id); if(next) *out=&next->fragment; }
    ReleaseSRWLockShared(&p->host->lock); return found && !*out?E_OUTOFMEMORY:S_OK;
}
static HRESULT ax_runtime_id(AxProvider *p,SAFEARRAY **out) {
    int values[]={UiaAppendRuntimeId,(int)(p->id>>32),(int)p->id}; *out=SafeArrayCreateVector(VT_I4,0,3);
    if(!*out) return E_OUTOFMEMORY;
    for(LONG i=0;i<3;i++) SafeArrayPutElement(*out,&i,&values[i]); return S_OK;
}
static HRESULT ax_bounds(AxProvider *p,struct UiaRect *out) {
    memset(out,0,sizeof(*out)); AcquireSRWLockShared(&p->host->lock);
    if(!ax_win_live(p)) { ReleaseSRWLockShared(&p->host->lock); return UIA_E_ELEMENTNOTAVAILABLE; }
    POINT origin={0,0}; ClientToScreen(p->host->hwnd,&origin); AxNode *n=ax_win_node(p);
    RECT client={0}; GetClientRect(p->host->hwnd,&client); double scale=(double)p->host->scale;
    out->left=origin.x+(n?(i64)n->r[6]*scale:0); out->top=origin.y+(n?(i64)n->r[7]*scale:0);
    out->width=n?n->r[8]*scale:client.right; out->height=n?n->r[9]*scale:client.bottom;
    ReleaseSRWLockShared(&p->host->lock); return S_OK;
}
static HRESULT ax_embedded(AxProvider *p,SAFEARRAY **out) { (void)p; *out=NULL; return S_OK; }
static HRESULT ax_action(AxProvider *p,u64 kind,const char *text) {
    AcquireSRWLockExclusive(&p->host->lock);
    HRESULT hr=!ax_win_live(p)?UIA_E_ELEMENTNOTAVAILABLE:ax_enqueue(p->host->snapshot,&p->host->queue,p->id,kind,text)?S_OK:UIA_E_NOTSUPPORTED;
    if(hr==S_OK) PostMessageW(p->host->hwnd,WM_NULL,0,0);
    ReleaseSRWLockExclusive(&p->host->lock); return hr;
}
static HRESULT ax_focus(AxProvider *p) { return ax_action(p,2,NULL); }
static HRESULT ax_fragment_root(AxProvider *p,IRawElementProviderFragmentRoot **out) {
    AxProvider *root=ax_provider(p->host,0); *out=root?&root->root:NULL; return root?S_OK:E_OUTOFMEMORY;
}
static HRESULT ax_at_point(AxProvider *p,double x,double y,IRawElementProviderFragment **out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock); AxSnapshot *s=p->host->snapshot;
    POINT o={0,0}; if(p->host->hwnd) ClientToScreen(p->host->hwnd,&o); double scale=(double)p->host->scale;
    if(s) for(size_t i=s->count;i>0;i--) { AxNode *n=&s->nodes[i-1]; double left=o.x+(i64)n->r[6]*scale,top=o.y+(i64)n->r[7]*scale;
        if(x>=left && y>=top && x<left+n->r[8]*scale && y<top+n->r[9]*scale) { AxProvider *next=ax_provider(p->host,n->r[0]); if(next) *out=&next->fragment; break; } }
    ReleaseSRWLockShared(&p->host->lock); return S_OK;
}
static HRESULT ax_get_focus(AxProvider *p,IRawElementProviderFragment **out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock); AxSnapshot *s=p->host->snapshot;
    if(s) for(size_t i=0;i<s->count;i++) if(s->nodes[i].r[3]&16) { AxProvider *next=ax_provider(p->host,s->nodes[i].r[0]); if(next) *out=&next->fragment; break; }
    ReleaseSRWLockShared(&p->host->lock); return S_OK;
}
static HRESULT ax_invoke(AxProvider *p) { return ax_action(p,1,NULL); }
static HRESULT ax_set_value(AxProvider *p,LPCWSTR text) {
    if(!text) return E_INVALIDARG;
    int length=WideCharToMultiByte(CP_UTF8,WC_ERR_INVALID_CHARS,text,-1,NULL,0,NULL,NULL);
    if(length<=0 || length>AX_TEXT_LIMIT+1) return E_INVALIDARG;
    char *utf8=malloc(length); if(!utf8) return E_OUTOFMEMORY;
    WideCharToMultiByte(CP_UTF8,WC_ERR_INVALID_CHARS,text,-1,utf8,length,NULL,NULL);
    HRESULT hr=ax_action(p,64,utf8); free(utf8); return hr;
}
static HRESULT ax_get_value(AxProvider *p,BSTR *out) {
    *out=NULL; AcquireSRWLockShared(&p->host->lock); AxNode *n=ax_win_node(p);
    HRESULT hr=n?S_OK:UIA_E_ELEMENTNOTAVAILABLE; if(n) *out=ax_bstr(n->value);
    ReleaseSRWLockShared(&p->host->lock); return hr;
}
static HRESULT ax_readonly(AxProvider *p,BOOL *out) {
    AcquireSRWLockShared(&p->host->lock); AxNode *n=ax_win_node(p); *out=!n || (n->r[3]&33) || !(n->r[4]&2) || !(n->r[17]&1);
    ReleaseSRWLockShared(&p->host->lock); return n?S_OK:UIA_E_ELEMENTNOTAVAILABLE;
}
static HRESULT ax_toggle(AxProvider *p) { return ax_action(p,1,NULL); }
static HRESULT ax_toggle_state(AxProvider *p,enum ToggleState *out) {
    AcquireSRWLockShared(&p->host->lock); AxNode *n=ax_win_node(p); *out=n && (n->r[3]&2)?ToggleState_On:ToggleState_Off;
    ReleaseSRWLockShared(&p->host->lock); return n?S_OK:UIA_E_ELEMENTNOTAVAILABLE;
}
static HRESULT STDMETHODCALLTYPE simple_query(IRawElementProviderSimple *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,simple))),iid,out); }
static ULONG STDMETHODCALLTYPE simple_addref(IRawElementProviderSimple *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,simple)))->refs); }
static ULONG STDMETHODCALLTYPE simple_release(IRawElementProviderSimple *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,simple)))); }
static HRESULT STDMETHODCALLTYPE simple_ax_options(IRawElementProviderSimple *self,enum ProviderOptions *out) { return ax_options(((AxProvider *)((char *)self - offsetof(AxProvider,simple))),out); }
static HRESULT STDMETHODCALLTYPE simple_ax_pattern(IRawElementProviderSimple *self,PATTERNID id,IUnknown **out) { return ax_pattern(((AxProvider *)((char *)self - offsetof(AxProvider,simple))),id,out); }
static HRESULT STDMETHODCALLTYPE simple_ax_property(IRawElementProviderSimple *self,PROPERTYID id,VARIANT *out) { return ax_property(((AxProvider *)((char *)self - offsetof(AxProvider,simple))),id,out); }
static HRESULT STDMETHODCALLTYPE simple_ax_host_provider(IRawElementProviderSimple *self,IRawElementProviderSimple **out) { return ax_host_provider(((AxProvider *)((char *)self - offsetof(AxProvider,simple))),out); }
static IRawElementProviderSimpleVtbl simple_vtable={simple_query,simple_addref,simple_release,simple_ax_options,simple_ax_pattern,simple_ax_property,simple_ax_host_provider};
static HRESULT STDMETHODCALLTYPE fragment_query(IRawElementProviderFragment *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),iid,out); }
static ULONG STDMETHODCALLTYPE fragment_addref(IRawElementProviderFragment *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,fragment)))->refs); }
static ULONG STDMETHODCALLTYPE fragment_release(IRawElementProviderFragment *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,fragment)))); }
static HRESULT STDMETHODCALLTYPE fragment_ax_navigate(IRawElementProviderFragment *self,enum NavigateDirection d,IRawElementProviderFragment **out) { return ax_navigate(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),d,out); }
static HRESULT STDMETHODCALLTYPE fragment_ax_runtime_id(IRawElementProviderFragment *self,SAFEARRAY **out) { return ax_runtime_id(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),out); }
static HRESULT STDMETHODCALLTYPE fragment_ax_bounds(IRawElementProviderFragment *self,struct UiaRect *out) { return ax_bounds(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),out); }
static HRESULT STDMETHODCALLTYPE fragment_ax_embedded(IRawElementProviderFragment *self,SAFEARRAY **out) { return ax_embedded(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),out); }
static HRESULT STDMETHODCALLTYPE fragment_ax_focus(IRawElementProviderFragment *self) { return ax_focus(((AxProvider *)((char *)self - offsetof(AxProvider,fragment)))); }
static HRESULT STDMETHODCALLTYPE fragment_ax_fragment_root(IRawElementProviderFragment *self,IRawElementProviderFragmentRoot **out) { return ax_fragment_root(((AxProvider *)((char *)self - offsetof(AxProvider,fragment))),out); }
static IRawElementProviderFragmentVtbl fragment_vtable={fragment_query,fragment_addref,fragment_release,fragment_ax_navigate,fragment_ax_runtime_id,fragment_ax_bounds,fragment_ax_embedded,fragment_ax_focus,fragment_ax_fragment_root};
static HRESULT STDMETHODCALLTYPE root_query(IRawElementProviderFragmentRoot *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,root))),iid,out); }
static ULONG STDMETHODCALLTYPE root_addref(IRawElementProviderFragmentRoot *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,root)))->refs); }
static ULONG STDMETHODCALLTYPE root_release(IRawElementProviderFragmentRoot *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,root)))); }
static HRESULT STDMETHODCALLTYPE root_ax_at_point(IRawElementProviderFragmentRoot *self,double x,double y,IRawElementProviderFragment **out) { return ax_at_point(((AxProvider *)((char *)self - offsetof(AxProvider,root))),x,y,out); }
static HRESULT STDMETHODCALLTYPE root_ax_get_focus(IRawElementProviderFragmentRoot *self,IRawElementProviderFragment **out) { return ax_get_focus(((AxProvider *)((char *)self - offsetof(AxProvider,root))),out); }
static IRawElementProviderFragmentRootVtbl root_vtable={root_query,root_addref,root_release,root_ax_at_point,root_ax_get_focus};
static HRESULT STDMETHODCALLTYPE invoke_query(IInvokeProvider *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,invoke))),iid,out); }
static ULONG STDMETHODCALLTYPE invoke_addref(IInvokeProvider *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,invoke)))->refs); }
static ULONG STDMETHODCALLTYPE invoke_release(IInvokeProvider *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,invoke)))); }
static HRESULT STDMETHODCALLTYPE invoke_ax_invoke(IInvokeProvider *self) { return ax_invoke(((AxProvider *)((char *)self - offsetof(AxProvider,invoke)))); }
static IInvokeProviderVtbl invoke_vtable={invoke_query,invoke_addref,invoke_release,invoke_ax_invoke};
static HRESULT STDMETHODCALLTYPE value_query(IValueProvider *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,value))),iid,out); }
static ULONG STDMETHODCALLTYPE value_addref(IValueProvider *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,value)))->refs); }
static ULONG STDMETHODCALLTYPE value_release(IValueProvider *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,value)))); }
static HRESULT STDMETHODCALLTYPE value_ax_set_value(IValueProvider *self,LPCWSTR text) { return ax_set_value(((AxProvider *)((char *)self - offsetof(AxProvider,value))),text); }
static HRESULT STDMETHODCALLTYPE value_ax_get_value(IValueProvider *self,BSTR *out) { return ax_get_value(((AxProvider *)((char *)self - offsetof(AxProvider,value))),out); }
static HRESULT STDMETHODCALLTYPE value_ax_readonly(IValueProvider *self,BOOL *out) { return ax_readonly(((AxProvider *)((char *)self - offsetof(AxProvider,value))),out); }
static IValueProviderVtbl value_vtable={value_query,value_addref,value_release,value_ax_set_value,value_ax_get_value,value_ax_readonly};
static HRESULT STDMETHODCALLTYPE toggle_query(IToggleProvider *self,REFIID iid,void **out) { return ax_query(((AxProvider *)((char *)self - offsetof(AxProvider,toggle))),iid,out); }
static ULONG STDMETHODCALLTYPE toggle_addref(IToggleProvider *self) { return InterlockedIncrement(&((AxProvider *)((char *)self - offsetof(AxProvider,toggle)))->refs); }
static ULONG STDMETHODCALLTYPE toggle_release(IToggleProvider *self) { return ax_release(((AxProvider *)((char *)self - offsetof(AxProvider,toggle)))); }
static HRESULT STDMETHODCALLTYPE toggle_ax_toggle(IToggleProvider *self) { return ax_toggle(((AxProvider *)((char *)self - offsetof(AxProvider,toggle)))); }
static HRESULT STDMETHODCALLTYPE toggle_ax_toggle_state(IToggleProvider *self,enum ToggleState *out) { return ax_toggle_state(((AxProvider *)((char *)self - offsetof(AxProvider,toggle))),out); }
static IToggleProviderVtbl toggle_vtable={toggle_query,toggle_addref,toggle_release,toggle_ax_toggle,toggle_ax_toggle_state};
static AxProvider *ax_provider(AxWin *host,u64 id) {
    AxProvider *p=calloc(1,sizeof(*p)); if(!p) return NULL;
    p->simple.lpVtbl=&simple_vtable;
    p->fragment.lpVtbl=&fragment_vtable;
    p->root.lpVtbl=&root_vtable;
    p->invoke.lpVtbl=&invoke_vtable;
    p->value.lpVtbl=&value_vtable;
    p->toggle.lpVtbl=&toggle_vtable;
    p->refs=1; p->host=host; p->id=id; InterlockedIncrement(&host->refs); return p;
}
static AxWin *ax_window_context(hmje_windows_window *window) {
    if(!window->ax) { window->ax=calloc(1,sizeof(AxWin)); if(window->ax) { window->ax->refs=1; InitializeSRWLock(&window->ax->lock); window->ax->hwnd=window->hwnd; window->ax->scale=window->scale; } }
    return window->ax;
}
static void ax_win_notify_text(AxProvider *p,PROPERTYID property,const char *old,const char *value) {
    if(!strcmp(old,value)) return;
    VARIANT before,after; VariantInit(&before);VariantInit(&after);
    before.vt=after.vt=VT_BSTR;before.bstrVal=ax_bstr(old);after.bstrVal=ax_bstr(value);
    UiaRaiseAutomationPropertyChangedEvent(&p->simple,property,before,after);
    VariantClear(&before);VariantClear(&after);
}
static void ax_win_notify_state(AxProvider *p,PROPERTYID property,u64 old,u64 value,u64 bit,BOOL integer) {
    if(!((old^value)&bit)) return;
    VARIANT before,after;VariantInit(&before);VariantInit(&after);
    if(integer) { before.vt=after.vt=VT_I4;before.lVal=(old&bit)?ToggleState_On:ToggleState_Off;after.lVal=(value&bit)?ToggleState_On:ToggleState_Off; }
    else { before.vt=after.vt=VT_BOOL;before.boolVal=(old&bit)?VARIANT_TRUE:VARIANT_FALSE;after.boolVal=(value&bit)?VARIANT_TRUE:VARIANT_FALSE; }
    UiaRaiseAutomationPropertyChangedEvent(&p->simple,property,before,after);
}
static void ax_win_notify(AxWin *h,AxSnapshot *old,AxSnapshot *next) {
    int topology=!old || old->count!=next->count;
    for(size_t i=0;i<next->count;i++) {
        AxNode *n=&next->nodes[i],*previous=ax_find(old,n->r[0]);
        if(!previous || previous->r[1]!=n->r[1] || previous->r[2]!=n->r[2]) topology=1;
        AxProvider *p=ax_provider(h,n->r[0]);if(!p) continue;
        if(previous) {
            ax_win_notify_text(p,UIA_NamePropertyId,previous->name,n->name);
            if(n->r[2]==3) ax_win_notify_text(p,UIA_ValueValuePropertyId,previous->value,n->value);
            ax_win_notify_state(p,UIA_IsEnabledPropertyId,~previous->r[3],~n->r[3],1,FALSE);
            ax_win_notify_state(p,UIA_HasKeyboardFocusPropertyId,previous->r[3],n->r[3],16,FALSE);
            if(n->r[2]==4) ax_win_notify_state(p,UIA_ToggleToggleStatePropertyId,previous->r[3],n->r[3],2,TRUE);
        }
        if((n->r[3]&16) && (!previous || !(previous->r[3]&16))) UiaRaiseAutomationEvent(&p->simple,UIA_AutomationFocusChangedEventId);
        ax_release(p);
    }
    if(topology) { AxProvider *root=ax_provider(h,0);if(root) { UiaRaiseStructureChangedEvent(&root->simple,StructureChangeType_ChildrenInvalidated,NULL,0);ax_release(root); } }
}
i64 hmje_windows_ui_accessibility(i64 operation,i64 address,i64 length) {
    if(operation==5) {
        BOOL enabled=TRUE;
        return SystemParametersInfoW(SPI_GETCLIENTAREAANIMATION,0,&enabled,0)
            ? (enabled ? 0 : 1) : -38;
    }
    if(operation==0) return 1;
    if(operation==3) return 1; /* A UIA client may connect after the first publish. */
    if(!g_win || g_win->closed) return -22;
    AxWin *h=ax_window_context(g_win); if(!h) return -12;
    if(operation==4) { AcquireSRWLockExclusive(&h->lock); i64 result=ax_queue_length(h->snapshot,&h->queue); ReleaseSRWLockExclusive(&h->lock); return result; }
    if(operation==2) { AcquireSRWLockExclusive(&h->lock); i64 result=ax_dequeue(h->snapshot,&h->queue,address,length); ReleaseSRWLockExclusive(&h->lock); return result; }
    if(operation!=1) return -38;
    AxSnapshot *next=NULL; int result=ax_snapshot_copy(address,length,&next); if(result<0) return result;
    AcquireSRWLockExclusive(&h->lock); AxSnapshot *old=h->snapshot; h->snapshot=next; h->scale=g_win->scale;
    ReleaseSRWLockExclusive(&h->lock); ax_win_notify(h,old,next); ax_snapshot_free(old); return result;
}
static LRESULT ax_get_object(HWND hwnd,WPARAM wparam,LPARAM lparam) {
    AxWin *h=ax_window_context(g_win); if(!h) return 0;
    AxProvider *p=ax_provider(h,0); if(!p) return 0;
    LRESULT result=UiaReturnRawElementProvider(hwnd,wparam,lparam,&p->simple); ax_release(p); return result;
}
static void ax_window_close(hmje_windows_window *window) {
    if(!window) return;
    AxWin *h=window->ax; if(!h) return;
    AcquireSRWLockExclusive(&h->lock); h->hwnd=NULL; ax_queue_clear(&h->queue); ax_snapshot_free(h->snapshot); h->snapshot=NULL;
    ReleaseSRWLockExclusive(&h->lock); window->ax=NULL; ax_win_release(h);
}

static BOOL ax_window_pending(hmje_windows_window *window) {
    AxWin *h=window->ax; if(!h) return FALSE;
    AcquireSRWLockShared(&h->lock); BOOL pending=h->queue.read!=h->queue.write;
    ReleaseSRWLockShared(&h->lock); return pending;
}
