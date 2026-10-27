#include "android_jni_error.h"
/* Activity owns VIEW Intent UTF-8 bytes; JNI serializes consumers and only
 * removes the head after a complete copy. onNewIntent appends on the UI thread. */
static pthread_mutex_t hmje_android_app_url_lock = PTHREAD_MUTEX_INITIALIZER;
static i64 hmje_android_event_read(i64 operation, i64 address, i64 capacity,
                                   const char *peek_name, const char *remove_name) {
    if (operation != 0 && operation != 1) return -22;
    if (operation == 1 && (capacity < 0 || (!address && capacity))) return -22;
    if (!g_java_vm) return -38;
    JNIEnv *e = NULL;
    int attached = 0;
    jint status = (*g_java_vm)->GetEnv(g_java_vm, (void **)&e, JNI_VERSION_1_6);
    if (status == JNI_EDETACHED) {
        if ((*g_java_vm)->AttachCurrentThread(g_java_vm, &e, NULL) != JNI_OK) return -5;
        attached = 1;
    } else if (status != JNI_OK) return -5;
    i64 result = -5;
    if ((*e)->PushLocalFrame(e, 16) != JNI_OK) {
        if ((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
        result = -12; goto detach;
    }
    pthread_mutex_lock(&hmje_android_app_url_lock);
    jobject activity = hmje_android_current_activity(e);
    if (!activity) { result = -38; goto done; }
    jclass activity_class = (*e)->GetObjectClass(e, activity);
    jmethodID peek = (*e)->GetMethodID(e, activity_class, peek_name, "()[B");
    if (!peek) goto done;
    jbyteArray bytes = (*e)->CallObjectMethod(e, activity, peek);
    if ((*e)->ExceptionCheck(e)) goto done;
    if (!bytes) { result = 0; goto done; }
    result = (*e)->GetArrayLength(e, bytes);
    if (operation == 1) {
        if (!address || capacity < result) { result = -34; goto done; }
        jmethodID set_data = (*e)->GetMethodID(e, activity_class, remove_name, "()V");
        if (!set_data) { result = -5; goto done; }
        (*e)->GetByteArrayRegion(e, bytes, 0, (jsize)result, (jbyte *)(uintptr_t)address);
        if ((*e)->ExceptionCheck(e)) goto done;
        (*e)->CallVoidMethod(e, activity, set_data);
    }
done:
    if ((*e)->ExceptionCheck(e)) result = hmje_android_platform_exception(e);
    pthread_mutex_unlock(&hmje_android_app_url_lock);
    (*e)->PopLocalFrame(e, NULL);
detach:
    if (attached) (*g_java_vm)->DetachCurrentThread(g_java_vm);
    return result;
}

i64 hmje_android_app_open_url(i64 operation, i64 address, i64 capacity) {
    if (operation == 2) return 3;
    return hmje_android_event_read(operation, address, capacity, "peekHmjeURL", "removeHmjeURL");
}
i64 hmje_android_ui_drag_drop(i64 operation, i64 address, i64 capacity) {
    if (operation == 2) return 10; /* text and boundary events */
    return hmje_android_event_read(operation, address, capacity, "peekHmjeDrop", "removeHmjeDrop");
}
