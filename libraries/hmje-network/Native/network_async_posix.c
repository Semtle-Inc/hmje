#include "async_host_runtime.h"

#include <errno.h>
#include <pthread.h>
#include <stdatomic.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/socket.h>
#include <time.h>
#include <unistd.h>
#ifdef __APPLE__
#include <os/log.h>
#endif

#include "hmje_platform_error.h"

static pthread_once_t hmje_network_trace_once = PTHREAD_ONCE_INIT;
static int hmje_network_trace_value;
static void hmje_network_trace_initialize(void) {
    hmje_network_trace_value = getenv("HMJE_NETWORK_TRACE") != NULL;
}
static int hmje_network_trace_enabled(void) {
    pthread_once(&hmje_network_trace_once, hmje_network_trace_initialize);
    return hmje_network_trace_value;
}

static uint64_t hmje_network_trace_ms(void) {
    struct timespec now;
    clock_gettime(CLOCK_MONOTONIC, &now);
    return (uint64_t)now.tv_sec * 1000u + (uint64_t)now.tv_nsec / 1000000u;
}

#define HMJE_NETWORK_TRACE(...) do { \
    if (hmje_network_trace_enabled()) { \
        fprintf(stderr, "[network] t=%llu ", \
                (unsigned long long)hmje_network_trace_ms()); \
        fprintf(stderr, __VA_ARGS__); \
        fputc('\n', stderr); \
        fflush(stderr); \
    } \
} while (0)

/* Stage trace for the HTTP/2 shared session and TLS reader.  Values are stream
 * numbers, byte counts, status codes and microsecond totals only; no URL, header
 * or body content.  Apple targets always record it in the unified log so a
 * instrumented device build can be read back with `log collect`; every
 * target also prints to stderr when HMJE_NETWORK_TRACE is set. */
int64_t hmje_network_trace_stage(uint64_t stage, uint64_t a, uint64_t b, uint64_t c) {
#ifdef __APPLE__
    os_log(OS_LOG_DEFAULT, "[hmje-h2] stage=%llu a=%llu b=%llu c=%llu",
           (unsigned long long)stage, (unsigned long long)a,
           (unsigned long long)b, (unsigned long long)c);
#endif
    HMJE_NETWORK_TRACE("h2 stage=%llu a=%llu b=%llu c=%llu",
                       (unsigned long long)stage, (unsigned long long)a,
                       (unsigned long long)b, (unsigned long long)c);
    return 0;
}

#include "network_decrypt_worker.h"

/* Wakes every poller on the descriptor without releasing the number.  The
 * HTTP/2 coordinator calls this when it stops; the owner closes the descriptor
 * only after the shared reader has joined, so a reused descriptor number is
 * never touched by a stale reader. */
int64_t hmje_network_socket_shutdown(int64_t handle) {
    if (handle <= 0 || handle > INT32_MAX) return -ERR_BAD_FD;
    if (shutdown((int)handle, SHUT_RDWR) != 0) return -(int64_t)hmje_platform_errno(errno);
    return 0;
}

#include "network_connect_worker.h"
