/* Android 알림: NotificationManager(채널은 API 26 이상), 허용 요청은 POST_NOTIFICATIONS(API 33 이상).
 * 일은 Java 쪽 HmjeNotifications가 하고, 이 파일은 JNI 경계와 비동기 완료만 맡는다.
 * 문자열은 modified UTF-8을 피하려고 byte[]로 넘긴다.
 *
 * 오류(양수 status, 호출 쪽에서 음수로 바뀐다):
 *   38 ENOSYS   JavaVM이 없다(APK가 아닌 실행 파일).
 *   11 EAGAIN   앞에 있는 Activity가 없어 요청 창을 띄울 수 없다.
 *   13 EACCES   사용자가 알림을 막았다.
 *   22 EINVAL   잘못된 인자.
 *   16 EBUSY    허용 요청 창이 이미 떠 있다 / 클릭 대기자가 이미 있다.
 *    5 EIO      그 밖의 Java 쪽 오류. */
#include <errno.h>
#include <jni.h>
#include <pthread.h>
#include <stdlib.h>
#include <string.h>

extern JavaVM *hmje_android_java_vm(void);
extern jobject hmje_android_current_activity(JNIEnv *env);
extern jobject hmje_android_application_context(JNIEnv *env);
void hmje_async_complete_u64(uint64_t token, int32_t status, uint64_t value);

/* 비트: 1 게시, 2 권한 요청, 4 클릭 사건, 8 같은 식별자로 교체. 배지는 표준 API가 없다. */
uint64_t hmje_plat_notification_supported(void) { return hmje_android_java_vm() ? 15 : 0; }

struct bridge { JavaVM *vm; JNIEnv *env; int attached; jobject loader; };

static void end(struct bridge *b) {
    if (b->env) {
        if ((*b->env)->ExceptionCheck(b->env)) (*b->env)->ExceptionClear(b->env);
        (*b->env)->PopLocalFrame(b->env, NULL);
    }
    if (b->attached) (*b->vm)->DetachCurrentThread(b->vm);
}

/* 0 성공, 아니면 양수 오류. 성공하면 end로 닫아야 한다. */
static int begin(struct bridge *b) {
    memset(b, 0, sizeof(*b));
    b->vm = hmje_android_java_vm();
    if (!b->vm) return ENOSYS;
    jint rc = (*b->vm)->GetEnv(b->vm, (void **)&b->env, JNI_VERSION_1_6);
    if (rc == JNI_EDETACHED) {
        if ((*b->vm)->AttachCurrentThread(b->vm, &b->env, NULL) != JNI_OK) { b->env = NULL; return EIO; }
        b->attached = 1;
    } else if (rc != JNI_OK) { b->env = NULL; return EIO; }
    JNIEnv *e = b->env;
    if ((*e)->PushLocalFrame(e, 32) != JNI_OK) {
        if ((*e)->ExceptionCheck(e)) (*e)->ExceptionClear(e);
        if (b->attached) (*b->vm)->DetachCurrentThread(b->vm);
        b->env = NULL; b->attached = 0; return ENOMEM;
    }
    jobject activity = hmje_android_current_activity(e);
    if (!activity) return EAGAIN;
    jclass activity_class = (*e)->GetObjectClass(e, activity);
    jmethodID get_loader = (*e)->GetMethodID(e, activity_class, "getClassLoader", "()Ljava/lang/ClassLoader;");
    if (!get_loader) return EIO;
    b->loader = (*e)->CallObjectMethod(e, activity, get_loader);
    return b->loader && !(*e)->ExceptionCheck(e) ? 0 : EIO;
}

static jclass find_class(struct bridge *b, const char *name) {
    JNIEnv *e = b->env;
    jclass loader_class = (*e)->GetObjectClass(e, b->loader);
    jmethodID load = (*e)->GetMethodID(e, loader_class, "loadClass", "(Ljava/lang/String;)Ljava/lang/Class;");
    jstring text = load ? (*e)->NewStringUTF(e, name) : NULL;
    if (!text) return NULL;
    jclass found = (*e)->CallObjectMethod(e, b->loader, load, text);
    return (*e)->ExceptionCheck(e) ? NULL : found;
}

static jbyteArray bytes_of(JNIEnv *e, const uint8_t *bytes, uint64_t length) {
    jbyteArray array = (*e)->NewByteArray(e, (jsize)length);
    if (array && length) (*e)->SetByteArrayRegion(e, array, 0, (jsize)length, (const jbyte *)bytes);
    return array;
}

