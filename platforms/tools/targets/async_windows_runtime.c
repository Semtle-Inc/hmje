/* Win32 primitive boundary for the shared scheduler. */
#include "async_host_runtime.h"
#include "hmje_platform_error.h"
#include <windows.h>
#include <errno.h>
#include <stdlib.h>
#include <stdint.h>
#define HMJE_RT_WEAK
#define HMJE_RT_THREAD_LOCAL _Thread_local
#define HMJE_RT_MUTEX_INITIALIZER SRWLOCK_INIT
#define HMJE_RT_ONCE_INIT INIT_ONCE_STATIC_INIT
#define HMJE_RT_CREATE_DETACHED 1
#define hmje_rt_mutex_t SRWLOCK
#define hmje_rt_cond_t CONDITION_VARIABLE
#define hmje_rt_once_t INIT_ONCE
#define hmje_rt_mutex_lock AcquireSRWLockExclusive
#define hmje_rt_mutex_unlock ReleaseSRWLockExclusive
#define hmje_rt_cond_signal WakeConditionVariable
#define hmje_rt_cond_broadcast WakeAllConditionVariable
#define __builtin_trap() abort()
typedef uint64_t HmjeAsyncTime;
typedef struct { HANDLE handle; DWORD id; } hmje_rt_t;
typedef int hmje_rt_attr_t;
static int hmje_rt_mutex_init(SRWLOCK *lock, void *unused) {
    (void)unused; InitializeSRWLock(lock); return 0;
}
static int hmje_rt_mutex_destroy(SRWLOCK *lock) { (void)lock; return 0; }
static int hmje_rt_cond_init(CONDITION_VARIABLE *condition, void *unused) {
    (void)unused; InitializeConditionVariable(condition); return 0;
}
static int hmje_async_condition_init(CONDITION_VARIABLE *condition) {
    return hmje_rt_cond_init(condition, NULL);
}
static int hmje_rt_cond_destroy(CONDITION_VARIABLE *condition) {
    (void)condition; return 0;
}
static int hmje_rt_cond_wait(CONDITION_VARIABLE *condition, SRWLOCK *lock) {
    if (SleepConditionVariableSRW(condition, lock, INFINITE, 0)) return 0;
    return ERR_IO;
}
static HmjeAsyncTime hmje_async_monotonic_after(uint64_t ms) {
    uint64_t now = GetTickCount64();
    return ms > UINT64_MAX - now ? UINT64_MAX : now + ms;
}
static int hmje_async_condition_wait_until(CONDITION_VARIABLE *condition,
    SRWLOCK *lock, const HmjeAsyncTime *deadline) {
    uint64_t now = GetTickCount64();
    if (now >= *deadline) return ETIMEDOUT;
    uint64_t remaining = *deadline - now;
    DWORD delay = remaining >= INFINITE ? INFINITE - 1 : (DWORD)remaining;
    if (SleepConditionVariableSRW(condition, lock, delay, 0)) return 0;
    /* A chunk timeout is not the absolute deadline for very long waits. */
    if (GetLastError() == ERROR_TIMEOUT)
        return GetTickCount64() >= *deadline ? ETIMEDOUT : 0;
    abort();
}
static BOOL CALLBACK hmje_rt_once_run(INIT_ONCE *once, void *arg, void **context) {
    (void)once; (void)context; ((void (*)(void))arg)(); return TRUE;
}
static void hmje_rt_once(INIT_ONCE *once, void (*run)(void)) {
    if (!InitOnceExecuteOnce(once, hmje_rt_once_run, (void *)run, NULL)) abort();
}
static CONDITION_VARIABLE hmje_async_wake_condition = CONDITION_VARIABLE_INIT;
static void hmje_async_channel_lock(uint64_t channel) {
    volatile LONG64 *lock = (volatile LONG64 *)(uintptr_t)channel;
    while (InterlockedExchange64(lock, 1) != 0) SwitchToThread();
}
static void hmje_async_channel_unlock(uint64_t channel) {
    InterlockedExchange64((volatile LONG64 *)(uintptr_t)channel, 0);
}
static uint64_t hmje_async_monotonic_milliseconds(void) { return GetTickCount64(); }
static void hmje_rt_sleep_ms(uint64_t ms) {
    while (ms >= INFINITE) { Sleep(INFINITE - 1); ms -= INFINITE - 1; }
    Sleep((DWORD)ms);
}
typedef struct { void *(*run)(void *); void *arg; } HmjeThreadEntry;
static DWORD WINAPI hmje_rt_thread_entry(void *arg) {
    HmjeThreadEntry entry = *(HmjeThreadEntry *)arg;
    free(arg); entry.run(entry.arg); return 0;
}
static int hmje_rt_create(hmje_rt_t *thread, hmje_rt_attr_t *attr,
    void *(*run)(void *), void *arg) {
    HmjeThreadEntry *entry = malloc(sizeof(*entry));
    if (!entry) return ERR_NO_MEMORY;
    entry->run = run; entry->arg = arg;
    thread->handle = CreateThread(NULL, 0, hmje_rt_thread_entry, entry, 0, &thread->id);
    if (!thread->handle) {
        int status = hmje_platform_win32_error(GetLastError()); free(entry); return status;
    }
    if (attr && *attr == HMJE_RT_CREATE_DETACHED) CloseHandle(thread->handle);
    return 0;
}
static int hmje_rt_detach(hmje_rt_t thread) { CloseHandle(thread.handle); return 0; }
static int hmje_rt_join(hmje_rt_t thread, void *unused) {
    (void)unused; WaitForSingleObject(thread.handle, INFINITE); CloseHandle(thread.handle); return 0;
}
static hmje_rt_t hmje_rt_self(void) { hmje_rt_t thread = {NULL, GetCurrentThreadId()}; return thread; }
static int hmje_rt_equal(hmje_rt_t left, hmje_rt_t right) { return left.id == right.id; }
static int hmje_rt_attr_init(hmje_rt_attr_t *attr) { *attr = 0; return 0; }
static int hmje_rt_attr_destroy(hmje_rt_attr_t *attr) { (void)attr; return 0; }
static int hmje_rt_attr_setdetachstate(hmje_rt_attr_t *attr, int detached) { *attr = detached; return 0; }
#include "async_scheduler_bridge.inc"

int64_t hmje_host_process_wait_io(int64_t child_id, int64_t descriptor);
typedef struct { int64_t child_id, descriptor; uint64_t token; } HmjeProcessIOWait;
static void *hmje_process_io_wait_worker(void *pointer) {
    HmjeProcessIOWait *request = pointer;
    int64_t ready = hmje_host_process_wait_io(request->child_id, request->descriptor);
    hmje_async_complete_u64(request->token, ready < 0 ? (int32_t)-ready : 0,
                            ready < 0 ? 0 : (uint64_t)ready);
    free(request); return NULL;
}
void hmje_host_process_wait_io_async(int64_t child_id, int64_t descriptor, uint64_t token) {
    HmjeProcessIOWait *request = malloc(sizeof(*request));
    if (!request) { hmje_async_complete_u64(token, ERR_NO_MEMORY, 0); return; }
    request->child_id = child_id; request->descriptor = descriptor; request->token = token;
    hmje_rt_t worker;
    hmje_rt_attr_t attr = HMJE_RT_CREATE_DETACHED;
    int status = hmje_rt_create(&worker, &attr, hmje_process_io_wait_worker, request);
    if (status) { free(request); hmje_async_complete_u64(token, status, 0); }
}

int32_t hmje_async_host_wait_ms(uint64_t ms) { (void)ms; return -1; }
void hmje_async_host_wake(void) {}
