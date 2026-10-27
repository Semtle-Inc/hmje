#include "file_dialog.h"
#include "file_dialog_mobile.h"
#include <jni.h>
#include <string.h>
extern JavaVM *hmje_android_java_vm(void);
extern jobject hmje_android_current_activity(JNIEnv *env);
struct bridge { JavaVM *vm; JNIEnv *env; jclass cls; int attached; };
static void end(struct bridge *b) {
    if (b->env) {
        if ((*b->env)->ExceptionCheck(b->env)) (*b->env)->ExceptionClear(b->env);
        (*b->env)->PopLocalFrame(b->env, NULL);
    }
    if (b->attached) (*b->vm)->DetachCurrentThread(b->vm);
}
static int begin(struct bridge *b) {
    memset(b, 0, sizeof(*b)); b->vm = hmje_android_java_vm();
    if (!b->vm) return 0;
    jint rc = (*b->vm)->GetEnv(b->vm, (void **)&b->env, JNI_VERSION_1_6);
    if (rc == JNI_EDETACHED) {
        if ((*b->vm)->AttachCurrentThread(b->vm, &b->env, NULL) != JNI_OK) { b->env=NULL; return 0; }
        b->attached=1;
    } else if (rc != JNI_OK) { b->env=NULL; return 0; }
    JNIEnv *e=b->env;
    if ((*e)->PushLocalFrame(e, 16) != JNI_OK) {
        if ((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
        if (b->attached) (*b->vm)->DetachCurrentThread(b->vm);
        b->env=NULL; b->attached=0; return 0;
    }
    jobject activity=hmje_android_current_activity(e);
    if (!activity) return 0;
    jclass ac=(*e)->GetObjectClass(e,activity);
    jmethodID get=(*e)->GetMethodID(e,ac,"getClassLoader","()Ljava/lang/ClassLoader;");
    if (!get) return 0;
    jobject loader=(*e)->CallObjectMethod(e,activity,get);
    if (!loader || (*e)->ExceptionCheck(e)) return 0;
    jclass lc=(*e)->GetObjectClass(e,loader);
    jmethodID load=(*e)->GetMethodID(e,lc,"loadClass","(Ljava/lang/String;)Ljava/lang/Class;");
    if (!load) return 0;
    jstring name=(*e)->NewStringUTF(e,"net.semtle.hmje.ui.HmjeFilePicker");
    if (!name) return 0;
    b->cls=(*e)->CallObjectMethod(e,loader,load,name);
    return b->cls && !(*e)->ExceptionCheck(e);
}
int64_t hmje_ui_file_request_start(int64_t action) {
    if (action != 1 && action != 2) return -1;
    struct bridge b; int64_t result=-2;
    if (begin(&b)) {
        JNIEnv *e=b.env;
        jmethodID method=(*e)->GetStaticMethodID(e,b.cls,"start","(Landroid/app/Activity;I)J");
        if (method) result=(*e)->CallStaticLongMethod(e,b.cls,method,hmje_android_current_activity(e),(jint)action);
        if ((*e)->ExceptionCheck(e)) result=-2;
    }
    end(&b); return result;
}
int64_t hmje_ui_file_request_poll(int64_t token, uint8_t *out, uint64_t cap, uint64_t *written) {
    if (written) *written=0;
    if (token<=0 || !out || !cap || !written || cap>INT64_MAX) return -1;
    struct bridge b; int64_t result=-2;
    if (begin(&b)) {
        JNIEnv *e=b.env;
        jmethodID status=(*e)->GetStaticMethodID(e,b.cls,"status","(J)I");
        if (status) result=(*e)->CallStaticIntMethod(e,b.cls,status,(jlong)token);
        if (result==1 && !(*e)->ExceptionCheck(e)) {
            jmethodID locator=(*e)->GetStaticMethodID(e,b.cls,"locator","(J)[B");
            jbyteArray data=locator ? (*e)->CallStaticObjectMethod(e,b.cls,locator,(jlong)token) : NULL;
            result=-2;
            if (data && !(*e)->ExceptionCheck(e)) {
                jsize length=(*e)->GetArrayLength(e,data);
                if ((uint64_t)length>cap) result=-3;
                else if (length>0) {
                    /* Copy through owned bytes: JNI failure never changes caller output. */
                    jbyte *bytes=(*e)->GetByteArrayElements(e,data,NULL);
                    if (bytes) { memcpy(out,bytes,(size_t)length); *written=(uint64_t)length; result=1; (*e)->ReleaseByteArrayElements(e,data,bytes,JNI_ABORT); }
                }
            }
        }
        if ((*e)->ExceptionCheck(e)) result=-2;
    }
    end(&b); return result;
}
static int64_t operation(int64_t token, const char *name) {
    if (token<=0) return -1;
    struct bridge b; int64_t result=-2;
    if (begin(&b)) {
        JNIEnv *e=b.env; jmethodID method=(*e)->GetStaticMethodID(e,b.cls,name,"(J)I");
        if (method) result=(*e)->CallStaticIntMethod(e,b.cls,method,(jlong)token);
        if ((*e)->ExceptionCheck(e)) result=-2;
    }
    end(&b); return result;
}
int64_t hmje_ui_file_request_fd(int64_t token) { return operation(token,"fd"); }
int64_t hmje_ui_file_request_release(int64_t token) { return operation(token,"release"); }
/* Keep the old synchronous path-only API honest. */
#include "file_dialog_stub.c"
