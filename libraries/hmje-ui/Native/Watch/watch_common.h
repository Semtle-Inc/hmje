#ifndef HMJE_UI_WATCH_COMMON_H
#define HMJE_UI_WATCH_COMMON_H
#include <errno.h>
#include <fnmatch.h>
#include <pthread.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

void hmje_async_complete_u64(uint64_t token, int32_t status, uint64_t value);

typedef struct WatchEvent {
    struct WatchEvent *next;
    char *path;
    uint64_t kind;
} WatchEvent;
typedef struct WatchBase {
    pthread_mutex_t lock;
    pthread_cond_t changed;
    WatchEvent *first, *last;
    size_t count;
    uint64_t delay_ms, last_ms;
    int stopped, waiter_active, waiter_count, error;
    char *root, *excludes;
    /* Optional caller spelling when the backend resolves its internal root. */
    char *event_root;
} WatchBase;

/* Public handles are table ids, never addresses. A stopped watch is freed, so
 * a consumer that still holds its handle (an await completed but the task has
 * not resumed yet, or a plain second stop) would otherwise read freed memory.
 * Ids are never reused: any id up to the last one issued that is no longer in
 * the table is a stopped watch (-ECANCELED); anything else is invalid (-EINVAL).
 * Every call pins the watch (`uses`) while it runs and stop unlinks the slot
 * first, then waits for the calls in flight, so teardown never races a caller. */
typedef struct WatchSlot {
    struct WatchSlot *next;
    int64_t id;
    void *watch;
    unsigned uses;
} WatchSlot;
static pthread_mutex_t watch_table_lock = PTHREAD_MUTEX_INITIALIZER;
static pthread_cond_t watch_table_idle = PTHREAD_COND_INITIALIZER;
static WatchSlot *watch_table;
static int64_t watch_last_id;

static int64_t watch_publish(void *watch) {
    WatchSlot *slot = calloc(1, sizeof(*slot));
    if (!slot) return -ENOMEM;
    slot->watch = watch;
    pthread_mutex_lock(&watch_table_lock);
    slot->id = ++watch_last_id;
    slot->next = watch_table;
    watch_table = slot;
    pthread_mutex_unlock(&watch_table_lock);
    return slot->id;
}
/* Returns the pinned slot (watch in slot->watch) or NULL with *error set to
 * EINVAL (never issued) or ECANCELED (stopped). Pair with watch_unpin. */
static WatchSlot *watch_pin(int64_t id, int *error) {
    WatchSlot *slot = NULL;
    *error = EINVAL;
    if (id <= 0) return NULL;
    pthread_mutex_lock(&watch_table_lock);
    for (slot = watch_table; slot && slot->id != id; slot = slot->next) {}
    if (slot) slot->uses++;
    else if (id <= watch_last_id) *error = ECANCELED;
    pthread_mutex_unlock(&watch_table_lock);
    return slot;
}
static void watch_unpin(WatchSlot *slot) {
    pthread_mutex_lock(&watch_table_lock);
    if (--slot->uses == 0) pthread_cond_broadcast(&watch_table_idle);
    pthread_mutex_unlock(&watch_table_lock);
}
/* Unlinks the handle so no new call can reach the watch, waits for the calls
 * already running, and hands the watch to the caller for teardown. Only one
 * of several concurrent stops gets it; the others see ECANCELED. */
static void *watch_retire(int64_t id, int *error) {
    WatchSlot **link;
    *error = EINVAL;
    if (id <= 0) return NULL;
    pthread_mutex_lock(&watch_table_lock);
    for (link = &watch_table; *link && (*link)->id != id; link = &(*link)->next) {}
    WatchSlot *slot = *link;
    if (!slot) {
        if (id <= watch_last_id) *error = ECANCELED;
        pthread_mutex_unlock(&watch_table_lock);
        return NULL;
    }
    *link = slot->next;
    while (slot->uses) pthread_cond_wait(&watch_table_idle, &watch_table_lock);
    pthread_mutex_unlock(&watch_table_lock);
    void *watch = slot->watch;
    free(slot);
    return watch;
}

