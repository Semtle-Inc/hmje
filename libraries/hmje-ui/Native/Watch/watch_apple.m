#import <Foundation/Foundation.h>
#import <CoreServices/CoreServices.h>
#include "watch_common.h"
#include <dirent.h>
#include <fcntl.h>
#include <sys/attr.h>
#include <sys/vnode.h>
#include <stdatomic.h>
#include <stdio.h>
#include <sys/stat.h>
#include <unistd.h>

/* FSEvents is an invalidation hint, not a complete journal of file changes.
 * Probe directory metadata in bulk, and reconcile the baseline only on a
 * real difference. Notifications shorten a bounded adaptive recovery timer.
 * This also covers the baseline/start boundary without per-entry descriptors. */
typedef struct {
    CFMutableDictionaryRef paths, identities;
} WatchSnapshot;
typedef struct WatchProbe {
    struct WatchProbe *next;
    CFStringRef key;
    CFMutableDataRef previous, current;
    int present;
    char path[];
} WatchProbe;
typedef struct {
    WatchBase base;
    atomic_uint references;
    FSEventStreamRef stream;
    dispatch_queue_t queue;
    dispatch_source_t recovery;
    WatchSnapshot snapshot;
    WatchProbe *probes;
    CFMutableDictionaryRef directories, hints;
    uint64_t next_tick;
    unsigned quiet_ticks;
    int failed, bulk_unavailable, excludes_need_path;

} AppleWatch;
#ifdef HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS
static atomic_uint watch_test_active;
#endif
static void watch_free(AppleWatch *watch);
static void watch_retain(AppleWatch *watch) {
    atomic_fetch_add_explicit(&watch->references, 1, memory_order_relaxed);
}
static void watch_release(AppleWatch *watch) {
    if (atomic_fetch_sub_explicit(&watch->references, 1, memory_order_acq_rel) == 1) watch_free(watch);
}
static const void *watch_context_retain(const void *context) {
    watch_retain((AppleWatch *)context); return context;
}
static void watch_context_release(const void *context) { watch_release((AppleWatch *)context); }
static int watch_stopped(AppleWatch *watch) {
    pthread_mutex_lock(&watch->base.lock);
    int stopped = watch->base.stopped;
    pthread_mutex_unlock(&watch->base.lock);
    return stopped;
}
/* RPC registration can stall for seconds in fseventsd. It must not occupy the
 * producer queue or a caller's start/stop path. A single service queue also
 * avoids a registration storm when many short-lived watches are stopped. */
static dispatch_queue_t watch_service_queue(void) {
    static dispatch_once_t once;
    static dispatch_queue_t queue;
    dispatch_once(&once, ^{ queue = dispatch_queue_create("hmje.ui.watch.service", DISPATCH_QUEUE_SERIAL); });
    return queue;
}
static void watch_snapshot_free(WatchSnapshot *snapshot) {
    if (snapshot->paths) CFRelease(snapshot->paths);
    if (snapshot->identities) CFRelease(snapshot->identities);
}
static CFStringRef watch_identity(const struct stat *info) {
    return CFStringCreateWithFormat(NULL, NULL, CFSTR("%llu:%llu:%lld:%ld"),
        (unsigned long long)info->st_dev, (unsigned long long)info->st_ino,
        (long long)info->st_birthtimespec.tv_sec, info->st_birthtimespec.tv_nsec);
}
/* Close each directory before visiting its children: descriptor use stays
 * constant even for deep trees. lstat avoids following symlink cycles and
 * never opens FIFO/socket entries. */
