#define _GNU_SOURCE
#include "watch_common.h"
#include <dirent.h>
#include <fcntl.h>
#include <limits.h>
#include <poll.h>
#include <stdio.h>
#include <sys/inotify.h>
#include <sys/stat.h>
#include <unistd.h>

typedef struct { int wd; char *path; } WatchDirectory;
typedef struct {
    WatchBase base;
    int fd, wake[2];
    pthread_t thread;
    WatchDirectory directories[8192];
    size_t directory_count;
} LinuxWatch;

static const char *watch_directory_path(LinuxWatch *watch, int wd) {
    for (size_t i = 0; i < watch->directory_count; ++i)
        if (watch->directories[i].wd == wd) return watch->directories[i].path;
    return NULL;
}
/* Allocate the exact joined size; never truncate a watched path. */
static char *watch_child(const char *parent, const char *name) {
    size_t p = strlen(parent), n = strlen(name);
    size_t slash = p && parent[p - 1] != '/';
    if (p > SIZE_MAX - n - slash - 1) { errno = EOVERFLOW; return NULL; }
    char *path = malloc(p + slash + n + 1);
    if (!path) return NULL;
    memcpy(path, parent, p);
    if (slash) path[p++] = '/';
    memcpy(path + p, name, n + 1);
    return path;
}
/* Queue exhaustion must be visible just like IN_Q_OVERFLOW. Only this
 * backend's producer appends, while consumers can only reduce the count. */