static uint64_t watch_now_ms(void) {
    struct timespec now;
    clock_gettime(CLOCK_MONOTONIC, &now);
    return (uint64_t)now.tv_sec * 1000 + (uint64_t)now.tv_nsec / 1000000;
}
static char *watch_span(const uint8_t *bytes, uint64_t length) {
    if (!bytes || !length || length > 131072 || memchr(bytes, 0, (size_t)length)) return NULL;
    char *copy = malloc((size_t)length + 1);
    if (!copy) return NULL;
    memcpy(copy, bytes, (size_t)length);
    copy[length] = 0;
    return copy;
}
static void watch_base_init(WatchBase *watch, char *root, char *excludes, uint64_t delay_ms) {
    pthread_mutex_init(&watch->lock, NULL);
    pthread_cond_init(&watch->changed, NULL);
    watch->event_root = NULL;
    watch->root = root;
    watch->excludes = excludes;
    watch->delay_ms = delay_ms;
}
static int watch_excluded(WatchBase *watch, const char *path) {
    const char *relative = path;
    size_t root_length = strlen(watch->root);
    if (strncmp(path, watch->root, root_length) == 0 && path[root_length] == '/') relative += root_length + 1;
    if (!watch->excludes) return 0;
    const char *cursor = watch->excludes;
    while (*cursor) {
        const char *end = strchr(cursor, '\n');
        size_t length = end ? (size_t)(end - cursor) : strlen(cursor);
        if (length && length < 4096) {
            char pattern[4096];
            memcpy(pattern, cursor, length);
            pattern[length] = 0;
            if (fnmatch(pattern, relative, 0) == 0) return 1;
            const char *part = relative;
            while (*part) {
                const char *slash = strchr(part, '/');
                size_t part_length = slash ? (size_t)(slash - part) : strlen(part);
                char component[4096];
                if (part_length < sizeof(component)) {
                    memcpy(component, part, part_length); component[part_length] = 0;
                    if (fnmatch(pattern, component, 0) == 0) return 1;
                }
                if (!slash) break;
                part = slash + 1;
            }
        }
        if (!end) break;
        cursor = end + 1;
    }
    return 0;
}
static void watch_push(WatchBase *watch, const char *path, uint64_t kind) {
    if (!path || watch_excluded(watch, path)) return;
    WatchEvent *event = calloc(1, sizeof(*event));
    if (!event) return;
    if (watch->event_root) {
        size_t root_length = strcmp(watch->root, "/") ? strlen(watch->root) : 0;
        size_t prefix_length = strlen(watch->event_root);
        size_t suffix_length = strlen(path + root_length);
        event->path = malloc(prefix_length + suffix_length + 1);
        if (event->path) {
            memcpy(event->path, watch->event_root, prefix_length);
            memcpy(event->path + prefix_length, path + root_length, suffix_length + 1);
        }
    } else event->path = strdup(path);
    if (!event->path) { free(event); return; }
    event->kind = kind;
    pthread_mutex_lock(&watch->lock);
    if (watch->stopped || watch->count >= 4096) {
        pthread_mutex_unlock(&watch->lock);
        free(event->path); free(event); return;
    }
    if (watch->last) watch->last->next = event;
    else watch->first = event;
    watch->last = event;
    watch->count++;
    watch->last_ms = watch_now_ms();
    pthread_cond_broadcast(&watch->changed);
    pthread_mutex_unlock(&watch->lock);
}
/* Backend failures must wake an async waiter rather than silently hang. */
static inline void watch_fail(WatchBase *watch, int error) {
    pthread_mutex_lock(&watch->lock);
    watch->error = error;
    pthread_cond_broadcast(&watch->changed);
    pthread_mutex_unlock(&watch->lock);
}
static void *watch_wait_worker(void *pointer) {
    struct { WatchBase *watch; uint64_t token; } *request = pointer;
    WatchBase *watch = request->watch;
    uint64_t token = request->token;
    free(request);
    pthread_mutex_lock(&watch->lock);
    while (!watch->stopped && !watch->error) {
        uint64_t now = watch_now_ms();
        if (watch->first && now >= watch->last_ms + watch->delay_ms) break;
        if (!watch->first) pthread_cond_wait(&watch->changed, &watch->lock);
        else {
            uint64_t remaining = watch->last_ms + watch->delay_ms - now;
            struct timespec deadline;
            clock_gettime(CLOCK_REALTIME, &deadline);
            deadline.tv_sec += (time_t)(remaining / 1000);
            deadline.tv_nsec += (long)(remaining % 1000) * 1000000;
            if (deadline.tv_nsec >= 1000000000) { deadline.tv_sec++; deadline.tv_nsec -= 1000000000; }
            pthread_cond_timedwait(&watch->changed, &watch->lock, &deadline);
        }
    }
    int stopped = watch->stopped, error = watch->error;
    /* Completion can resume a consumer immediately; it may await again. Keep
     * the worker counted until completion returns so stop still waits for it. */
    watch->waiter_active = 0;
    pthread_mutex_unlock(&watch->lock);
    hmje_async_complete_u64(token, error, stopped ? 0 : 1);
    pthread_mutex_lock(&watch->lock);
    watch->waiter_count--;
    pthread_cond_broadcast(&watch->changed);
    pthread_mutex_unlock(&watch->lock);
    return NULL;
}
/* Returns 0 once the worker owns the completion, else the error to complete
 * with. The caller completes errors after unpinning the handle, so a consumer
 * that stops the watch from that completion cannot wait on its own pin. */