typedef struct WatchScanPath {
    struct WatchScanPath *next;
    char path[];
} WatchScanPath;
static int watch_snapshot_scan(AppleWatch *watch, WatchSnapshot *snapshot, const char *root) {
    size_t length = strlen(root) + 1;
    WatchScanPath *pending = malloc(sizeof(*pending) + length);
    if (!pending) return ENOMEM;
    pending->next = NULL; memcpy(pending->path, root, length);
    int error = 0;
    while (pending && !error) {
        WatchScanPath *current = pending;
        pending = pending->next;
        const char *path = current->path;
        if (watch_excluded(&watch->base, path)) { free(current); continue; }
        struct stat info = {0};
        if (lstat(path, &info) != 0) {
            error = errno == ENOENT ? 0 : errno;
            free(current); continue;
        }
        CFStringRef key = CFStringCreateWithCString(NULL, path, kCFStringEncodingUTF8);
        CFStringRef identity = watch_identity(&info);
        CFDataRef data = CFDataCreate(NULL, (const UInt8 *)&info, sizeof(info));
        if (!key || !identity || !data) {
            if (key) CFRelease(key); if (identity) CFRelease(identity); if (data) CFRelease(data);
            free(current); error = ENOMEM; break;
        }
        CFDictionarySetValue(snapshot->paths, key, data);
        CFMutableArrayRef aliases = (CFMutableArrayRef)CFDictionaryGetValue(snapshot->identities, identity);
        if (!aliases) {
            aliases = CFArrayCreateMutable(NULL, 0, &kCFTypeArrayCallBacks);
            if (aliases) {
                CFDictionarySetValue(snapshot->identities, identity, aliases);
                CFRelease(aliases);
            }
        }
        if (aliases) CFArrayAppendValue(aliases, key);
        CFRelease(key); CFRelease(identity); CFRelease(data);
        if (!aliases) { free(current); error = ENOMEM; break; }
        if (S_ISDIR(info.st_mode)) {
            DIR *directory = opendir(path);
            if (!directory) { error = errno == ENOENT ? 0 : errno; free(current); continue; }
            for (;;) {
                errno = 0;
                struct dirent *entry = readdir(directory);
                if (!entry) { error = errno; break; }
                if (!strcmp(entry->d_name, ".") || !strcmp(entry->d_name, "..")) continue;
                size_t capacity = strlen(path) + strlen(entry->d_name) + 2;
                WatchScanPath *child = malloc(sizeof(*child) + capacity);
                if (!child) { error = ENOMEM; break; }
                snprintf(child->path, capacity, "%s/%s", path, entry->d_name);
                child->next = pending; pending = child;
            }
            closedir(directory);
        }
        free(current);
    }
    while (pending) { WatchScanPath *next = pending->next; free(pending); pending = next; }
    return error;
}
static int watch_snapshot_create(AppleWatch *watch, WatchSnapshot *snapshot) {
    *snapshot = (WatchSnapshot){0};
    snapshot->paths = CFDictionaryCreateMutable(NULL, 0, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    snapshot->identities = CFDictionaryCreateMutable(NULL, 0, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    if (!snapshot->paths || !snapshot->identities) return ENOMEM;
    return watch_snapshot_scan(watch, snapshot, watch->base.root);
}
static void watch_snapshot_push(AppleWatch *watch, CFStringRef key, uint64_t kind) {
    CFIndex capacity = CFStringGetMaximumSizeForEncoding(CFStringGetLength(key), kCFStringEncodingUTF8) + 1;
    char *path = malloc((size_t)capacity);
    if (!path) { watch_fail(&watch->base, ENOMEM); watch->failed = 1; return; }
    if (CFStringGetCString(key, path, capacity, kCFStringEncodingUTF8)) watch_push(&watch->base, path, kind);
    else { watch_fail(&watch->base, EINVAL); watch->failed = 1; }
    free(path);
}
static int watch_same_vnode(const struct stat *a, const struct stat *b) {
    return a->st_dev == b->st_dev && a->st_ino == b->st_ino &&
        a->st_birthtimespec.tv_sec == b->st_birthtimespec.tv_sec &&
        a->st_birthtimespec.tv_nsec == b->st_birthtimespec.tv_nsec;
}
static int watch_metadata_changed(const struct stat *a, const struct stat *b) {
    return a->st_size != b->st_size || a->st_mode != b->st_mode ||
        a->st_mtimespec.tv_sec != b->st_mtimespec.tv_sec || a->st_mtimespec.tv_nsec != b->st_mtimespec.tv_nsec ||
        a->st_ctimespec.tv_sec != b->st_ctimespec.tv_sec || a->st_ctimespec.tv_nsec != b->st_ctimespec.tv_nsec;
}
/* An inode may have several hard-link paths. A move is an identity appearing
 * at a path that did not refer to that identity in the opposite snapshot. */
static int watch_snapshot_moved(AppleWatch *watch, CFDictionaryRef identities,
                                WatchSnapshot *opposite, const struct stat *info) {
    CFStringRef identity = watch_identity(info);
    if (!identity) { watch_fail(&watch->base, ENOMEM); watch->failed = 1; return 0; }
    CFArrayRef paths = CFDictionaryGetValue(identities, identity);
    int moved = 0;
    for (CFIndex i = 0; paths && i < CFArrayGetCount(paths); ++i) {
        CFDataRef data = CFDictionaryGetValue(opposite->paths, CFArrayGetValueAtIndex(paths, i));
        struct stat other;
        if (data) memcpy(&other, CFDataGetBytePtr(data), sizeof(other));
        if (!data || !watch_same_vnode(info, &other)) { moved = 1; break; }
    }
    CFRelease(identity);
    return moved;
}
typedef struct { AppleWatch *watch; WatchSnapshot *next; } WatchDiff;
static void watch_snapshot_added(const void *key, const void *value, void *context) {
    WatchDiff *diff = context;
    if (diff->watch->failed) return;
    struct stat info, old;
    memcpy(&info, CFDataGetBytePtr(value), sizeof(info));
    CFDataRef prior = CFDictionaryGetValue(diff->watch->snapshot.paths, key);
    uint64_t kind = 0;
    if (prior) {
        memcpy(&old, CFDataGetBytePtr(prior), sizeof(old));
        if (!watch_same_vnode(&info, &old)) kind = 4;
        else if (watch_metadata_changed(&info, &old)) kind = 2;
    } else {
        kind = watch_snapshot_moved(diff->watch, diff->watch->snapshot.identities, diff->next, &info) ? 4 : 1;
    }
    if (kind) watch_snapshot_push(diff->watch, key, kind);
}
static void watch_snapshot_removed(const void *key, const void *value, void *context) {
    WatchDiff *diff = context;
    if (diff->watch->failed) return;
    if (CFDictionaryContainsKey(diff->next->paths, key)) return;
    struct stat info; memcpy(&info, CFDataGetBytePtr(value), sizeof(info));
    uint64_t kind = watch_snapshot_moved(diff->watch, diff->next->identities, &diff->watch->snapshot, &info) ? 4 : 3;
    watch_snapshot_push(diff->watch, key, kind);
}
/* getattrlistbulk obtains the same no-follow metadata in directory-sized
 * batches. Keep packed directory records so idle ticks need neither a stat per
 * file nor a new CF path/identity/stat graph. An unchanged directory does not
 * enter the expensive semantic diff. Unsupported volumes retain lstat recovery.
 * The packed records contain no access time, so probing is not a change. */
static void watch_probe_free(WatchProbe *probe) {
    CFRelease(probe->key); CFRelease(probe->previous); CFRelease(probe->current); free(probe);
}
static void watch_probe_directory(const void *key, const void *value, void *context) {
    AppleWatch *watch = context;
    struct stat info; memcpy(&info, CFDataGetBytePtr(value), sizeof(info));
    if (!S_ISDIR(info.st_mode) || watch->failed) return;
    WatchProbe *probe = (WatchProbe *)CFDictionaryGetValue(watch->directories, key);
    if (!probe) {
        CFIndex capacity = CFStringGetMaximumSizeForEncoding(CFStringGetLength(key), kCFStringEncodingUTF8) + 1;
        probe = calloc(1, sizeof(*probe) + (size_t)capacity);
        if (probe) {
            probe->key = CFRetain(key);
            probe->previous = CFDataCreateMutable(NULL, 0); probe->current = CFDataCreateMutable(NULL, 0);
            if (!probe->previous || !probe->current || !CFStringGetCString(key, probe->path, capacity, kCFStringEncodingUTF8)) {
                if (probe->previous) CFRelease(probe->previous);
                if (probe->current) CFRelease(probe->current);
                CFRelease(probe->key); free(probe); probe = NULL;
            }
        }
        if (!probe) { watch_fail(&watch->base, ENOMEM); watch->failed = 1; return; }
        probe->next = watch->probes; watch->probes = probe;
        CFDictionarySetValue(watch->directories, key, probe);
    }
    probe->present = 1;
}
static void watch_probes_refresh(AppleWatch *watch) {
    for (WatchProbe *p = watch->probes; p; p = p->next) p->present = 0;
    CFDictionaryApplyFunction(watch->snapshot.paths, watch_probe_directory, watch);
    WatchProbe **cursor = &watch->probes;
    while (*cursor) {
        WatchProbe *probe = *cursor;
        if (probe->present) { cursor = &probe->next; continue; }
        *cursor = probe->next;
        CFDictionaryRemoveValue(watch->directories, probe->key); watch_probe_free(probe);
    }
}
/* Returned attributes and ERROR precede NAME regardless of bitmap order.
 * FSOPT_PACK_INVAL_ATTRS fixes their layout; validate NAME and relevant metadata
 * before trusting the record, and fall back on filesystems missing attributes. */
static int watch_probe_read(AppleWatch *watch, WatchProbe *probe, int *changed) {
    struct attrlist attrs = {.bitmapcount = ATTR_BIT_MAP_COUNT,
        .commonattr = ATTR_CMN_RETURNED_ATTRS | ATTR_CMN_ERROR | ATTR_CMN_NAME |
            ATTR_CMN_DEVID | ATTR_CMN_OBJTYPE | ATTR_CMN_CRTIME | ATTR_CMN_MODTIME |
            ATTR_CMN_CHGTIME | ATTR_CMN_ACCESSMASK | ATTR_CMN_FILEID,
        .fileattr = ATTR_FILE_DATALENGTH};
    int fd = open(probe->path, O_RDONLY | O_DIRECTORY | O_CLOEXEC | O_NOFOLLOW);
    if (fd < 0) {
        if (errno == ENOENT || errno == ENOTDIR || errno == ELOOP) { *changed = 1; return 0; }
        return errno;
    }
    struct stat directory_info, prior;
    CFDataRef old = CFDictionaryGetValue(watch->snapshot.paths, probe->key);
    if (old) memcpy(&prior, CFDataGetBytePtr(old), sizeof(prior));
    if (fstat(fd, &directory_info)) { int error = errno; close(fd); return error; }
    if (!old || !watch_same_vnode(&prior, &directory_info) || watch_metadata_changed(&prior, &directory_info)) *changed = 1;
    CFDataSetLength(probe->current, 0);
    int error = 0;
    unsigned char buffer[65536];
    for (;;) {
        memset(buffer, 0, sizeof(buffer));
        int count = getattrlistbulk(fd, &attrs, buffer, sizeof(buffer), FSOPT_PACK_INVAL_ATTRS);
        if (count < 0) { error = errno; break; }
        if (!count) break;
        size_t offset = 0;
        for (int i = 0; i < count; ++i) {
            uint32_t length, entry_error;
            attribute_set_t returned;
            attrreference_t name;
            const size_t name_offset = sizeof(length) + sizeof(returned) + sizeof(entry_error);
            if (offset + name_offset + sizeof(name) > sizeof(buffer)) { error = EIO; break; }
            unsigned char *record = buffer + offset;
            memcpy(&length, record, sizeof(length));
            memcpy(&returned, record + sizeof(length), sizeof(returned));
            memcpy(&entry_error, record + sizeof(length) + sizeof(returned), sizeof(entry_error));
            memcpy(&name, record + name_offset, sizeof(name));
            if (length < name_offset + sizeof(name) + sizeof(dev_t) + sizeof(fsobj_type_t) || length > sizeof(buffer) - offset) { error = EIO; break; }
            offset += length;
            if (entry_error == ENOENT) { *changed = 1; continue; }
            if (entry_error) { error = (int)entry_error; break; }
            uint32_t required = attrs.commonattr & ~ATTR_CMN_ERROR;
            if ((returned.commonattr & required) != required) { error = ENOTSUP; break; }
            fsobj_type_t type;
            memcpy(&type, record + name_offset + sizeof(name) + sizeof(dev_t), sizeof(type));
            if (type == VREG && !(returned.fileattr & ATTR_FILE_DATALENGTH)) { error = ENOTSUP; break; }
            int64_t start = (int64_t)name_offset + name.attr_dataoffset;
            if (start < (int64_t)(name_offset + sizeof(name)) || !name.attr_length ||
                start + name.attr_length > length || record[start + name.attr_length - 1]) { error = EIO; break; }
            const char *text = (const char *)record + start;
            if (!strcmp(text, ".") || !strcmp(text, "..")) continue;
            if (watch->base.excludes) {
                /* This parent already passed excludes. Literal component
                 * patterns need only the child's name, not every ancestor. */
                const char *candidate = text;
                char path[PATH_MAX];
                if (watch->excludes_need_path) {
                    int n = snprintf(path, sizeof(path), "%s/%s", probe->path, text);
                    if (n < 0 || n >= (int)sizeof(path)) { error = ENAMETOOLONG; break; }
                    candidate = path;
                }
                if (watch_excluded(&watch->base, candidate)) continue;
            }
            CFDataAppendBytes(probe->current, record, length);
        }
        if (error) break;
    }
    close(fd);
    if (!error) {
        if (!CFEqual(probe->current, probe->previous)) *changed = 1;
        CFMutableDataRef previous = probe->previous;
        probe->previous = probe->current; probe->current = previous;
    }
    return error;
}
static int watch_probe_changed(AppleWatch *watch, int *changed) {
    if (watch->bulk_unavailable) { *changed = 1; return 0; }
    struct stat info;
    if (lstat(watch->base.root, &info)) return errno;
    CFStringRef key = CFStringCreateWithCString(NULL, watch->base.root, kCFStringEncodingUTF8);
    if (!key) return ENOMEM;
    CFDataRef old = CFDictionaryGetValue(watch->snapshot.paths, key);
    struct stat prior;
    if (old) memcpy(&prior, CFDataGetBytePtr(old), sizeof(prior));
    if (!old || !watch_same_vnode(&prior, &info) || watch_metadata_changed(&prior, &info)) *changed = 1;
    CFRelease(key);
    for (WatchProbe *probe = watch->probes; probe; probe = probe->next) {
        int error = watch_probe_read(watch, probe, changed);
        if (error == ENOTSUP || error == EINVAL || error == ENOSYS) {
            watch->bulk_unavailable = 1; *changed = 1; return 0;
        }
        if (error) return error;
    }
    return 0;
}
static void watch_reconcile(AppleWatch *watch) {
    if (watch->failed || watch_stopped(watch)) return;
    @autoreleasepool {
        int changed = 0;
        int error = watch_probe_changed(watch, &changed);
        if (error) { watch_fail(&watch->base, error); watch->failed = 1; return; }
        if (!changed) { ++watch->quiet_ticks; return; }
        watch->quiet_ticks = 0;
        WatchSnapshot next;
        error = watch_snapshot_create(watch, &next);
        if (error) {
            watch_snapshot_free(&next); watch_fail(&watch->base, error); watch->failed = 1; return;
        }
        WatchDiff diff = {watch, &next};
        CFDictionaryApplyFunction(next.paths, watch_snapshot_added, &diff);
        CFDictionaryApplyFunction(watch->snapshot.paths, watch_snapshot_removed, &diff);
        watch_snapshot_free(&watch->snapshot);
        watch->snapshot = next;
        watch_probes_refresh(watch);
    }
}
static void watch_schedule(AppleWatch *watch, uint64_t milliseconds) {
    watch->next_tick = watch_now_ms() + milliseconds;
    dispatch_source_set_timer(watch->recovery, dispatch_time(DISPATCH_TIME_NOW, milliseconds * NSEC_PER_MSEC),
        DISPATCH_TIME_FOREVER, 20 * NSEC_PER_MSEC);
}
static void watch_tick(AppleWatch *watch) {
    if (watch->failed || watch_stopped(watch)) return;
    CFDictionaryRef previous = CFRetain(watch->snapshot.paths);
    watch_reconcile(watch);
    if (!watch->failed) {
        CFIndex count = CFDictionaryGetCount(watch->hints);
        if (count) {
            const void *keys[4096], *values[4096];
            CFDictionaryGetKeysAndValues(watch->hints, keys, values);
            for (CFIndex i = 0; i < count; ++i) {
                CFDataRef old_data = CFDictionaryGetValue(previous, keys[i]);
                CFDataRef new_data = CFDictionaryGetValue(watch->snapshot.paths, keys[i]);
                if (old_data && new_data) {
                    struct stat old, info;
                    memcpy(&old, CFDataGetBytePtr(old_data), sizeof(old));
                    memcpy(&info, CFDataGetBytePtr(new_data), sizeof(info));
                    if (watch_same_vnode(&old, &info) && !watch_metadata_changed(&old, &info))
                        watch_snapshot_push(watch, keys[i], 2);
                } else if (!old_data && !new_data) {
                    int64_t flags; CFNumberGetValue(values[i], kCFNumberSInt64Type, &flags);
                    watch_snapshot_push(watch, keys[i], (flags & kFSEventStreamEventFlagItemRenamed) ? 4 : 3);
                }
            }
            watch->quiet_ticks = 0;
        }
    }
    CFDictionaryRemoveAllValues(watch->hints);
    CFRelease(previous);
    /* A missing FSEvents hint must still recover a persistent idle-time edit
     * inside the original 3s contract. Back off only as far as 2s, not 10s. */
    watch_schedule(watch, watch->quiet_ticks > 1 ? 2000 : watch->quiet_ticks ? 1000 : 500);
}
static void watch_callback(ConstFSEventStreamRef stream, void *context, size_t count,
                           void *paths, const FSEventStreamEventFlags flags[], const FSEventStreamEventId ids[]) {
    (void)stream; (void)ids;
    AppleWatch *watch = context;
    watch_retain(watch);
    if (watch->failed || watch_stopped(watch)) { watch_release(watch); return; }
    char **names = paths;
    size_t root_length = strlen(watch->base.root);
    const FSEventStreamEventFlags item_flags = kFSEventStreamEventFlagItemCreated |
        kFSEventStreamEventFlagItemRemoved | kFSEventStreamEventFlagItemRenamed |
        kFSEventStreamEventFlagItemModified | kFSEventStreamEventFlagItemInodeMetaMod |
        kFSEventStreamEventFlagItemFinderInfoMod | kFSEventStreamEventFlagItemChangeOwner |
        kFSEventStreamEventFlagItemXattrMod;
    for (size_t i = 0; i < count; ++i) {
        const char *path = names[i];
        if (!(flags[i] & item_flags) || strncmp(path, watch->base.root, root_length) ||
            (root_length != 1 && path[root_length] && path[root_length] != '/') ||
            watch_excluded(&watch->base, path)) continue;
        CFStringRef key = CFStringCreateWithCString(NULL, path, kCFStringEncodingUTF8);
        if (!key) { watch_fail(&watch->base, ENOMEM); watch->failed = 1; break; }
        int64_t combined = flags[i];
        CFNumberRef prior = CFDictionaryGetValue(watch->hints, key);
        if (prior) { int64_t old; CFNumberGetValue(prior, kCFNumberSInt64Type, &old); combined |= old; }
        if (prior || CFDictionaryGetCount(watch->hints) < 4096) {
            CFNumberRef value = CFNumberCreate(NULL, kCFNumberSInt64Type, &combined);
            if (value) { CFDictionarySetValue(watch->hints, key, value); CFRelease(value); }
            else { watch_fail(&watch->base, ENOMEM); watch->failed = 1; }
        }
        CFRelease(key);
    }
    /* Batch callbacks with recovery; a build storm cannot trigger a full
     * reconciliation per FSEvents callback. Never defer an earlier tick. */
    uint64_t now = watch_now_ms();
    if (watch->next_tick > now + 500) watch_schedule(watch, 500);
    watch_release(watch);
}
static void watch_free(AppleWatch *watch) {
    watch_snapshot_free(&watch->snapshot);
    while (watch->probes) { WatchProbe *next = watch->probes->next; watch_probe_free(watch->probes); watch->probes = next; }
    if (watch->directories) CFRelease(watch->directories);
    if (watch->hints) CFRelease(watch->hints);
    watch_base_destroy(&watch->base);
    watch->recovery = nil; watch->queue = nil;
#ifdef HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS
    atomic_fetch_sub_explicit(&watch_test_active, 1, memory_order_relaxed);
#endif
    free(watch);
}
static void watch_service_start(AppleWatch *watch) {
    if (watch_stopped(watch)) return;
    @autoreleasepool {
        NSString *path = [NSString stringWithUTF8String:watch->base.root];
        CFArrayRef paths = (__bridge CFArrayRef)@[path];
        FSEventStreamContext context = {0, watch, watch_context_retain, watch_context_release, NULL};
        watch->stream = FSEventStreamCreate(NULL, watch_callback, &context, paths,
            kFSEventStreamEventIdSinceNow, 0.05, kFSEventStreamCreateFlagFileEvents | kFSEventStreamCreateFlagNoDefer);
        if (!watch->stream) return; /* The local recovery producer remains active. */
        FSEventStreamSetDispatchQueue(watch->stream, watch->queue);
#ifdef HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS
        struct timespec delay = {HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS / 1000,
            (HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS % 1000) * 1000000};
        while (nanosleep(&delay, &delay) < 0 && errno == EINTR) {}
        if (watch_stopped(watch)) {
            FSEventStreamInvalidate(watch->stream); FSEventStreamRelease(watch->stream);
            watch->stream = NULL; return;
        }
#endif
        if (!FSEventStreamStart(watch->stream)) {
            FSEventStreamInvalidate(watch->stream); FSEventStreamRelease(watch->stream);
            watch->stream = NULL;
        }
    }
}
static void watch_service_stop(AppleWatch *watch) {
    if (!watch->stream) return;
    FSEventStreamRef stream = watch->stream;
    watch->stream = NULL;
    FSEventStreamStop(stream); FSEventStreamInvalidate(stream); FSEventStreamRelease(stream);
}
#ifdef HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS
void hmje_ui_watch_test_service_drain(void) { dispatch_sync(watch_service_queue(), ^{}); }
uint64_t hmje_ui_watch_test_active(void) { return atomic_load_explicit(&watch_test_active, memory_order_relaxed); }
#endif
static void watch_shutdown(AppleWatch *watch);
int64_t hmje_ui_watch_start(const uint8_t *root, uint64_t root_length,
                           const uint8_t *excludes, uint64_t exclude_length, uint64_t delay_ms) {
    if (!root || !root_length || root[0] != '/' || (exclude_length && !excludes) || delay_ms > 60000) return -EINVAL;
    char *text = watch_span(root, root_length);
    char *excluded = exclude_length ? watch_span(excludes, exclude_length) : NULL;
    if (!text || (exclude_length && !excluded)) { free(text); free(excluded); return -EINVAL; }
    char *canonical = realpath(text, NULL);
    struct stat info;
    if (!canonical || stat(canonical, &info) != 0 || !S_ISDIR(info.st_mode)) {
        free(text); free(canonical); free(excluded); return -ENOENT;
    }
    AppleWatch *watch = calloc(1, sizeof(*watch));
    if (!watch) { free(text); free(canonical); free(excluded); return -ENOMEM; }
    watch_base_init(&watch->base, canonical, excluded, delay_ms);
    /* Compare snapshots and FSEvents in canonical space, but return paths in
     * the caller's namespace (/tmp, /var, project symlinks). Trimming trailing
     * separators leaves exactly one separator before each relative suffix. */
    size_t text_length = strlen(text);
    while (text_length > 1 && text[text_length - 1] == '/') text[--text_length] = 0;
    if (strcmp(text, canonical)) watch->base.event_root = text;
    else free(text);
    watch->excludes_need_path = excluded && strpbrk(excluded, "/*?[\\");
    atomic_init(&watch->references, 1); /* The returned handle owns this reference. */
#ifdef HMJE_UI_WATCH_TEST_SERVICE_DELAY_MS
    atomic_fetch_add_explicit(&watch_test_active, 1, memory_order_relaxed);
#endif
    int error = watch_snapshot_create(watch, &watch->snapshot);
    if (error) { watch_release(watch); return -error; }
    watch->directories = CFDictionaryCreateMutable(NULL, 0, &kCFTypeDictionaryKeyCallBacks, NULL);
    watch->hints = CFDictionaryCreateMutable(NULL, 0, &kCFTypeDictionaryKeyCallBacks, &kCFTypeDictionaryValueCallBacks);
    if (!watch->directories || !watch->hints) { watch_release(watch); return -ENOMEM; }
    watch_probes_refresh(watch);
    if (watch->failed) { watch_release(watch); return -ENOMEM; }
    watch->queue = dispatch_queue_create("hmje.ui.watch", DISPATCH_QUEUE_SERIAL);
    if (!watch->queue || !watch_service_queue()) { watch_release(watch); return -ENOMEM; }
    watch->recovery = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0, watch->queue);
    if (!watch->recovery) { watch_release(watch); return -ENOMEM; }
    /* A canceled source can still finish an in-flight handler. Its cancellation
     * reference, and the FSEvents context reference, outlive the public handle. */
    watch_retain(watch);
    dispatch_source_set_cancel_handler(watch->recovery, ^{ watch_release(watch); });
    watch_schedule(watch, 500);
    dispatch_source_set_event_handler(watch->recovery, ^{ watch_tick(watch); });
    dispatch_resume(watch->recovery);
    watch_retain(watch);
    dispatch_async(watch_service_queue(), ^{ watch_service_start(watch); watch_release(watch); });
    int64_t handle = watch_publish(watch);
    if (handle < 0) { watch_shutdown(watch); return handle; }
    return handle;
}
/* The handle is already unlinked, so nothing can reach the watch but internal
 * callbacks, which hold their own references. */
static void watch_shutdown(AppleWatch *watch) {
    pthread_mutex_lock(&watch->base.lock);
    watch->base.stopped = 1;
    pthread_cond_broadcast(&watch->base.changed);
    while (watch->base.waiter_count) pthread_cond_wait(&watch->base.changed, &watch->base.lock);
    pthread_mutex_unlock(&watch->base.lock);
    dispatch_source_cancel(watch->recovery);
    dispatch_sync(watch->queue, ^{});
    watch_retain(watch);
    dispatch_async(watch_service_queue(), ^{ watch_service_stop(watch); watch_release(watch); });
    watch_release(watch); /* No more events or pending awaits; RPC cleanup is independent. */
}
int64_t hmje_ui_watch_stop(int64_t handle) {
    int error;
    AppleWatch *watch = watch_retire(handle, &error);
    if (!watch) return -error;
    watch_shutdown(watch);
    return 0;
}
int64_t hmje_ui_watch_next(int64_t handle, uint8_t *output, uint64_t capacity, uint64_t *written) {
    return watch_handle_next(handle, output, capacity, written);
}
void hmje_ui_watch_wait_async(int64_t handle, uint64_t token) {
    watch_handle_wait_async(handle, token);
}
