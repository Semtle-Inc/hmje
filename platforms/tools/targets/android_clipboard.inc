#include "android_jni_error.h"
/* Android ClipboardManager is called directly: no Activity template extension. */
i64 hmje_android_ui_clipboard(i64 operation, i64 address, i64 length) {
    if (operation == 2) return 3; /* read/write implementation, not access permission */
    if (operation != 0 && operation != 1) return -22;
    if (length < 0 || length > INT32_MAX || (!address && length)) return -22;
    if (!g_java_vm) return -38;
    JNIEnv *e = NULL;
    int attached = 0;
    jint status = (*g_java_vm)->GetEnv(g_java_vm, (void **)&e, JNI_VERSION_1_6);
    if (status == JNI_EDETACHED) {
        if ((*g_java_vm)->AttachCurrentThread(g_java_vm, &e, NULL) != JNI_OK) return -5;
        attached = 1;
    } else if (status != JNI_OK) return -5;
    i64 result = -5;
    if ((*e)->PushLocalFrame(e, 32) != JNI_OK) {
        if ((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
        result = -12; goto detach;
    }
    jobject context = hmje_android_application_context(e);
    if (!context) { result = -38; goto done; }
    jclass context_class = (*e)->GetObjectClass(e, context);
    jmethodID service = (*e)->GetMethodID(e, context_class, "getSystemService", "(Ljava/lang/String;)Ljava/lang/Object;");
    if (!service) goto done;
    jstring name = (*e)->NewStringUTF(e, "clipboard");
    if (!name) goto done;
    jobject clipboard = (*e)->CallObjectMethod(e, context, service, name);
    if ((*e)->ExceptionCheck(e) || !clipboard) goto done;
    jclass cls = (*e)->GetObjectClass(e, clipboard);
    jclass clip_class = (*e)->FindClass(e, "android/content/ClipData");
    if (!cls || !clip_class) goto done;
    if (operation == 1) {
        jstring text = hmje_android_ax_string(e, (u64)address, (u64)length);
        if (!text) { result = -22; goto done; }
        jmethodID plain = (*e)->GetStaticMethodID(e, clip_class, "newPlainText", "(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;");
        if (!plain) goto done;
        jobject clip = (*e)->CallStaticObjectMethod(e, clip_class, plain, NULL, text);
        if ((*e)->ExceptionCheck(e) || !clip) goto done;
        jmethodID set = (*e)->GetMethodID(e, cls, "setPrimaryClip", "(Landroid/content/ClipData;)V");
        if (!set) goto done;
        (*e)->CallVoidMethod(e, clipboard, set, clip);
        if (!(*e)->ExceptionCheck(e)) result = length;
    } else {
        jmethodID get = (*e)->GetMethodID(e, cls, "getPrimaryClip", "()Landroid/content/ClipData;");
        if (!get) goto done;
        jobject clip = (*e)->CallObjectMethod(e, clipboard, get);
        if ((*e)->ExceptionCheck(e)) goto done;
        if (!clip) { result = 0; goto done; }
        jmethodID count = (*e)->GetMethodID(e, clip_class, "getItemCount", "()I");
        jmethodID item_at = (*e)->GetMethodID(e, clip_class, "getItemAt", "(I)Landroid/content/ClipData$Item;");
        if (!count || !item_at) goto done;
        jint items = (*e)->CallIntMethod(e, clip, count);
        if ((*e)->ExceptionCheck(e)) goto done;
        if (items == 0) { result = 0; goto done; }
        jobject item = (*e)->CallObjectMethod(e, clip, item_at, 0);
        if ((*e)->ExceptionCheck(e) || !item) goto done;
        jclass item_class = (*e)->GetObjectClass(e, item);
        jmethodID coerce = (*e)->GetMethodID(e, item_class, "coerceToText", "(Landroid/content/Context;)Ljava/lang/CharSequence;");
        if (!coerce) goto done;
        jobject chars = (*e)->CallObjectMethod(e, item, coerce, context);
        if ((*e)->ExceptionCheck(e)) goto done;
        if (!chars) { result = 0; goto done; }
        jclass chars_class = (*e)->GetObjectClass(e, chars);
        jmethodID to_string = (*e)->GetMethodID(e, chars_class, "toString", "()Ljava/lang/String;");
        if (!to_string) goto done;
        jstring text = (*e)->CallObjectMethod(e, chars, to_string);
        if ((*e)->ExceptionCheck(e) || !text) goto done;
        jclass string_class = (*e)->FindClass(e, "java/lang/String");
        jmethodID get_bytes = (*e)->GetMethodID(e, string_class, "getBytes", "(Ljava/lang/String;)[B");
        jstring utf8 = (*e)->NewStringUTF(e, "UTF-8");
        if (!get_bytes || !utf8) goto done;
        jbyteArray bytes = (*e)->CallObjectMethod(e, text, get_bytes, utf8);
        if ((*e)->ExceptionCheck(e) || !bytes) goto done;
        result = (*e)->GetArrayLength(e, bytes);
        /* Matches existing desktop ABI: query/short buffer returns required bytes. */
        if (address && length >= result && result > 0)
            (*e)->GetByteArrayRegion(e, bytes, 0, (jsize)result, (jbyte *)(uintptr_t)address);
    }
done:
    if ((*e)->ExceptionCheck(e)) result = hmje_android_platform_exception(e);
    (*e)->PopLocalFrame(e, NULL);
detach:
    if (attached) (*g_java_vm)->DetachCurrentThread(g_java_vm);
    return result;
}
