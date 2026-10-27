#if !defined(__APPLE__) && !defined(_POSIX_C_SOURCE)
#define _POSIX_C_SOURCE 200809L
#endif
#include "async_host_runtime.h"
#include "hmje_platform_error.h"
#include <errno.h>
#include <pthread.h>
#include <sched.h>
#include <stdlib.h>
#include <time.h>
typedef struct timespec HmjeAsyncTime;
#define HMJE_RT_WEAK __attribute__((weak))
#define HMJE_RT_THREAD_LOCAL _Thread_local
#define HMJE_RT_MUTEX_INITIALIZER PTHREAD_MUTEX_INITIALIZER
#define HMJE_RT_ONCE_INIT PTHREAD_ONCE_INIT
#define HMJE_RT_CREATE_DETACHED PTHREAD_CREATE_DETACHED
#define hmje_rt_attr_destroy pthread_attr_destroy
#define hmje_rt_attr_init pthread_attr_init
#define hmje_rt_attr_setdetachstate pthread_attr_setdetachstate
#define hmje_rt_attr_t pthread_attr_t
#define hmje_rt_cond_broadcast pthread_cond_broadcast
#define hmje_rt_cond_destroy pthread_cond_destroy
#define hmje_rt_cond_init pthread_cond_init
#define hmje_rt_cond_signal pthread_cond_signal
#define hmje_rt_cond_t pthread_cond_t
#define hmje_rt_cond_wait pthread_cond_wait
#define hmje_rt_create pthread_create
#define hmje_rt_detach pthread_detach
#define hmje_rt_equal pthread_equal
#define hmje_rt_join pthread_join
#define hmje_rt_mutex_destroy pthread_mutex_destroy
#define hmje_rt_mutex_init pthread_mutex_init
#define hmje_rt_mutex_lock pthread_mutex_lock
#define hmje_rt_mutex_t pthread_mutex_t
#define hmje_rt_mutex_unlock pthread_mutex_unlock
#define hmje_rt_once pthread_once
#define hmje_rt_once_t pthread_once_t
#define hmje_rt_self pthread_self
#define hmje_rt_t pthread_t
static void hmje_rt_sleep_ms(uint64_t ms) {
    struct timespec delay = {(time_t)(ms / 1000), (long)(ms % 1000 * 1000000)};
    while (nanosleep(&delay, &delay) != 0 && errno == EINTR) {}
}
/* POSIX condition clock setup belongs at the pthread/OS boundary. */
static int hmje_async_condition_init(pthread_cond_t *condition) {
#if defined(__APPLE__)
    return pthread_cond_init(condition, NULL);
#else
    pthread_condattr_t attributes;
    int status = pthread_condattr_init(&attributes);
    if (status != 0) return status;
    status = pthread_condattr_setclock(&attributes, CLOCK_MONOTONIC);
    if (status == 0) status = pthread_cond_init(condition, &attributes);
    pthread_condattr_destroy(&attributes);
    return status;
#endif
}

static HmjeAsyncTime hmje_async_monotonic_after(uint64_t milliseconds) {
    HmjeAsyncTime deadline;
    if (clock_gettime(CLOCK_MONOTONIC, &deadline) != 0) __builtin_trap();
    uint64_t seconds = milliseconds / UINT64_C(1000);
    /* Saturate before converting an untrusted u64 duration to signed time_t. */
    if (seconds > (uint64_t)(INT64_MAX - deadline.tv_sec - 1)) {
        deadline.tv_sec = INT64_MAX;
        deadline.tv_nsec = 999999999;
        return deadline;
    }
    deadline.tv_sec += (time_t)seconds;
    deadline.tv_nsec += (long)((milliseconds % 1000) * 1000000);
    if (deadline.tv_nsec >= 1000000000L) {
        deadline.tv_sec += 1;
        deadline.tv_nsec -= 1000000000L;
    }
    return deadline;
}

static int hmje_async_condition_wait_until(pthread_cond_t *condition,
    pthread_mutex_t *lock, const HmjeAsyncTime *deadline) {
#if defined(__APPLE__)
    HmjeAsyncTime now, remaining;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) __builtin_trap();
    if (now.tv_sec > deadline->tv_sec ||
        (now.tv_sec == deadline->tv_sec && now.tv_nsec >= deadline->tv_nsec))
        return ETIMEDOUT;
    remaining.tv_sec = deadline->tv_sec - now.tv_sec;
    remaining.tv_nsec = deadline->tv_nsec - now.tv_nsec;
    if (remaining.tv_nsec < 0) {
        remaining.tv_sec -= 1;
        remaining.tv_nsec += 1000000000L;
    }
    return pthread_cond_timedwait_relative_np(condition, lock, &remaining);
#else
    return pthread_cond_timedwait(condition, lock, deadline);
#endif
}

static pthread_cond_t hmje_async_wake_storage;
static pthread_once_t hmje_async_wake_once = PTHREAD_ONCE_INIT;
static void hmje_async_wake_initialize(void) {
    if (hmje_async_condition_init(&hmje_async_wake_storage) != 0)
        __builtin_trap();
}
static pthread_cond_t *hmje_async_wake_address(void) {
    pthread_once(&hmje_async_wake_once, hmje_async_wake_initialize);
    return &hmje_async_wake_storage;
}
#define hmje_async_wake_condition (*hmje_async_wake_address())

static void hmje_async_channel_lock(uint64_t channel) {
    uint64_t *lock = (uint64_t *)(uintptr_t)channel;
    while (__atomic_exchange_n(lock, UINT64_C(1), __ATOMIC_ACQUIRE) != 0) {
        sched_yield();
    }
}

static void hmje_async_channel_unlock(uint64_t channel) {
    uint64_t *lock = (uint64_t *)(uintptr_t)channel;
    __atomic_store_n(lock, UINT64_C(0), __ATOMIC_RELEASE);
}


static uint64_t hmje_async_monotonic_milliseconds(void) {
    HmjeAsyncTime now;
    if (clock_gettime(CLOCK_MONOTONIC, &now) != 0) {
        abort();
    }
    return ((uint64_t)now.tv_sec * UINT64_C(1000)) +
           ((uint64_t)now.tv_nsec / UINT64_C(1000000));
}

#include "async_scheduler_bridge.inc"

__attribute__((weak)) int32_t hmje_async_host_wait_ms(uint64_t ms) { (void)ms; return -1; }
__attribute__((weak)) void hmje_async_host_wake(void) {}
