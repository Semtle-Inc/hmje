/* Owned copy of syscall 109 records. Semantic construction and action policy stay
 * in HmjeUI HMJE; adapters only marshal published fields to native interfaces. */
#ifndef HMJE_ACCESSIBILITY_SNAPSHOT_H
#define HMJE_ACCESSIBILITY_SNAPSHOT_H
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#define AX_LIMIT 8192
#define AX_TEXT_LIMIT (1024 * 1024)
typedef struct AxNode { uint64_t r[18]; char *name, *value; } AxNode;
typedef struct AxSnapshot { size_t count; AxNode nodes[]; } AxSnapshot;
typedef struct AxAction { uint64_t id, kind; char *text; } AxAction;
typedef struct AxQueue { AxAction entries[64]; unsigned read, write; } AxQueue;
static void ax_snapshot_free(AxSnapshot *s) {
    if (!s) return;
    for (size_t i=0;i<s->count;i++) { free(s->nodes[i].name); free(s->nodes[i].value); }
    free(s);
}
static AxNode *ax_find(AxSnapshot *s, uint64_t id) {
    if (s) for (size_t i=0;i<s->count;i++) if (s->nodes[i].r[0]==id) return &s->nodes[i];
    return NULL;
}
static char *ax_text(uint64_t address, uint64_t length) {
    if (length>AX_TEXT_LIMIT || (length && !address)) return NULL;
    char *text=malloc((size_t)length+1);
    if (text) { if (length) memcpy(text,(void *)(uintptr_t)address,(size_t)length); text[length]=0; }
    return text;
}
static int ax_snapshot_copy(int64_t address, int64_t length, AxSnapshot **out) {
    if (length<0 || length%144 || length/144>AX_LIMIT || (length && !address)) return -22;
    size_t count=(size_t)length/144;
    AxSnapshot *s=calloc(1,sizeof(*s)+count*sizeof(AxNode));
    if (!s) return -12;
    s->count=count;
    for (size_t i=0;i<count;i++) {
        AxNode *n=&s->nodes[i]; memcpy(n->r,(char *)(uintptr_t)address+i*144,144);
        uint64_t *r=n->r;
        if (!r[0] || r[2]<1 || r[2]>7 || r[8]>1000000 || r[9]>1000000 ||
            (int64_t)r[6]<-1000000 || (int64_t)r[6]>1000000 ||
            (int64_t)r[7]<-1000000 || (int64_t)r[7]>1000000) goto invalid;
        for (size_t j=0;j<i;j++) if (s->nodes[j].r[0]==r[0]) goto invalid;
        n->name=ax_text(r[10],r[11]);
        n->value=(r[3]&32)?ax_text(0,0):ax_text(r[12],r[13]);
        if (!n->name || !n->value) goto invalid;
        if (r[3]&1) r[4]=0;
    }
    /* Parents refer only to the current snapshot, never to discarded objects. */
    for (size_t i=0;i<count;i++) {
        uint64_t parent=s->nodes[i].r[1]; size_t hops=0;
        while (parent) { AxNode *p=ax_find(s,parent); if (!p || ++hops>count) goto invalid; parent=p->r[1]; }
    }
    *out=s; return (int)count;
invalid:
    ax_snapshot_free(s); return -22;
}
static int ax_enqueue(AxSnapshot *s, AxQueue *q, uint64_t id, uint64_t kind, const char *text) {
    AxNode *n=ax_find(s,id);
    /* Value replacement uses the existing edit/focus permission. */
    uint64_t permission=kind==64?2:kind;
    if (!n || (n->r[3]&1) || !(n->r[4]&permission) || (kind==64 && (n->r[2]!=3 || (n->r[3]&32) || !(n->r[17]&1)))) return 0;
    unsigned next=(q->write+1)%64; if (next==q->read) return 0;
    char *copy=NULL;
    if (text) { size_t length=strlen(text); if (length>AX_TEXT_LIMIT) return 0; copy=ax_text((uintptr_t)text,length); if (!copy) return 0; }
    q->entries[q->write]=(AxAction){id,kind,copy}; q->write=next; return 1;
}
static int64_t ax_dequeue(AxSnapshot *s, AxQueue *q, int64_t address, int64_t length) {
    if (!address || length<16) return -22;
    while (q->read!=q->write) {
        AxAction *a=&q->entries[q->read];
        if (!ax_find(s,a->id)) { free(a->text); q->read=(q->read+1)%64; continue; }
        size_t bytes=a->text?strlen(a->text):0;
        size_t required=a->text?24+bytes:16;
        if ((uint64_t)length<required) return -34;
        uint64_t *out=(uint64_t *)(uintptr_t)address; out[0]=a->id; out[1]=a->kind;
        if (a->text) { out[2]=bytes; memcpy(out+3,a->text,bytes); }
        free(a->text); q->read=(q->read+1)%64; return (int64_t)required;
    }
    return 0;
}
static int64_t ax_queue_length(AxSnapshot *s, AxQueue *q) {
    while(q->read!=q->write && !ax_find(s,q->entries[q->read].id)) {
        free(q->entries[q->read].text); q->read=(q->read+1)%64;
    }
    if(q->read==q->write) return 0;
    AxAction *a=&q->entries[q->read]; return a->text?(int64_t)(24+strlen(a->text)):16;
}
static void ax_queue_clear(AxQueue *q) {
    while(q->read!=q->write) { free(q->entries[q->read].text); q->read=(q->read+1)%64; }
}
#endif
