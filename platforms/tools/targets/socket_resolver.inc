/* OS resolver ownership only. HMJE owns the deadline and candidate policy.
 * A dropped lookup never writes into caller storage. At most 16 OS lookups
 * can remain blocked; saturation fails explicitly instead of growing threads. */
#ifdef _WIN32
#include <process.h>
typedef CRITICAL_SECTION resolver_lock;
#define RESOLVER_LOCK_INIT(p) InitializeCriticalSection(p)
#define RESOLVER_LOCK(p) EnterCriticalSection(p)
#define RESOLVER_UNLOCK(p) LeaveCriticalSection(p)
#define RESOLVER_LOCK_DESTROY(p) DeleteCriticalSection(p)
static SRWLOCK resolver_slots_lock = SRWLOCK_INIT;
#define SLOTS_LOCK() AcquireSRWLockExclusive(&resolver_slots_lock)
#define SLOTS_UNLOCK() ReleaseSRWLockExclusive(&resolver_slots_lock)
#else
typedef pthread_mutex_t resolver_lock;
#define RESOLVER_LOCK_INIT(p) pthread_mutex_init(p, NULL)
#define RESOLVER_LOCK(p) pthread_mutex_lock(p)
#define RESOLVER_UNLOCK(p) pthread_mutex_unlock(p)
#define RESOLVER_LOCK_DESTROY(p) pthread_mutex_destroy(p)
static pthread_mutex_t resolver_slots_lock = PTHREAD_MUTEX_INITIALIZER;
#define SLOTS_LOCK() pthread_mutex_lock(&resolver_slots_lock)
#define SLOTS_UNLOCK() pthread_mutex_unlock(&resolver_slots_lock)
#endif
#ifndef HMJE_RESOLVER_INITIALIZE
#ifdef _WIN32
#define HMJE_RESOLVER_INITIALIZE() ((int)hmje_plat_socket_init())
#else
#define HMJE_RESOLVER_INITIALIZE() 0
#endif
#endif
static unsigned resolver_slots;
/* Optional cancellation context for an async adapter's dedicated OS worker.
 * The adapter keeps its event alive until completion, so this token stays valid. */
extern int32_t hmje_async_event_is_abandoned(uint64_t token);
#ifdef _WIN32
static __declspec(thread) uint64_t resolver_cancel_token;
#else
static _Thread_local uint64_t resolver_cancel_token;
#endif
void hmje_plat_resolver_set_cancel_token(uint64_t token) {
    resolver_cancel_token = token;
}
typedef struct {
    resolver_lock lock;
    int done, dropped, status;
    struct addrinfo *result;
    char name[256], service[6];
} hmje_resolver_job;
static void resolver_free(hmje_resolver_job *job) {
    if (job->result) freeaddrinfo(job->result);
    RESOLVER_LOCK_DESTROY(&job->lock);
    free(job);
    SLOTS_LOCK();
    --resolver_slots;
    SLOTS_UNLOCK();
}
#ifdef _WIN32
static unsigned __stdcall resolver_run(void *opaque) {
#else
static void *resolver_run(void *opaque) {
#endif
    hmje_resolver_job *job = opaque;
    struct addrinfo hints = {0}, *result = NULL;
    hints.ai_socktype = SOCK_STREAM;
    hints.ai_protocol = IPPROTO_TCP;
    int status = HMJE_RESOLVER_INITIALIZE();
    if (!status && (getaddrinfo(job->name, job->service, &hints, &result) != 0 || !result))
        status = -113;
    RESOLVER_LOCK(&job->lock);
    job->result = result;
    job->status = status;
    job->done = 1;
    int dropped = job->dropped;
    RESOLVER_UNLOCK(&job->lock);
    if (dropped) resolver_free(job);
    return 0;
}
int64_t hmje_plat_resolver_start(const char *name, const char *service, uint64_t *output) {
    if (!output) return -22;
    *output = 0;
    if (resolver_cancel_token && hmje_async_event_is_abandoned(resolver_cancel_token)) return -125;
    if (!name || !service || strlen(name) >= 256 || strlen(service) >= 6) return -22;
    SLOTS_LOCK();
    if (resolver_slots == 16) { SLOTS_UNLOCK(); return -11; }
    ++resolver_slots;
    SLOTS_UNLOCK();
    hmje_resolver_job *job = calloc(1, sizeof(*job));
    if (!job) {
        SLOTS_LOCK(); --resolver_slots; SLOTS_UNLOCK();
        return -12;
    }
    RESOLVER_LOCK_INIT(&job->lock);
    memcpy(job->name, name, strlen(name) + 1);
    memcpy(job->service, service, strlen(service) + 1);
#ifdef _WIN32
    uintptr_t thread = _beginthreadex(NULL, 0, resolver_run, job, 0, NULL);
    if (thread) { CloseHandle((HANDLE)thread); *output = (uint64_t)(uintptr_t)job; return 0; }
#else
    pthread_t thread;
    if (pthread_create(&thread, NULL, resolver_run, job) == 0) {
        pthread_detach(thread);
        *output = (uint64_t)(uintptr_t)job;
        return 0;
    }
#endif
    resolver_free(job);
    return -5;
}
int64_t hmje_plat_resolver_poll(uint64_t value, struct addrinfo **output) {
    if (resolver_cancel_token && hmje_async_event_is_abandoned(resolver_cancel_token)) return -125;
    hmje_resolver_job *job = (void *)(uintptr_t)value;
    RESOLVER_LOCK(&job->lock);
    int64_t status = 1;
    if (job->done) {
        status = job->status;
        if (!status && !job->result) status = -113;
        if (!status) { *output = job->result; job->result = NULL; }
    }
    RESOLVER_UNLOCK(&job->lock);
    return status;
}
void hmje_plat_resolver_drop(uint64_t value) {
    hmje_resolver_job *job = (void *)(uintptr_t)value;
    RESOLVER_LOCK(&job->lock);
    job->dropped = 1;
    int done = job->done;
    RESOLVER_UNLOCK(&job->lock);
    if (done) resolver_free(job);
}
void hmje_plat_resolver_pause(void) {
#ifdef _WIN32
    Sleep(1);
#else
    struct timespec delay = {0, 1000000};
    nanosleep(&delay, NULL);
#endif
}