#define NOTIFICATIONS_CLASS "net.semtle.hmje.ui.HmjeNotifications"
#define PERMISSION_CLASS "net.semtle.hmje.ui.HmjeNotificationPermission"

void hmje_ui_notification_post_async(const uint8_t *title, uint64_t title_length, const uint8_t *body,
    uint64_t body_length, const uint8_t *identifier, uint64_t identifier_length, uint64_t token) {
    /* 인자 검사(올바른 UTF-8, 빈 식별자, 128 KiB)는 HMJE 래퍼가 먼저 한다. */
    if (!identifier_length) { hmje_async_complete_u64(token, EINVAL, 0); return; }
    struct bridge b;
    int error = begin(&b);
    int64_t result = -EIO;
    if (!error) {
        JNIEnv *e = b.env;
        jclass cls = find_class(&b, NOTIFICATIONS_CLASS);
        jobject context = hmje_android_application_context(e);
        jmethodID post = cls ? (*e)->GetStaticMethodID(e, cls, "post", "(Landroid/content/Context;[B[B[B)I") : NULL;
        jbyteArray t = bytes_of(e, title, title_length), n = bytes_of(e, body, body_length),
                   i = bytes_of(e, identifier, identifier_length);
        if (post && context && t && n && i) {
            result = (*e)->CallStaticIntMethod(e, cls, post, context, t, n, i);
            if ((*e)->ExceptionCheck(e)) result = -EIO;
        }
    }
    end(&b);
    if (error) hmje_async_complete_u64(token, error, 0);
    else if (result > 0) hmje_async_complete_u64(token, 0, 1);
    else hmje_async_complete_u64(token, (int32_t)(result < 0 ? -result : EIO), 0);
}

/* ---- 허용 요청 -------------------------------------------------------------------------- */
struct wait_request { uint64_t token; int64_t java_token; };

static void *permission_worker(void *opaque) {
    struct wait_request request = *(struct wait_request *)opaque;
    free(opaque);
    struct bridge b;
    int error = begin(&b);
    int64_t result = -EIO;
    if (!error) {
        JNIEnv *e = b.env;
        jclass cls = find_class(&b, PERMISSION_CLASS), notifications = find_class(&b, NOTIFICATIONS_CLASS);
        jmethodID await = cls ? (*e)->GetStaticMethodID(e, cls, "await", "(J)I") : NULL;
        if (await) result = (*e)->CallStaticIntMethod(e, cls, await, (jlong)request.java_token);
        if ((*e)->ExceptionCheck(e)) result = -EIO;
        if (result == 1) { /* 창에서 허용했어도 채널·앱 단위로 막혀 있을 수 있다. */
            jobject context = hmje_android_application_context(e);
            jmethodID state = notifications ? (*e)->GetStaticMethodID(e, notifications, "permissionState", "(Landroid/content/Context;)I") : NULL;
            if (state && context) result = (*e)->CallStaticIntMethod(e, notifications, state, context);
            if ((*e)->ExceptionCheck(e)) result = -EIO;
        }
    }
    end(&b);
    if (error) hmje_async_complete_u64(request.token, error, 0);
    else if (result >= 0) hmje_async_complete_u64(request.token, 0, result == 1 ? 1 : 0);
    else hmje_async_complete_u64(request.token, (int32_t)-result, 0);
    return NULL;
}

void hmje_ui_notification_request_async(uint64_t token) {
    struct bridge b;
    int error = begin(&b);
    int64_t state = -EIO, java_token = 0;
    if (!error) {
        JNIEnv *e = b.env;
        jclass cls = find_class(&b, NOTIFICATIONS_CLASS);
        jobject context = hmje_android_application_context(e);
        jmethodID get = cls ? (*e)->GetStaticMethodID(e, cls, "permissionState", "(Landroid/content/Context;)I") : NULL;
        jmethodID can = cls ? (*e)->GetStaticMethodID(e, cls, "canPrompt", "(Landroid/content/Context;)Z") : NULL;
        if (get && can && context) {
            state = (*e)->CallStaticIntMethod(e, cls, get, context);
            if (!(*e)->ExceptionCheck(e) && state == 0 && (*e)->CallStaticBooleanMethod(e, cls, can, context)) {
                jmethodID start = (*e)->GetStaticMethodID(e, cls, "startPermissionRequest", "(Landroid/app/Activity;)J");
                jobject activity = hmje_android_current_activity(e);
                if (start && activity) {
                    java_token = (*e)->CallStaticLongMethod(e, cls, start, activity);
                    if ((*e)->ExceptionCheck(e)) java_token = -EIO;
                    state = java_token > 0 ? 2 : java_token;
                } else state = -EAGAIN;
            }
            if ((*e)->ExceptionCheck(e)) state = -EIO;
        }
    }
    end(&b);
    if (error) { hmje_async_complete_u64(token, error, 0); return; }
    if (state == 2) { /* 창이 떠 있다: 사용자의 답을 기다릴 스레드를 둔다. */
        struct wait_request *request = malloc(sizeof(*request));
        pthread_t thread;
        if (!request) { hmje_async_complete_u64(token, ENOMEM, 0); return; }
        request->token = token; request->java_token = java_token;
        int created = pthread_create(&thread, NULL, permission_worker, request);
        if (created) { free(request); hmje_async_complete_u64(token, created, 0); }
        else pthread_detach(thread);
        return;
    }
    if (state < 0) hmje_async_complete_u64(token, (int32_t)-state, 0);
    else hmje_async_complete_u64(token, 0, state == 1 ? 1 : 0);
}

