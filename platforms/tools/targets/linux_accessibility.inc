/* AT-SPI2 D-Bus transport. The shared HMJE semantic tree remains authoritative.
 * GIO's public opaque C ABI avoids linking desktop libraries into headless apps. */
#include "accessibility_snapshot.h"
static void * (*ax_g_bus_get_sync)(int,void *,void **);
static void * (*ax_g_dbus_connection_call_sync)(void *,const char *,const char *,const char *,const char *,void *,void *,int,int,void *,void **);
static void * (*ax_g_dbus_connection_new_for_address_sync)(const char *,int,void *,void *,void **);
static void * (*ax_g_dbus_node_info_new_for_xml)(const char *,void **);
static void * (*ax_g_dbus_node_info_lookup_interface)(void *,const char *);
static unsigned (*ax_g_dbus_connection_register_object)(void *,const char *,void *,const void *,void *,void *,void **);
static int (*ax_g_dbus_connection_unregister_object)(void *,unsigned);
static void (*ax_g_dbus_method_invocation_return_value)(void *,void *);
static void (*ax_g_dbus_method_invocation_return_dbus_error)(void *,const char *,const char *);
static const char * (*ax_g_dbus_connection_get_unique_name)(void *);
static void * (*ax_g_variant_new)(const char *,...);
static void (*ax_g_variant_get)(void *,const char *,...);
static void (*ax_g_variant_unref)(void *);
static void * (*ax_g_variant_new_strv)(const char *const *,ptrdiff_t);
static void * (*ax_g_variant_new_array)(const void *,void *const *,size_t);
static void * (*ax_g_variant_type_new)(const char *);
static void (*ax_g_variant_type_free)(void *);
static int (*ax_g_main_context_iteration)(void *,int);
static void (*ax_g_object_unref)(void *);
static int (*ax_g_dbus_connection_emit_signal)(void *,const char *,const char *,const char *,const char *,void *,void **);
static void (*ax_g_error_free)(void *);
static char * (*ax_g_utf8_substring)(const char *,long,long);
static long (*ax_g_utf8_strlen)(const char *,ptrdiff_t);
static void (*ax_g_free)(void *);
typedef struct AxBusObject { int refs,defunct; XWindowState *window; u64 id; unsigned registrations[5]; struct AxBusObject *next; } AxBusObject;
static void ax_bus_object_release(void *data) {
    AxBusObject *o=data; if(__atomic_sub_fetch(&o->refs,1,__ATOMIC_ACQ_REL)==0) free(o);
}
static void *ax_bus, *ax_xml;
static AxBusObject *ax_objects;
static int ax_bus_attempted,ax_application_id;
static unsigned ax_cache_registration;
static void ax_bus_remove(XWindowState *window,AxSnapshot *next);
static const char *ax_root="/org/a11y/atspi/accessible/root";
static const char *ax_interfaces[]={"org.a11y.atspi.Accessible","org.a11y.atspi.Application","org.a11y.atspi.Component","org.a11y.atspi.Action","org.a11y.atspi.Text","org.a11y.atspi.EditableText"};
static void ax_bus_path(char *out,size_t size,XWindowState *window,u64 id) {
    if(!window) snprintf(out,size,"%s",ax_root);
    else snprintf(out,size,"/org/a11y/atspi/accessible/w%llu/n%llu",(unsigned long long)window->id,(unsigned long long)id);
}
static void *ax_reference(XWindowState *window,u64 id) {
    char path[128]; ax_bus_path(path,sizeof(path),window,id);
    return ax_g_variant_new("(so)",ax_g_dbus_connection_get_unique_name(ax_bus),path);
}
static AxNode *ax_bus_node(AxBusObject *o) { return o->window?ax_find(o->window->ax_snapshot,o->id):NULL; }
static int ax_bus_role(AxBusObject *o) {
    AxNode *n=ax_bus_node(o); if(!o->window) return 75; if(!n) return 23;
    static const int roles[]={0,61,43,79,7,43,51,39}; return roles[n->r[2]];
}
static const char *ax_bus_role_name(AxBusObject *o) {
    AxNode *n=ax_bus_node(o); if(!o->window) return "application"; if(!n) return "frame";
    static const char *roles[]={"","text","push button","entry","check box","push button","slider","panel"}; return roles[n->r[2]];
}
static size_t ax_bus_children(AxBusObject *o,void **refs) {
    size_t count=0;
    if(!o->window) {
        for(XWindowState *w=window_states;w;w=w->next) if(w->ax_snapshot) refs[count++]=ax_reference(w,0);
        if(main_state.ax_snapshot && !main_state.linked) refs[count++]=ax_reference(&main_state,0);
    } else if(o->window->ax_snapshot) {
        AxSnapshot *s=o->window->ax_snapshot;
        for(size_t i=0;i<s->count;i++) if(s->nodes[i].r[1]==o->id) refs[count++]=ax_reference(o->window,s->nodes[i].r[0]);
    }
    return count;
}
static void ax_bus_rect(AxBusObject *o,int coords,int *x,int *y,int *w,int *h) {
    AxNode *n=ax_bus_node(o); *x=n?(int)((i64)n->r[6]*host_scale):0; *y=n?(int)((i64)n->r[7]*host_scale):0;
    *w=n?(int)(n->r[8]*host_scale):o->window?(int)o->window->w_width:0;
    *h=n?(int)(n->r[9]*host_scale):o->window?(int)o->window->w_height:0;
    if(coords==0 && o->window && display && o->window->w_window) {
        int rx,ry; Window child;
        XTranslateCoordinates(display,o->window->w_window,DefaultRootWindow(display),0,0,&rx,&ry,&child); *x+=rx; *y+=ry;
    }
}
/* AT-SPI clients fetch the initial tree in bulk before reading live properties. */
static void *ax_bus_cache_item(AxBusObject *o) {
    AxNode *n=ax_bus_node(o); void **children=calloc(AX_LIMIT+1,sizeof(void *));
    size_t count=ax_bus_children(o,children);
    for(size_t i=0;i<count;i++) ax_g_variant_unref(children[i]); free(children);
    int index=0; if(n) { AxSnapshot *snapshot=o->window->ax_snapshot; for(size_t i=0;i<snapshot->count && &snapshot->nodes[i]!=n;i++) if(snapshot->nodes[i].r[1]==n->r[1]) index++; }
    const char *interfaces[6]; int interface_count=0; interfaces[interface_count++]=ax_interfaces[0]; interfaces[interface_count++]=ax_interfaces[o->window?2:1];
    if(n && (n->r[4]&3)) interfaces[interface_count++]=ax_interfaces[3];
    if(n && (n->r[2]==1 || n->r[2]==3)) interfaces[interface_count++]=ax_interfaces[4];
    if(n && n->r[2]==3 && !(n->r[3]&33) && (n->r[17]&1)) interfaces[interface_count++]=ax_interfaces[5];
    uint32_t state=(1u<<25)|(1u<<30);
    if(n) { if(!(n->r[3]&1)) state|=(1u<<8)|(1u<<24); if(n->r[3]&2) state|=1u<<4;
        if(n->r[3]&16) state|=1u<<12; if(n->r[4]&2) state|=1u<<11; if(n->r[2]==3 && !(n->r[3]&33) && (n->r[17]&1)) state|=1u<<7; }
    void *states[2]={ax_g_variant_new("u",state),ax_g_variant_new("u",n && n->r[2]==4?1u<<9:0)}; void *type=ax_g_variant_type_new("u");
    void *state_array=ax_g_variant_new_array(type,states,2); ax_g_variant_type_free(type);
    void *parent=o->window?(n?ax_reference(o->window,n->r[1]):ax_reference(NULL,0)):ax_g_variant_new("(so)","org.a11y.atspi.Registry",ax_root);
    const char *name=n?n->name:o->window?(o->window->w_title?o->window->w_title:"HmjeUI"):"HmjeUI";
    return ax_g_variant_new("(@(so)@(so)@(so)ii@assus@au)",ax_reference(o->window,o->id),ax_reference(NULL,0),parent,index,(int)count,
        ax_g_variant_new_strv(interfaces,interface_count),name,ax_bus_role(o),"",state_array);
}
static void ax_bus_method(void *connection,const char *sender,const char *path,const char *interface,const char *method,void *args,void *invocation,void *data) {
    (void)connection; (void)sender; (void)path; AxBusObject *o=data;
    if(o->defunct) { ax_g_dbus_method_invocation_return_dbus_error(invocation,"org.a11y.atspi.Error.Defunct","Element removed"); return; }
    AxNode *n=ax_bus_node(o); void *result=NULL;
    if(!strcmp(interface,"org.a11y.atspi.Cache") && !strcmp(method,"GetItems")) {
        size_t count=0; for(AxBusObject *item=ax_objects;item;item=item->next) count++;
        void **items=calloc(count?count:1,sizeof(void *)); size_t i=0;
        for(AxBusObject *item=ax_objects;item;item=item->next) items[i++]=ax_bus_cache_item(item);
        void *type=ax_g_variant_type_new("((so)(so)(so)iiassusau)");
        result=ax_g_variant_new("(@a((so)(so)(so)iiassusau))",ax_g_variant_new_array(type,items,count));
        ax_g_variant_type_free(type);free(items);ax_g_dbus_method_invocation_return_value(invocation,result);return;
    }
    if(o->id && !n) { ax_g_dbus_method_invocation_return_dbus_error(invocation,"org.a11y.atspi.Error.Defunct","Element removed"); return; }
    if(!strcmp(interface,ax_interfaces[0])) {
        if(!strcmp(method,"GetRole")) result=ax_g_variant_new("(u)",ax_bus_role(o));
        else if(!strcmp(method,"GetRoleName") || !strcmp(method,"GetLocalizedRoleName")) result=ax_g_variant_new("(s)",ax_bus_role_name(o));
        else if(!strcmp(method,"GetChildren") || !strcmp(method,"GetChildAtIndex")) {
            void **refs=calloc(AX_LIMIT+1,sizeof(void *)); size_t count=ax_bus_children(o,refs);
            if(!strcmp(method,"GetChildren")) { void *type=ax_g_variant_type_new("(so)"); result=ax_g_variant_new("(@a(so))",ax_g_variant_new_array(type,refs,count)); ax_g_variant_type_free(type); }
            else { int index=0; ax_g_variant_get(args,"(i)",&index); if(index>=0 && (size_t)index<count) { result=ax_g_variant_new("(@(so))",refs[index]); refs[index]=NULL; } else result=ax_g_variant_new("((so))","","/org/a11y/atspi/null");
                for(size_t i=0;i<count;i++) if(refs[i]) ax_g_variant_unref(refs[i]); }
            free(refs);
        } else if(!strcmp(method,"GetIndexInParent")) {
            int index=0; if(n) { AxSnapshot *s=o->window->ax_snapshot; for(size_t i=0;i<s->count && &s->nodes[i]!=n;i++) if(s->nodes[i].r[1]==n->r[1]) index++; }
            result=ax_g_variant_new("(i)",index);
        } else if(!strcmp(method,"GetState")) {
            uint32_t state[2]={0,0}; if(n) { if(n->r[2]==4) state[1]|=1u<<9; if(!(n->r[3]&1)) state[0]|=(1u<<8)|(1u<<24); if(n->r[3]&2) state[0]|=1u<<4;
                if(n->r[3]&16) state[0]|=1u<<12; if(n->r[4]&2) state[0]|=1u<<11; if(n->r[2]==3 && !(n->r[3]&33) && (n->r[17]&1)) state[0]|=1u<<7; }
            state[0]|=(1u<<25)|(1u<<30); void *items[2]={ax_g_variant_new("u",state[0]),ax_g_variant_new("u",state[1])}; void *type=ax_g_variant_type_new("u");
            result=ax_g_variant_new("(@au)",ax_g_variant_new_array(type,items,2)); ax_g_variant_type_free(type);
        } else if(!strcmp(method,"GetApplication")) result=ax_g_variant_new("(@(so))",ax_reference(NULL,0));
        else if(!strcmp(method,"GetInterfaces")) {
            const char *names[6]; int count=0; names[count++]=ax_interfaces[0]; names[count++]=ax_interfaces[o->window?2:1];
            if(n && (n->r[4]&3)) names[count++]=ax_interfaces[3]; if(n && (n->r[2]==1 || n->r[2]==3)) names[count++]=ax_interfaces[4]; if(n && n->r[2]==3 && !(n->r[3]&33) && (n->r[17]&1)) names[count++]=ax_interfaces[5];
            result=ax_g_variant_new("(@as)",ax_g_variant_new_strv(names,count));
        } else if(!strcmp(method,"GetAttributes")) result=ax_g_variant_new("(a{ss})",NULL);
        else if(!strcmp(method,"GetRelationSet")) result=ax_g_variant_new("(a(ua(so)))",NULL);
    } else if(!strcmp(interface,ax_interfaces[2])) {
        int coords=0,x,y,w,h;
        if(!strcmp(method,"GrabFocus")) result=ax_g_variant_new("(b)",n && ax_enqueue(o->window->ax_snapshot,&o->window->ax_queue,o->id,2,NULL));
        else { if(!strcmp(method,"GetExtents") || !strcmp(method,"GetPosition")) ax_g_variant_get(args,"(u)",&coords); ax_bus_rect(o,coords,&x,&y,&w,&h);
            if(!strcmp(method,"GetExtents")) result=ax_g_variant_new("((iiii))",x,y,w,h);
            else if(!strcmp(method,"GetPosition")) result=ax_g_variant_new("(ii)",x,y);
            else if(!strcmp(method,"GetSize")) result=ax_g_variant_new("(ii)",w,h);
            else if(!strcmp(method,"GetLayer")) result=ax_g_variant_new("(u)",3);
            else if(!strcmp(method,"GetMDIZOrder")) result=ax_g_variant_new("(n)",0);
            else if(!strcmp(method,"GetAlpha")) result=ax_g_variant_new("(d)",1.0);
        }
    } else if(!strcmp(interface,ax_interfaces[3])) {
        int index=0; if(strcmp(method,"GetActions")) ax_g_variant_get(args,"(i)",&index);
        if(!strcmp(method,"DoAction")) result=ax_g_variant_new("(b)",index==0 && n && ax_enqueue(o->window->ax_snapshot,&o->window->ax_queue,o->id,(n->r[4]&1)?1:2,NULL));
        else if(!strcmp(method,"GetName") || !strcmp(method,"GetLocalizedName")) result=ax_g_variant_new("(s)",n && n->r[2]==4?"toggle":n && n->r[2]==3?"focus":"click");
        else if(!strcmp(method,"GetDescription") || !strcmp(method,"GetKeyBinding")) result=ax_g_variant_new("(s)","");
        else if(!strcmp(method,"GetActions")) {
            const char *name=n && n->r[2]==4?"toggle":n && n->r[2]==3?"focus":"click";
            void *item=ax_g_variant_new("(sss)",name,"",""); void *type=ax_g_variant_type_new("(sss)");
            result=ax_g_variant_new("(@a(sss))",ax_g_variant_new_array(type,&item,n && (n->r[4]&3)?1:0)); ax_g_variant_type_free(type);
        }
    } else if(!strcmp(interface,ax_interfaces[4])) {
        if(!strcmp(method,"GetText")) { int start=0,end=0; ax_g_variant_get(args,"(ii)",&start,&end); const char *text=n?(n->r[2]==1?n->name:n->value):"";
            long length=ax_g_utf8_strlen(text,-1); if(end<0 || end>length) end=(int)length;
            if(start<0 || start>end) result=ax_g_variant_new("(s)",""); else { char *part=ax_g_utf8_substring(text,start,end); result=ax_g_variant_new("(s)",part); ax_g_free(part); } }
    } else if(!strcmp(interface,ax_interfaces[5]) && !strcmp(method,"SetTextContents")) {
        const char *text=""; ax_g_variant_get(args,"(&s)",&text); result=ax_g_variant_new("(b)",n && ax_enqueue(o->window->ax_snapshot,&o->window->ax_queue,o->id,64,text));
    }
    if(result) ax_g_dbus_method_invocation_return_value(invocation,result);
    else ax_g_dbus_method_invocation_return_dbus_error(invocation,"org.freedesktop.DBus.Error.NotSupported","Unsupported accessibility operation");
}
static void *ax_bus_property(void *connection,const char *sender,const char *path,const char *interface,const char *property,void **error,void *data) {
    (void)connection;(void)sender;(void)path;(void)error; AxBusObject *o=data; if(o->defunct) return NULL; AxNode *n=ax_bus_node(o);
    if(!strcmp(interface,ax_interfaces[0])) {
        if(!strcmp(property,"Name")) return ax_g_variant_new("s",n?n->name:o->window?(o->window->w_title?o->window->w_title:"HmjeUI"):"HmjeUI");
        if(!strcmp(property,"Description")) return ax_g_variant_new("s","");
        if(!strcmp(property,"Parent")) return o->window?(n?ax_reference(o->window,n->r[1]):ax_reference(NULL,0)):ax_g_variant_new("(so)","org.a11y.atspi.Registry","/org/a11y/atspi/accessible/root");
        if(!strcmp(property,"ChildCount")) { void **refs=calloc(AX_LIMIT+1,sizeof(void *)); size_t count=ax_bus_children(o,refs); for(size_t i=0;i<count;i++) ax_g_variant_unref(refs[i]); free(refs); return ax_g_variant_new("i",(int)count); }
    }
    if(!strcmp(interface,ax_interfaces[1])) {
        if(!strcmp(property,"Id")) return ax_g_variant_new("i",ax_application_id);
        if(!strcmp(property,"ToolkitName")) return ax_g_variant_new("s","HmjeUI");
        if(!strcmp(property,"Version")) return ax_g_variant_new("s","1");
        if(!strcmp(property,"AtspiVersion")) return ax_g_variant_new("s","2.1");
    }
    if(!strcmp(interface,ax_interfaces[3]) && !strcmp(property,"NActions")) return ax_g_variant_new("i",n && (n->r[4]&3)?1:0);
    if(!strcmp(interface,ax_interfaces[4])) {
        if(!strcmp(property,"CharacterCount")) return ax_g_variant_new("i",(int)ax_g_utf8_strlen(n?(n->r[2]==1?n->name:n->value):"",-1));
        if(!strcmp(property,"CaretOffset")) return ax_g_variant_new("i",0);
    }
    return NULL;
}
static int ax_bus_set_property(void *c,const char *s,const char *p,const char *i,const char *name,void *v,void **e,void *data) {
    (void)c;(void)s;(void)p;(void)i;(void)e;(void)data;
    if(strcmp(name,"Id")) return 0; ax_g_variant_get(v,"i",&ax_application_id);return 1;
}
static const struct { void (*method)(void *,const char *,const char *,const char *,const char *,void *,void *,void *); void *(*get)(void *,const char *,const char *,const char *,const char *,void **,void *); int (*set)(void *,const char *,const char *,const char *,const char *,void *,void **,void *); void *padding[8]; } ax_bus_vtable={ax_bus_method,ax_bus_property,ax_bus_set_property,{0}};
static const char ax_bus_xml[]="<node><interface name=\"org.a11y.atspi.Cache\"><method name=\"GetItems\"><arg type=\"a((so)(so)(so)iiassusau)\" direction=\"out\"/></method><signal name=\"AddAccessible\"><arg type=\"((so)(so)(so)iiassusau)\"/></signal><signal name=\"RemoveAccessible\"><arg type=\"(so)\"/></signal></interface><interface name=\"org.a11y.atspi.Accessible\"><property name=\"Name\" type=\"s\" access=\"read\"/><property name=\"Description\" type=\"s\" access=\"read\"/><property name=\"Parent\" type=\"(so)\" access=\"read\"/><property name=\"ChildCount\" type=\"i\" access=\"read\"/><method name=\"GetRole\"><arg type=\"u\" direction=\"out\"/></method><method name=\"GetRoleName\"><arg type=\"s\" direction=\"out\"/></method><method name=\"GetLocalizedRoleName\"><arg type=\"s\" direction=\"out\"/></method><method name=\"GetChildren\"><arg type=\"a(so)\" direction=\"out\"/></method><method name=\"GetChildAtIndex\"><arg type=\"i\" direction=\"in\"/><arg type=\"(so)\" direction=\"out\"/></method><method name=\"GetIndexInParent\"><arg type=\"i\" direction=\"out\"/></method><method name=\"GetState\"><arg type=\"au\" direction=\"out\"/></method><method name=\"GetApplication\"><arg type=\"(so)\" direction=\"out\"/></method><method name=\"GetInterfaces\"><arg type=\"as\" direction=\"out\"/></method><method name=\"GetAttributes\"><arg type=\"a{ss}\" direction=\"out\"/></method><method name=\"GetRelationSet\"><arg type=\"a(ua(so))\" direction=\"out\"/></method></interface><interface name=\"org.a11y.atspi.Application\"><property name=\"Id\" type=\"i\" access=\"readwrite\"/><property name=\"ToolkitName\" type=\"s\" access=\"read\"/><property name=\"Version\" type=\"s\" access=\"read\"/><property name=\"AtspiVersion\" type=\"s\" access=\"read\"/></interface><interface name=\"org.a11y.atspi.Component\"><method name=\"GetExtents\"><arg type=\"u\" direction=\"in\"/><arg type=\"(iiii)\" direction=\"out\"/></method><method name=\"GetPosition\"><arg type=\"u\" direction=\"in\"/><arg type=\"i\" direction=\"out\"/><arg type=\"i\" direction=\"out\"/></method><method name=\"GetSize\"><arg type=\"i\" direction=\"out\"/><arg type=\"i\" direction=\"out\"/></method><method name=\"GetLayer\"><arg type=\"u\" direction=\"out\"/></method><method name=\"GetMDIZOrder\"><arg type=\"n\" direction=\"out\"/></method><method name=\"GetAlpha\"><arg type=\"d\" direction=\"out\"/></method><method name=\"GrabFocus\"><arg type=\"b\" direction=\"out\"/></method></interface><interface name=\"org.a11y.atspi.Action\"><property name=\"NActions\" type=\"i\" access=\"read\"/><method name=\"DoAction\"><arg type=\"i\" direction=\"in\"/><arg type=\"b\" direction=\"out\"/></method><method name=\"GetName\"><arg type=\"i\" direction=\"in\"/><arg type=\"s\" direction=\"out\"/></method><method name=\"GetLocalizedName\"><arg type=\"i\" direction=\"in\"/><arg type=\"s\" direction=\"out\"/></method><method name=\"GetDescription\"><arg type=\"i\" direction=\"in\"/><arg type=\"s\" direction=\"out\"/></method><method name=\"GetKeyBinding\"><arg type=\"i\" direction=\"in\"/><arg type=\"s\" direction=\"out\"/></method><method name=\"GetActions\"><arg type=\"a(sss)\" direction=\"out\"/></method></interface><interface name=\"org.a11y.atspi.Text\"><property name=\"CharacterCount\" type=\"i\" access=\"read\"/><property name=\"CaretOffset\" type=\"i\" access=\"read\"/><method name=\"GetText\"><arg type=\"i\" direction=\"in\"/><arg type=\"i\" direction=\"in\"/><arg type=\"s\" direction=\"out\"/></method></interface><interface name=\"org.a11y.atspi.EditableText\"><method name=\"SetTextContents\"><arg type=\"s\" direction=\"in\"/><arg type=\"b\" direction=\"out\"/></method></interface></node>";
static void ax_bus_register(XWindowState *window,u64 id) {
    AxBusObject *o=calloc(1,sizeof(*o)); if(!o) return; o->refs=1; o->window=window;o->id=id;o->next=ax_objects;ax_objects=o;
    char path[128]; ax_bus_path(path,sizeof(path),window,id); AxNode *n=ax_bus_node(o);
    int indices[5]={0,window?2:1,3,4,5};
    for(int j=0;j<5;j++) {
        if(j>=2 && !n) break;
        if(j==2 && !(n->r[4]&3)) continue;
        if(j==3 && n->r[2]!=1 && n->r[2]!=3) continue;
        if(j==4 && (n->r[2]!=3 || (n->r[3]&33) || !(n->r[17]&1))) continue;
        __atomic_add_fetch(&o->refs,1,__ATOMIC_RELAXED);
        o->registrations[j]=ax_g_dbus_connection_register_object(ax_bus,path,ax_g_dbus_node_info_lookup_interface(ax_xml,ax_interfaces[indices[j]]),&ax_bus_vtable,o,ax_bus_object_release,NULL);
        if(!o->registrations[j]) ax_bus_object_release(o);
    }
}
static int ax_bus_init(void) {
    if(ax_bus_attempted) return ax_bus!=NULL; ax_bus_attempted=1;
    void *gio=dlopen("libgio-2.0.so.0",RTLD_NOW|RTLD_LOCAL); if(!gio) return 0;
    *(void **)(&ax_g_bus_get_sync)=dlsym(gio,"g_bus_get_sync"); if(!ax_g_bus_get_sync) return 0;
    *(void **)(&ax_g_dbus_connection_call_sync)=dlsym(gio,"g_dbus_connection_call_sync"); if(!ax_g_dbus_connection_call_sync) return 0;
    *(void **)(&ax_g_dbus_connection_new_for_address_sync)=dlsym(gio,"g_dbus_connection_new_for_address_sync"); if(!ax_g_dbus_connection_new_for_address_sync) return 0;
    *(void **)(&ax_g_dbus_node_info_new_for_xml)=dlsym(gio,"g_dbus_node_info_new_for_xml"); if(!ax_g_dbus_node_info_new_for_xml) return 0;
    *(void **)(&ax_g_dbus_node_info_lookup_interface)=dlsym(gio,"g_dbus_node_info_lookup_interface"); if(!ax_g_dbus_node_info_lookup_interface) return 0;
    *(void **)(&ax_g_dbus_connection_register_object)=dlsym(gio,"g_dbus_connection_register_object"); if(!ax_g_dbus_connection_register_object) return 0;
    *(void **)(&ax_g_dbus_connection_unregister_object)=dlsym(gio,"g_dbus_connection_unregister_object"); if(!ax_g_dbus_connection_unregister_object) return 0;
    *(void **)(&ax_g_dbus_method_invocation_return_value)=dlsym(gio,"g_dbus_method_invocation_return_value"); if(!ax_g_dbus_method_invocation_return_value) return 0;
    *(void **)(&ax_g_dbus_method_invocation_return_dbus_error)=dlsym(gio,"g_dbus_method_invocation_return_dbus_error"); if(!ax_g_dbus_method_invocation_return_dbus_error) return 0;
    *(void **)(&ax_g_dbus_connection_get_unique_name)=dlsym(gio,"g_dbus_connection_get_unique_name"); if(!ax_g_dbus_connection_get_unique_name) return 0;
    *(void **)(&ax_g_variant_new)=dlsym(gio,"g_variant_new"); if(!ax_g_variant_new) return 0;
    *(void **)(&ax_g_variant_get)=dlsym(gio,"g_variant_get"); if(!ax_g_variant_get) return 0;
    *(void **)(&ax_g_variant_unref)=dlsym(gio,"g_variant_unref"); if(!ax_g_variant_unref) return 0;
    *(void **)(&ax_g_variant_new_strv)=dlsym(gio,"g_variant_new_strv"); if(!ax_g_variant_new_strv) return 0;
    *(void **)(&ax_g_variant_new_array)=dlsym(gio,"g_variant_new_array"); if(!ax_g_variant_new_array) return 0;
    *(void **)(&ax_g_variant_type_new)=dlsym(gio,"g_variant_type_new"); if(!ax_g_variant_type_new) return 0;
    *(void **)(&ax_g_variant_type_free)=dlsym(gio,"g_variant_type_free"); if(!ax_g_variant_type_free) return 0;
    *(void **)(&ax_g_main_context_iteration)=dlsym(gio,"g_main_context_iteration"); if(!ax_g_main_context_iteration) return 0;
    *(void **)(&ax_g_object_unref)=dlsym(gio,"g_object_unref"); if(!ax_g_object_unref) return 0;
    *(void **)(&ax_g_dbus_connection_emit_signal)=dlsym(gio,"g_dbus_connection_emit_signal"); if(!ax_g_dbus_connection_emit_signal) return 0;
    *(void **)(&ax_g_error_free)=dlsym(gio,"g_error_free"); if(!ax_g_error_free) return 0;
    *(void **)(&ax_g_utf8_substring)=dlsym(gio,"g_utf8_substring"); if(!ax_g_utf8_substring) return 0;
    *(void **)(&ax_g_utf8_strlen)=dlsym(gio,"g_utf8_strlen"); if(!ax_g_utf8_strlen) return 0;
    *(void **)(&ax_g_free)=dlsym(gio,"g_free"); if(!ax_g_free) return 0;
    void *session=ax_g_bus_get_sync(2,NULL,NULL); if(!session) return 0;
    void *reply=ax_g_dbus_connection_call_sync(session,"org.a11y.Bus","/org/a11y/bus","org.a11y.Bus","GetAddress",NULL,NULL,0,2000,NULL,NULL);
    if(!reply) { ax_g_object_unref(session); return 0; }
    const char *address=NULL; ax_g_variant_get(reply,"(&s)",&address);
    ax_bus=ax_g_dbus_connection_new_for_address_sync(address,9,NULL,NULL,NULL);
    ax_g_variant_unref(reply);ax_g_object_unref(session); if(!ax_bus) return 0;
    ax_xml=ax_g_dbus_node_info_new_for_xml(ax_bus_xml,NULL); if(!ax_xml) { ax_g_object_unref(ax_bus); ax_bus=NULL;return 0; }
    ax_bus_register(NULL,0);
    __atomic_add_fetch(&ax_objects->refs,1,__ATOMIC_RELAXED);
    ax_cache_registration=ax_g_dbus_connection_register_object(ax_bus,"/org/a11y/atspi/cache",ax_g_dbus_node_info_lookup_interface(ax_xml,"org.a11y.atspi.Cache"),&ax_bus_vtable,ax_objects,ax_bus_object_release,NULL);
    reply=ax_g_dbus_connection_call_sync(ax_bus,"org.a11y.atspi.Registry",ax_root,"org.a11y.atspi.Socket","Embed",ax_g_variant_new("(@(so))",ax_reference(NULL,0)),NULL,0,2000,NULL,NULL);
    if(!reply || !ax_cache_registration) {
        if(reply) ax_g_variant_unref(reply);
        ax_bus_remove(NULL,NULL);
        if(ax_cache_registration) ax_g_dbus_connection_unregister_object(ax_bus,ax_cache_registration);
        ax_g_object_unref(ax_bus);ax_bus=NULL;return 0;
    }
    ax_g_variant_unref(reply);return 1;
}
static void ax_bus_pump(void) { if(ax_bus) for(int i=0;i<32 && ax_g_main_context_iteration(NULL,0);i++) {} }
static void ax_bus_remove(XWindowState *window,AxSnapshot *next) {
    AxBusObject **link=&ax_objects;
    while(*link) { AxBusObject *o=*link;
        if(o->window!=window) { link=&o->next; continue; }
        if(!next || (o->id && !ax_find(next,o->id))) ax_g_dbus_connection_emit_signal(ax_bus,NULL,"/org/a11y/atspi/cache","org.a11y.atspi.Cache","RemoveAccessible",ax_g_variant_new("(@(so))",ax_reference(o->window,o->id)),NULL);
        o->defunct=1;
        for(int j=0;j<5;j++) if(o->registrations[j]) ax_g_dbus_connection_unregister_object(ax_bus,o->registrations[j]);
        *link=o->next;ax_bus_object_release(o);
    }
}
static int ax_bus_changed(AxNode *a,AxNode *b) {
    if(!a || !b) return 1;
    return memcmp(a->r,b->r,10*sizeof(uint64_t)) || memcmp(a->r+14,b->r+14,4*sizeof(uint64_t)) || strcmp(a->name,b->name) || strcmp(a->value,b->value);
}
i64 hmje_posix_ui_accessibility(i64 operation,i64 address,i64 length) {
    if(operation==5) return -38; /* Preference query must not initialize AT-SPI. */
    if(operation==0) return ax_bus_init()?1:-38;
    if(operation==3) return ax_bus_init()?1:-38;
    if(!ax_bus_init()) return -38;
    if(operation==4) return ax_queue_length(active->ax_snapshot,&active->ax_queue);
    if(operation==2) return ax_dequeue(active->ax_snapshot,&active->ax_queue,address,length);
    if(operation!=1) return -38;
    AxSnapshot *next=NULL; int result=ax_snapshot_copy(address,length,&next); if(result<0) return result;
    AxSnapshot *old=active->ax_snapshot; ax_bus_remove(active,next); active->ax_snapshot=next;
    ax_bus_register(active,0); for(size_t i=0;i<next->count;i++) ax_bus_register(active,next->nodes[i].r[0]);
    for(AxBusObject *o=ax_objects;o;o=o->next) if((o->window==active || !o->window) && (!o->id || ax_bus_changed(ax_find(old,o->id),ax_find(next,o->id))))
        ax_g_dbus_connection_emit_signal(ax_bus,NULL,"/org/a11y/atspi/cache","org.a11y.atspi.Cache","AddAccessible",ax_g_variant_new("(@((so)(so)(so)iiassusau))",ax_bus_cache_item(o)),NULL);
    char path[128];ax_bus_path(path,sizeof(path),active,0);
    ax_g_dbus_connection_emit_signal(ax_bus,NULL,path,"org.a11y.atspi.Event.Object","ChildrenChanged",ax_g_variant_new("(siiv(so))","add",0,0,ax_g_variant_new("i",0),ax_g_dbus_connection_get_unique_name(ax_bus),path),NULL);
    ax_snapshot_free(old); return result;
}
static void ax_bus_close(XWindowState *window) { if(ax_bus) ax_bus_remove(window,NULL); ax_snapshot_free(window->ax_snapshot); window->ax_snapshot=NULL; ax_queue_clear(&window->ax_queue); }
