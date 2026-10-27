#define _GNU_SOURCE
#define _DARWIN_C_SOURCE
#define _POSIX_C_SOURCE 200809L
#include "cache-policy-symbols.h"
#include <dirent.h>
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <signal.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/stat.h>
#include <sys/statvfs.h>
#include <sys/types.h>
#include <time.h>
#include <unistd.h>

/* OS boundary of hmjec-cache. The traversal, accounting, ordering and race
 * checks live in tools/cache-policy.hmje; this file only wraps the calls whose
 * ABI is platform specific (stat layout, dirent, fcntl locks, statvfs, time) in
 * a scalar interface. Failures are small negative codes, never errno values,
 * because errno numbers differ between Darwin and Linux.
 *
 * Cache entries are immutable and every reader treats a missing entry as a miss.
 * Never follow links: each directory is opened O_NOFOLLOW relative to a pinned
 * parent descriptor. */

int64_t hmje_cache_os_time(void) {
    return (int64_t)time(NULL);
}

int64_t hmje_cache_os_open_root(const char *path) {
    int root = open(path, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
    return root < 0 ? -1 : root;
}

/* openat of a directory without following a link. -1 missing, -2 link, -3 other. */
int64_t hmje_cache_os_open_dir(int64_t dir_fd, const char *name) {
    int fd = openat((int)dir_fd, name, O_RDONLY | O_DIRECTORY | O_NOFOLLOW);
    if (fd >= 0) return fd;
    if (errno == ENOENT) return -1;
    if (errno == ELOOP) return -2;
    return -3;
}

int64_t hmje_cache_os_dup(int64_t fd) {
    int copy = dup((int)fd);
    return copy < 0 ? -1 : copy;
}

void hmje_cache_os_close(int64_t fd) {
    close((int)fd);
}

/* fstatat without following a link (name NULL: fstat of the descriptor). Fixed-width
 * slots keep the native struct layout out of HMJE: 0 device, 1 inode, 2 kind
 * (1 regular file, 2 directory, 0 other), 3 size, 4 blocks, 5 atime, 6 mtime, 7 ctime.
 * 0 on success, -1 missing, -2 other failure. */
int64_t hmje_cache_os_stat(int64_t dir_fd, const char *name, uint64_t *out) {
    struct stat st;
    int result = name ? fstatat((int)dir_fd, name, &st, AT_SYMLINK_NOFOLLOW) : fstat((int)dir_fd, &st);
    if (result) return errno == ENOENT ? -1 : -2;
    out[0] = (uint64_t)st.st_dev;
    out[1] = (uint64_t)st.st_ino;
    out[2] = S_ISDIR(st.st_mode) ? 2 : S_ISREG(st.st_mode) ? 1 : 0;
    out[3] = (uint64_t)st.st_size;
    out[4] = (uint64_t)st.st_blocks;
    out[5] = (uint64_t)st.st_atime;
    out[6] = (uint64_t)st.st_mtime;
    out[7] = (uint64_t)st.st_ctime;
    return 0;
}

/* Directory stream over a descriptor the caller keeps owning on failure. */
static int dir_stream_failed;
uint64_t hmje_cache_os_dir_stream(int64_t fd) {
    return (uintptr_t)fdopendir((int)fd);
}
uint64_t hmje_cache_os_dir_next(DIR *stream) {
    errno = 0;
    struct dirent *item = readdir(stream);
    dir_stream_failed = !item && errno && errno != ENOENT;
    return item ? (uintptr_t)item->d_name : 0;
}
/* Whether the last NULL from dir_next was a read error rather than the end. */
int64_t hmje_cache_os_dir_failed(void) {
    return dir_stream_failed;
}
int64_t hmje_cache_os_dir_end(DIR *stream) {
    return closedir(stream) != 0;
}

/* unlinkat. 0 removed, -1 already gone, -2 other failure. */
int64_t hmje_cache_os_unlink(int64_t dir_fd, const char *name, uint64_t directory) {
    if (!unlinkat((int)dir_fd, name, directory ? AT_REMOVEDIR : 0)) return 0;
    return errno == ENOENT ? -1 : -2;
}

/* Serialize pruners with an advisory lock on root/.gc-lock. The descriptor, or
 * -1 when the lock file cannot be opened, or -3 when another pruner holds it. */
int64_t hmje_cache_os_lock(int64_t root_fd) {
    int lock_fd = openat((int)root_fd, ".gc-lock", O_CREAT | O_RDWR | O_NOFOLLOW, 0600);
    if (lock_fd < 0) return -1;
    struct flock guard = {.l_type = F_WRLCK, .l_whence = SEEK_SET};
    if (fcntl(lock_fd, F_SETLK, &guard)) {
        int busy = errno == EACCES || errno == EAGAIN;
        close(lock_fd);
        return busy ? -3 : -1;
    }
    return lock_fd;
}

/* Free space and size of the cache volume in bytes, saturating on overflow. */
int64_t hmje_cache_os_volume(int64_t root_fd, uint64_t *out) {
    struct statvfs vfs;
    if (fstatvfs((int)root_fd, &vfs)) return -1;
    uint64_t unit = vfs.f_frsize ? (uint64_t)vfs.f_frsize : (uint64_t)vfs.f_bsize;
    uint64_t avail = (uint64_t)vfs.f_bavail, blocks = (uint64_t)vfs.f_blocks;
    out[0] = unit && avail > UINT64_MAX / unit ? UINT64_MAX : avail * unit;
    out[1] = unit && blocks > UINT64_MAX / unit ? UINT64_MAX : blocks * unit;
    return 0;
}

/* Atomic publication of HMJE's marker bytes. Never truncate a hardlink. */
void hmje_cache_os_stamp(int64_t root, const char *bytes, uint64_t length, int64_t now) {
    int root_fd = (int)root;
    char partial[80];
    snprintf(partial, sizeof(partial), ".gc-last.tmp.%jd", (intmax_t)getpid());
    int fd = openat(root_fd, partial, O_CREAT | O_EXCL | O_WRONLY | O_NOFOLLOW, 0600);
    if (fd >= 0) {
        int written = dprintf(fd, "%.*s", (int)length, bytes);
        struct timespec times[2] = {{now, 0}, {now, 0}};
        int valid = written > 0 && !futimens(fd, times);
        if (close(fd)) valid = 0;
        if (valid) renameat(root_fd, partial, root_fd, ".gc-last");
        unlinkat(root_fd, partial, 0);
    }
}

/* OS liveness proof; name parsing belongs to the HMJE policy. */
int64_t hmje_cache_dead_pid(uint64_t owner) {
    if (kill((pid_t)owner, 0) == 0 || errno == EPERM) return 0;
    return errno == ESRCH;
}

/* Numeric parsing preserves strtoull's accepted spelling and overflow rules. */
int64_t hmje_cache_uint(const char *value, uint64_t *out) {
    if (!*value || *value == '-') return -1;
    char *end;
    errno = 0;
    unsigned long long parsed = strtoull(value, &end, 10);
    if (errno || *end) return -1;
    *out = (uint64_t)parsed;
    return 0;
}

void hmje_cache_print(const char *bytes, uint64_t length) { fwrite(bytes, 1, length, stdout); }

/* Standard runtime primitives reachable from string cleanup/diagnostics. */
int64_t hmje_arch_syscall0(uint64_t number) {
    return number == 15 ? sched_yield() : -ENOSYS;
}
int64_t hmje_arch_syscall1(uint64_t number, uint64_t value) {
    if (number == 0) exit((int)value);
    if (number == 4) return (uintptr_t)malloc((size_t)value);
    if (number == 6) { free((void *)(uintptr_t)value); return 0; }
    return -ENOSYS;
}
int64_t hmje_arch_syscall3(uint64_t number, uint64_t fd, uint64_t bytes, uint64_t length) {
    return number == 1 ? write((int)fd, (void *)(uintptr_t)bytes, (size_t)length) : -ENOSYS;
}
int main(int argc, char **argv) { return (int)hmje_cache_main(argc, (uintptr_t)argv); }
