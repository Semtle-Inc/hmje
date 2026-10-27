/* ABI and OS primitives only. Policy and queue ownership live in HMJE. */
#include <stdio.h>
#include <string.h>
#include "async_scheduler_symbols.h"
#include "async_scheduler_exports.inc"
static HMJE_RT_THREAD_LOCAL uint64_t hmje_async_tls[3];
uint64_t hmje_async_plat_tls_get(uint64_t n) { if (n >= 3) abort(); return hmje_async_tls[n]; }
void hmje_async_plat_tls_set(uint64_t n, uint64_t v) { if (n >= 3) abort(); hmje_async_tls[n] = v; }
static hmje_rt_mutex_t hmje_async_primitive_locks[4] = {
    HMJE_RT_MUTEX_INITIALIZER, HMJE_RT_MUTEX_INITIALIZER,
    HMJE_RT_MUTEX_INITIALIZER, HMJE_RT_MUTEX_INITIALIZER};
static uint64_t hmje_async_primitive_lock_slots[4];
uint64_t hmje_async_plat_global_lock(uint64_t n) {
    if (n >= 4) abort();
    /* Slot values are constants, initialized before any thread can use them. */
    return (uint64_t)(uintptr_t)&hmje_async_primitive_lock_slots[n];
}
static hmje_rt_once_t hmje_async_primitive_once[2] = {HMJE_RT_ONCE_INIT, HMJE_RT_ONCE_INIT};
uint64_t hmje_async_plat_global_once(uint64_t n) {
    if (n >= 2) abort(); return (uint64_t)(uintptr_t)&hmje_async_primitive_once[n];
}
static uint64_t hmje_async_primitive_wake_slot;
uint64_t hmje_async_plat_global_condition(void) {
    /* POSIX condition initialization itself is protected by pthread_once. */
    return (uint64_t)(uintptr_t)&hmje_async_primitive_wake_slot;
}
static hmje_rt_mutex_t *hmje_async_primitive_mutex(uint64_t slot) {
    for (unsigned n = 0; n < 4; ++n)
        if (slot == (uint64_t)(uintptr_t)&hmje_async_primitive_lock_slots[n])
            return &hmje_async_primitive_locks[n];
    return (hmje_rt_mutex_t *)(uintptr_t)*(uint64_t *)(uintptr_t)slot;
}
static hmje_rt_cond_t *hmje_async_primitive_condition(uint64_t slot) {
    if (slot == (uint64_t)(uintptr_t)&hmje_async_primitive_wake_slot)
        return &hmje_async_wake_condition;
    return (hmje_rt_cond_t *)(uintptr_t)*(uint64_t *)(uintptr_t)slot;
}
void hmje_async_plat_mutex_lock(uint64_t slot) { hmje_rt_mutex_lock(hmje_async_primitive_mutex(slot)); }
void hmje_async_plat_mutex_unlock(uint64_t slot) { hmje_rt_mutex_unlock(hmje_async_primitive_mutex(slot)); }
int32_t hmje_async_plat_mutex_init(uint64_t slot, uint64_t unused) {
    (void)unused; hmje_rt_mutex_t *lock = malloc(sizeof(*lock));
    if (!lock) return ERR_NO_MEMORY;
    int status = hmje_rt_mutex_init(lock, NULL);
    if (status) { free(lock); return hmje_platform_errno(status); }
    *(uint64_t *)(uintptr_t)slot = (uint64_t)(uintptr_t)lock; return 0;
}
int32_t hmje_async_plat_mutex_destroy(uint64_t slot) {
    hmje_rt_mutex_t *lock = hmje_async_primitive_mutex(slot);
    int status = hmje_rt_mutex_destroy(lock); free(lock); return hmje_platform_errno(status);
}
int32_t hmje_async_plat_condition_init(uint64_t slot) {
    hmje_rt_cond_t *condition = malloc(sizeof(*condition));
    if (!condition) return ERR_NO_MEMORY;
    int status = hmje_async_condition_init(condition);
    if (status) { free(condition); return hmje_platform_errno(status); }
    *(uint64_t *)(uintptr_t)slot = (uint64_t)(uintptr_t)condition; return 0;
}
int32_t hmje_async_plat_cond_init(uint64_t slot, uint64_t unused) {
    (void)unused; return hmje_async_plat_condition_init(slot);
}
int32_t hmje_async_plat_cond_destroy(uint64_t slot) {
    hmje_rt_cond_t *condition = hmje_async_primitive_condition(slot);
    int status = hmje_rt_cond_destroy(condition); free(condition); return hmje_platform_errno(status);
}
void hmje_async_plat_cond_signal(uint64_t slot) { hmje_rt_cond_signal(hmje_async_primitive_condition(slot)); }
void hmje_async_plat_cond_broadcast(uint64_t slot) { hmje_rt_cond_broadcast(hmje_async_primitive_condition(slot)); }
int32_t hmje_async_plat_cond_wait(uint64_t condition, uint64_t lock) {
    return hmje_platform_errno(hmje_rt_cond_wait(hmje_async_primitive_condition(condition), hmje_async_primitive_mutex(lock)));
}
uint64_t hmje_async_plat_monotonic_milliseconds(void) { return hmje_async_monotonic_milliseconds(); }
uint64_t hmje_async_plat_db_milliseconds(void) { return hmje_async_monotonic_milliseconds(); }
uint64_t hmje_async_plat_monotonic_after(uint64_t ms) {
    uint64_t now = hmje_async_monotonic_milliseconds();
    return ms > UINT64_MAX - now ? UINT64_MAX : now + ms;
}
int32_t hmje_async_plat_condition_wait_until(uint64_t condition, uint64_t lock, uint64_t until) {
    uint64_t deadline_ms = *(uint64_t *)(uintptr_t)until;
    uint64_t now = hmje_async_monotonic_milliseconds();
    if (now >= deadline_ms) return 110;
    HmjeAsyncTime deadline = hmje_async_monotonic_after(deadline_ms - now);
    return hmje_platform_errno(hmje_async_condition_wait_until(hmje_async_primitive_condition(condition), hmje_async_primitive_mutex(lock), &deadline));
}
void hmje_async_plat_once(uint64_t once, uint64_t run) { hmje_rt_once((hmje_rt_once_t *)(uintptr_t)once, (void (*)(void))(uintptr_t)run); }
void hmje_async_plat_channel_lock(uint64_t channel) { hmje_async_channel_lock(channel); }
void hmje_async_plat_channel_unlock(uint64_t channel) { hmje_async_channel_unlock(channel); }
void hmje_async_plat_sleep_ms(uint64_t ms) { hmje_rt_sleep_ms(ms); }
int32_t hmje_async_plat_error(int32_t status) { return status; } /* primitives already normalize */
void hmje_async_plat_warn(uint64_t owner, uint64_t source) {
    fprintf(stderr, "HMJE DB 경고: 열린 트랜잭션 뒤에서 5초 넘게 기다리고 있습니다 (작업 %p, 위치 %s)\n",
            (void *)(uintptr_t)owner, source ? (char *)(uintptr_t)source : "<unknown>");
}
uint64_t hmje_async_plat_callback(uint64_t callback, uint64_t state, uint64_t request, uint64_t length, uint64_t output) {
    return ((HmjeAsyncDbBytesCallback)(uintptr_t)callback)(state, request, length, output);
}
void hmje_async_plat_cleanup(uint64_t callback, uint64_t value) { if (callback) ((void (*)(uint64_t))(uintptr_t)callback)(value); }
void hmje_async_plat_entry(uint64_t callback, uint64_t handle) { if (callback) ((void (*)(void *))(uintptr_t)callback)((void *)(uintptr_t)handle); }
int32_t hmje_async_plat_poll(uint64_t handle) {
    if (!handle) abort();
    void (**frame)(void *) = (void (**)(void *))(uintptr_t)handle;
    if (!frame[0]) return 1;
    uint64_t scope[2] = {handle, hmje_async_tls[0]};
    hmje_async_tls[0] = (uint64_t)(uintptr_t)scope;
    frame[0]((void *)(uintptr_t)handle);
    hmje_async_tls[0] = scope[1]; return frame[0] == NULL;
}
/* Scalar coroutine factory and completion-start ABI; scheduling stays in HMJE. */
uint64_t hmje_async_frame_start(uint64_t entry, uint64_t argument) {
    return (uint64_t)(uintptr_t)((void *(*)(uint64_t))(uintptr_t)entry)(argument);
}
void hmje_async_start_callback2(uint64_t entry, uint64_t a, uint64_t b, uint64_t token) {
    ((void (*)(uint64_t, uint64_t, uint64_t))(uintptr_t)entry)(a, b, token);
}
int32_t hmje_async_plat_atexit(uint64_t run) { return atexit((void (*)(void))(uintptr_t)run); }
static void *hmje_async_primitive_entry(void *argument) {
    uint64_t *record = argument, run = record[0], arg = record[1];
    free(record); ((uint64_t (*)(uint64_t))(uintptr_t)run)(arg); return NULL;
}
int32_t hmje_async_plat_create(uint64_t output, uint64_t attributes, uint64_t run, uint64_t arg) {
    uint64_t *entry = malloc(16); if (!entry) return ERR_NO_MEMORY;
    entry[0] = run; entry[1] = arg;
    hmje_rt_attr_t attr; hmje_rt_attr_t *attrp = NULL;
    int status = 0;
    if (attributes && *(uint64_t *)(uintptr_t)attributes) {
        status = hmje_rt_attr_init(&attr);
        if (!status) { attrp = &attr; status = hmje_rt_attr_setdetachstate(&attr, HMJE_RT_CREATE_DETACHED); }
    }
    hmje_rt_t thread;
    if (!status) status = hmje_rt_create(&thread, attrp, hmje_async_primitive_entry, entry);
    if (attrp) hmje_rt_attr_destroy(attrp);
    if (status) { free(entry); return hmje_platform_errno(status); }
#ifdef _WIN32
    if (attributes && *(uint64_t *)(uintptr_t)attributes) {
        *(uint64_t *)(uintptr_t)output = 0; return 0;
    }
    hmje_rt_t *storage = malloc(sizeof(*storage));
    if (!storage) abort(); *storage = thread;
    *(uint64_t *)(uintptr_t)output = (uint64_t)(uintptr_t)storage;
#else
    _Static_assert(sizeof(thread) <= 8, "pthread handle exceeds POD slot");
    *(uint64_t *)(uintptr_t)output = (uint64_t)(uintptr_t)thread;
#endif
    return 0;
}
int32_t hmje_async_plat_attr_init(uint64_t p) { *(uint64_t *)(uintptr_t)p = 0; return 0; }
int32_t hmje_async_plat_attr_setdetachstate(uint64_t p, int32_t mode) { *(uint64_t *)(uintptr_t)p = mode != 0; return 0; }
int32_t hmje_async_plat_attr_destroy(uint64_t p) { (void)p; return 0; }
#ifdef _WIN32
int32_t hmje_async_plat_detach(uint64_t t) { hmje_rt_t *thread = (void *)(uintptr_t)t; int s = hmje_rt_detach(*thread); free(thread); return s; }
int32_t hmje_async_plat_join(uint64_t t, uint64_t unused) { (void)unused; hmje_rt_t *thread = (void *)(uintptr_t)t; int s = hmje_rt_join(*thread, NULL); free(thread); return s; }
uint64_t hmje_async_plat_self(void) { return GetCurrentThreadId(); }
int32_t hmje_async_plat_equal(uint64_t self, uint64_t t) { return self == ((hmje_rt_t *)(uintptr_t)t)->id; }
#else
int32_t hmje_async_plat_detach(uint64_t t) { return hmje_platform_errno(hmje_rt_detach((hmje_rt_t)(uintptr_t)t)); }
int32_t hmje_async_plat_join(uint64_t t, uint64_t unused) { (void)unused; return hmje_platform_errno(hmje_rt_join((hmje_rt_t)(uintptr_t)t, NULL)); }
uint64_t hmje_async_plat_self(void) { return (uint64_t)(uintptr_t)hmje_rt_self(); }
int32_t hmje_async_plat_equal(uint64_t a, uint64_t b) { return hmje_rt_equal((hmje_rt_t)(uintptr_t)a, (hmje_rt_t)(uintptr_t)b); }
#endif

uint64_t hmje_async_plat_malloc(uint64_t n) { return (uint64_t)(uintptr_t)malloc((size_t)n); }
uint64_t hmje_async_plat_calloc(uint64_t n, uint64_t size) { return (uint64_t)(uintptr_t)calloc((size_t)n, (size_t)size); }
void hmje_async_plat_trap(void) { __builtin_trap(); }