static int watch_linux_push(LinuxWatch *watch, const char *path, uint64_t kind) {
    if (watch_excluded(&watch->base, path)) return 0;
    pthread_mutex_lock(&watch->base.lock);
    int full = watch->base.count >= 4096;
    pthread_mutex_unlock(&watch->base.lock);
    if (full) return ENOSPC;
    watch_push(&watch->base, path, kind);
    return 0;
}
static int watch_add_tree(LinuxWatch *watch, const char *path, int announce) {
    if (watch_excluded(&watch->base, path)) return 0;
    struct stat info;
    if (lstat(path, &info) != 0) return errno == ENOENT ? 0 : errno;
    if (!S_ISDIR(info.st_mode)) return 0; /* Never follow inner symlinks or open IPC. */
    if (watch->directory_count >= 8192) return ENOSPC;
    int wd = inotify_add_watch(watch->fd, path, IN_CREATE | IN_MODIFY | IN_DELETE |
        IN_MOVED_FROM | IN_MOVED_TO | IN_ATTRIB | IN_CLOSE_WRITE | IN_DELETE_SELF | IN_MOVE_SELF | IN_ONLYDIR | IN_DONT_FOLLOW);
    if (wd < 0) return errno == ENOENT ? 0 : errno;
    if (watch_directory_path(watch, wd)) return 0;
    char *copy = strdup(path);
    if (!copy) { inotify_rm_watch(watch->fd, wd); return ENOMEM; }
    watch->directories[watch->directory_count++] = (WatchDirectory){wd, copy};
    DIR *directory = opendir(path);
    if (!directory) return errno == ENOENT ? 0 : errno;
    int error = 0;
    struct dirent *entry;
    while (1) {
        errno = 0;
        entry = readdir(directory);
        if (!entry) { error = errno; break; }
        if (!strcmp(entry->d_name, ".") || !strcmp(entry->d_name, "..")) continue;
        char *child = watch_child(path, entry->d_name);
        if (!child) { error = errno; break; }
        /* A child can predate registration of its newly created parent. */
        if (announce) error = watch_linux_push(watch, child, 1);
        if (!error) error = watch_add_tree(watch, child, announce);
        free(child);
        if (error) break;
    }
    closedir(directory);
    return error;
}
static int watch_linux_events(LinuxWatch *watch, const char *buffer, size_t size) {
    size_t offset = 0;
    while (offset < size) {
        /* Copy the header: neither the input nor a malformed record must be aligned. */
        struct inotify_event event;
        if (size - offset < sizeof(event)) return EIO;
        memcpy(&event, buffer + offset, sizeof(event));
        offset += sizeof(event);
        if (event.len > size - offset) return EIO;
        const char *name = buffer + offset;
        if (event.len && !memchr(name, 0, event.len)) return EIO;
        offset += event.len;
        if (event.mask & IN_Q_OVERFLOW) return ENOSPC;
        if (event.mask & IN_IGNORED) {
            for (size_t i = 0; i < watch->directory_count; ++i) {
                if (watch->directories[i].wd != event.wd) continue;
                free(watch->directories[i].path);
                watch->directories[i] = watch->directories[--watch->directory_count];
                break;
            }
            continue;
        }
        const char *parent = watch_directory_path(watch, event.wd);
        if (!parent) continue;
        /* A moved directory's cached descendants no longer have reliable paths. */
        if (event.mask & (IN_MOVE_SELF | IN_UNMOUNT)) return ESTALE;
        char *path = event.len ? watch_child(parent, name) : strdup(parent);
        if (!path) return ENOMEM;
        uint64_t kind = (event.mask & (IN_MOVED_FROM | IN_MOVED_TO)) ? 4 :
            (event.mask & (IN_DELETE | IN_DELETE_SELF)) ? 3 :
            (event.mask & IN_CREATE) ? 1 : 2;
        int error = watch_linux_push(watch, path, kind);
        if (!error && (event.mask & IN_ISDIR) && (event.mask & (IN_CREATE | IN_MOVED_TO)))
            error = watch_add_tree(watch, path, 1);
        free(path);
        if (error) return error;
    }
    return 0;
}
static void *watch_linux_worker(void *pointer) {
    LinuxWatch *watch = pointer;
    char buffer[65536];
    struct pollfd watched[2] = {{watch->fd, POLLIN, 0}, {watch->wake[0], POLLIN, 0}};
    for (;;) {
        int ready = poll(watched, 2, -1);
        if (ready < 0) {
            if (errno == EINTR) continue;
            watch_fail(&watch->base, errno); break;
        }
        if (watched[1].revents) break;
        if (watched[0].revents & (POLLERR | POLLHUP | POLLNVAL)) {
            watch_fail(&watch->base, EIO); break;
        }
        if (!(watched[0].revents & POLLIN)) continue;
        for (;;) {
            ssize_t size = read(watch->fd, buffer, sizeof(buffer));
            if (size < 0 && errno == EINTR) continue;
            if (size < 0 && errno == EAGAIN) break;
            int error = size > 0 ? watch_linux_events(watch, buffer, (size_t)size) :
                size < 0 ? errno : EIO;
            if (error) { watch_fail(&watch->base, error); return NULL; }
            /* Keep stop responsive even during a continuous event flood. */
            struct pollfd wake = {watch->wake[0], POLLIN, 0};
            if (poll(&wake, 1, 0) > 0) return NULL;
        }
    }
    return NULL;
}
static void watch_shutdown(LinuxWatch *watch);
int64_t hmje_ui_watch_start(const uint8_t *root, uint64_t root_length,
                             const uint8_t *excludes, uint64_t exclude_length,
                             uint64_t delay_ms) {
    if (!root || !root_length || root[0] != '/' ||
        (exclude_length && !excludes) || delay_ms > 60000) return -EINVAL;
    char *root_text = watch_span(root, root_length);
    char *exclude_text = exclude_length ? watch_span(excludes, exclude_length) : NULL;
    if (!root_text || (exclude_length && !exclude_text)) {
        free(root_text); free(exclude_text); return -EINVAL;
    }
    size_t length = strlen(root_text);
    while (length > 1 && root_text[length - 1] == '/') root_text[--length] = 0;
    char *canonical = realpath(root_text, NULL);
    struct stat info;
    int error = canonical ? 0 : errno;
    if (!error && stat(canonical, &info) != 0) error = errno;
    if (!error && !S_ISDIR(info.st_mode)) error = ENOTDIR;
    if (error) { free(canonical); free(root_text); free(exclude_text); return -error; }
    LinuxWatch *watch = calloc(1, sizeof(*watch));
    if (!watch) { free(canonical); free(root_text); free(exclude_text); return -ENOMEM; }
    watch_base_init(&watch->base, canonical, exclude_text, delay_ms);
    if (strcmp(root_text, canonical)) watch->base.event_root = root_text;
    else free(root_text);
    watch->fd = inotify_init1(IN_NONBLOCK | IN_CLOEXEC);
    watch->wake[0] = watch->wake[1] = -1;
    if (watch->fd < 0 || pipe2(watch->wake, O_CLOEXEC) != 0) error = errno;
    if (!error) error = watch_add_tree(watch, canonical, 0);
    if (!error && !watch->directory_count) error = ENOENT;
    if (!error) error = pthread_create(&watch->thread, NULL, watch_linux_worker, watch);
    if (error) {
        for (size_t i = 0; i < watch->directory_count; ++i) free(watch->directories[i].path);
        if (watch->fd >= 0) close(watch->fd);
        if (watch->wake[0] >= 0) close(watch->wake[0]);
        if (watch->wake[1] >= 0) close(watch->wake[1]);
        watch_base_destroy(&watch->base); free(watch); return -error;
    }
    int64_t handle = watch_publish(watch);
    if (handle < 0) { watch_shutdown(watch); return handle; }
    return handle;
}
/* The handle is already unlinked: no caller can reach the watch any more. */
static void watch_shutdown(LinuxWatch *watch) {
    ssize_t sent;
    do { sent = write(watch->wake[1], "x", 1); } while (sent < 0 && errno == EINTR);
    pthread_join(watch->thread, NULL);
    close(watch->fd); close(watch->wake[0]); close(watch->wake[1]);
    for (size_t i = 0; i < watch->directory_count; ++i) free(watch->directories[i].path);
    watch_base_destroy(&watch->base); free(watch);
}
int64_t hmje_ui_watch_stop(int64_t handle) {
    int error;
    LinuxWatch *watch = watch_retire(handle, &error);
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