/* ---- 클릭 -------------------------------------------------------------------------------- */
static pthread_mutex_t click_lock = PTHREAD_MUTEX_INITIALIZER;
static int click_waiter_active;

int64_t hmje_ui_notification_click_next(uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!output || !capacity || !written) return -EINVAL;
    struct bridge b;
    int error = begin(&b);
    int64_t result = error ? -error : -EIO;
    if (!error) {
        JNIEnv *e = b.env;
        jclass cls = find_class(&b, NOTIFICATIONS_CLASS);
        jmethodID peek = cls ? (*e)->GetStaticMethodID(e, cls, "peekClick", "()[B") : NULL;
        jmethodID drop = cls ? (*e)->GetStaticMethodID(e, cls, "dropClick", "()V") : NULL;
        if (peek && drop) {
            jbyteArray head = (*e)->CallStaticObjectMethod(e, cls, peek);
            if ((*e)->ExceptionCheck(e)) result = -EIO;
            else if (!head) result = 0;
            else {
                jsize length = (*e)->GetArrayLength(e, head);
                if ((uint64_t)length > capacity) result = -ERANGE; /* 항목은 남는다 */
                else {
                    if (length) (*e)->GetByteArrayRegion(e, head, 0, length, (jbyte *)output);
                    if ((*e)->ExceptionCheck(e)) result = -EIO;
                    else { *written = (uint64_t)length; (*e)->CallStaticVoidMethod(e, cls, drop); result = 1; }
                }
            }
        }
    }
    end(&b);
    return result;
}

static void *click_worker(void *opaque) {
    uint64_t token = *(uint64_t *)opaque;
    free(opaque);
    struct bridge b;
    int error = begin(&b);
    int64_t result = -EIO;
    if (!error) {
        JNIEnv *e = b.env;
        jclass cls = find_class(&b, NOTIFICATIONS_CLASS);
        jmethodID await = cls ? (*e)->GetStaticMethodID(e, cls, "awaitClick", "()I") : NULL;
        if (await) result = (*e)->CallStaticIntMethod(e, cls, await);
        if ((*e)->ExceptionCheck(e)) result = -EIO;
    }
    end(&b);
    pthread_mutex_lock(&click_lock);
    click_waiter_active = 0;
    pthread_mutex_unlock(&click_lock);
    if (error) hmje_async_complete_u64(token, error, 0);
    else if (result == 1) hmje_async_complete_u64(token, 0, 1);
    else hmje_async_complete_u64(token, (int32_t)(result < 0 ? -result : EIO), 0);
    return NULL;
}

void hmje_ui_notification_click_wait_async(uint64_t token) {
    if (!hmje_android_java_vm()) { hmje_async_complete_u64(token, ENOSYS, 0); return; }
    pthread_mutex_lock(&click_lock);
    if (click_waiter_active) { pthread_mutex_unlock(&click_lock); hmje_async_complete_u64(token, EBUSY, 0); return; }
    click_waiter_active = 1;
    pthread_mutex_unlock(&click_lock);
    uint64_t *request = malloc(sizeof(*request));
    pthread_t thread;
    int error = request ? 0 : ENOMEM;
    if (request) { *request = token; error = pthread_create(&thread, NULL, click_worker, request); }
    if (error) {
        free(request);
        pthread_mutex_lock(&click_lock); click_waiter_active = 0; pthread_mutex_unlock(&click_lock);
        hmje_async_complete_u64(token, error, 0);
    } else pthread_detach(thread);
}

int64_t hmje_ui_notification_badge(int64_t number) { (void)number; return -38; }
