/* ABI-only glue: opaque object sizes, macro constants, TLS errno, variadic calls.
 * Launch, environment, ownership, IO and signal policy live in HMJE. */
#define _GNU_SOURCE
#include <spawn.h>
#include <fcntl.h>
#include <sys/ioctl.h>
#include <errno.h>
#include <unistd.h>
#include <stdint.h>
#ifdef __APPLE__
#include <crt_externs.h>
#endif
uint64_t hmje_term_actions_size(void) { return sizeof(posix_spawn_file_actions_t); }
uint64_t hmje_term_attr_size(void) { return sizeof(posix_spawnattr_t); }
int32_t hmje_term_spawn_flags(void) { return POSIX_SPAWN_SETSID | POSIX_SPAWN_SETSIGDEF | POSIX_SPAWN_SETSIGMASK; }
uint64_t hmje_term_sigset_size(void) { return sizeof(sigset_t); }
int32_t hmje_term_open_flags(void) { return O_RDWR | O_NOCTTY | O_CLOEXEC; }
int32_t hmje_term_errno(void) { return errno; }
void *hmje_term_environ(void) {
#ifdef __APPLE__
    return *_NSGetEnviron();
#else
    extern char **environ;
    return environ;
#endif
}
int32_t hmje_term_nonblock(int32_t fd) {
    int flags = fcntl(fd, F_GETFL);
    if (flags < 0 || fcntl(fd, F_SETFL, flags | O_NONBLOCK) < 0) return -errno;
    return 0;
}
int32_t hmje_term_resize(int32_t fd, uint16_t cols, uint16_t rows) {
    struct winsize size = { .ws_row = rows, .ws_col = cols };
    return ioctl(fd, TIOCSWINSZ, &size) < 0 ? -errno : 0;
}

int32_t hmje_term_open_slave(void *path, int32_t flags) {
    return open((const char *)path, flags);
}