static int watch_wait_begin(WatchBase *watch, uint64_t token) {
    pthread_mutex_lock(&watch->lock);
    if (watch->stopped || watch->waiter_active) {
        pthread_mutex_unlock(&watch->lock);
        return EBUSY;
    }
    watch->waiter_active = 1;
    watch->waiter_count++;
    pthread_mutex_unlock(&watch->lock);
    struct { WatchBase *watch; uint64_t token; } *request = malloc(sizeof(*request));
    if (!request) {
        pthread_mutex_lock(&watch->lock);
        watch->waiter_active = 0; watch->waiter_count--;
        pthread_cond_broadcast(&watch->changed);
        pthread_mutex_unlock(&watch->lock);
        return ENOMEM;
    }
    request->watch = watch; request->token = token;
    pthread_t thread;
    int error = pthread_create(&thread, NULL, watch_wait_worker, request);
    if (error) {
        free(request);
        pthread_mutex_lock(&watch->lock);
        watch->waiter_active = 0; watch->waiter_count--;
        pthread_cond_broadcast(&watch->changed);
        pthread_mutex_unlock(&watch->lock);
        return error;
    }
    pthread_detach(thread);
    return 0;
}
static int64_t watch_next(WatchBase *watch, uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!watch || !output || !written || capacity < 8) return -EINVAL;
    pthread_mutex_lock(&watch->lock);
    if (watch->stopped) { pthread_mutex_unlock(&watch->lock); return -ECANCELED; }
    if (watch->error) { int error = watch->error; pthread_mutex_unlock(&watch->lock); return -error; }
    if (!watch->first || watch_now_ms() < watch->last_ms + watch->delay_ms) {
        pthread_mutex_unlock(&watch->lock); return 0;
    }
    /* Serialize whole leading events while they fit. The rest stay queued for the
     * next call, which the (already elapsed) coalescing deadline releases at once. */
    size_t size = 8;
    uint64_t count = 0;
    WatchEvent *event = watch->first;
    while (event) {
        size_t length = strlen(event->path);
        if (capacity - size < 16 || length > capacity - size - 16) break;
        size += 16 + length;
        count++;
        event = event->next;
    }
    if (!count) {
        /* The first event alone is larger than the whole buffer. Discard just
         * that event and report it, so the handle and the rest of the queue
         * stay usable instead of failing every later call. */
        WatchEvent *dropped = watch->first;
        watch->first = dropped->next;
        if (!watch->first) watch->last = NULL;
        watch->count--;
        free(dropped->path); free(dropped);
        pthread_mutex_unlock(&watch->lock);
        return -ERANGE;
    }
    memcpy(output, &count, 8);
    size_t offset = 8;
    for (uint64_t index = 0; index < count; ++index) {
        WatchEvent *current = watch->first;
        size_t length = strlen(current->path);
        uint64_t bytes = length;
        memcpy(output + offset, &current->kind, 8); offset += 8;
        memcpy(output + offset, &bytes, 8); offset += 8;
        memcpy(output + offset, current->path, length); offset += length;
        watch->first = current->next;
        free(current->path); free(current);
    }
    if (!watch->first) watch->last = NULL;
    watch->count -= (size_t)count;
    *written = offset;
    pthread_mutex_unlock(&watch->lock);
    return 1;
}
static void watch_base_destroy(WatchBase *watch) {
    pthread_mutex_lock(&watch->lock);
    watch->stopped = 1;
    pthread_cond_broadcast(&watch->changed);
    while (watch->waiter_count) pthread_cond_wait(&watch->changed, &watch->lock);
    WatchEvent *event = watch->first;
    while (event) { WatchEvent *next = event->next; free(event->path); free(event); event = next; }
    pthread_mutex_unlock(&watch->lock);
    pthread_cond_destroy(&watch->changed);
    pthread_mutex_destroy(&watch->lock);
    free(watch->root); free(watch->excludes); free(watch->event_root);
}
/* The shared bodies of the public next/wait entry points. */
static int64_t watch_handle_next(int64_t handle, uint8_t *output, uint64_t capacity, uint64_t *written) {
    int error;
    WatchSlot *slot = watch_pin(handle, &error);
    if (!slot) { if (written) *written = 0; return -error; }
    int64_t status = watch_next((WatchBase *)slot->watch, output, capacity, written);
    watch_unpin(slot);
    return status;
}
static void watch_handle_wait_async(int64_t handle, uint64_t token) {
    int error;
    WatchSlot *slot = watch_pin(handle, &error);
    /* A stopped handle ends the await like a stop does (ready = 0). */
    if (!slot) { hmje_async_complete_u64(token, error == ECANCELED ? 0 : error, 0); return; }
    int status = watch_wait_begin((WatchBase *)slot->watch, token);
    watch_unpin(slot);
    if (status) hmje_async_complete_u64(token, status, 0);
}
#endif
