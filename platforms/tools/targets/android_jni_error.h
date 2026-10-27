#ifndef HMJE_ANDROID_JNI_ERROR_H
#define HMJE_ANDROID_JNI_ERROR_H
/* Clear the VM exception before returning into HMJE, keeping errno categories. */
static i64 hmje_android_platform_exception(JNIEnv *env) {
    jthrowable exception = (*env)->ExceptionOccurred(env);
    (*env)->ExceptionClear(env);
    i64 result = -5;
    if (exception) {
        jclass security = (*env)->FindClass(env, "java/lang/SecurityException");
        if (security && (*env)->IsInstanceOf(env, exception, security)) result = -13;
        if ((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
        jclass memory = (*env)->FindClass(env, "java/lang/OutOfMemoryError");
        if (memory && (*env)->IsInstanceOf(env, exception, memory)) result = -12;
        if ((*env)->ExceptionCheck(env)) (*env)->ExceptionClear(env);
        if (security) (*env)->DeleteLocalRef(env, security);
        if (memory) (*env)->DeleteLocalRef(env, memory);
        (*env)->DeleteLocalRef(env, exception);
    }
    return result;
}
#endif
