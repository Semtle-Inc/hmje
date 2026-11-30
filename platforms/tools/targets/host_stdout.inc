/* Included by each host shim so standalone bootstrap links use the same policy.
 * Pipes, terminals, sockets and streams merged with stderr flush at newlines.
 * Other destinations collect up to 64 KiB. The shim flushes before stderr,
 * stdin, sleep and shutdown, and process hosts flush before starting a child. */
#include "host_stdout.h"
#include <signal.h>
#include <stdatomic.h>

#define HMJE_STDOUT_CAPACITY 65536
static unsigned char hmje_stdout_buffer[HMJE_STDOUT_CAPACITY];
static size_t hmje_stdout_length;
static int hmje_stdout_mode; /* 0 uninitialized, 1 line, 2 block */
static atomic_flag hmje_stdout_buffer_lock = ATOMIC_FLAG_INIT;

#ifdef _WIN32
static SRWLOCK hmje_stdout_mutex = SRWLOCK_INIT;

static int64_t hmje_stdout_raw(const unsigned char *data, size_t length) {
    DWORD written = 0;
    DWORD count = length > MAXDWORD ? MAXDWORD : (DWORD)length;
    return WriteFile(GetStdHandle(STD_OUTPUT_HANDLE), data, count, &written, NULL)
        ? (int64_t)written : 0;
}

static int hmje_stdout_is_line_buffered(void) {
    HANDLE out = GetStdHandle(STD_OUTPUT_HANDLE), err = GetStdHandle(STD_ERROR_HANDLE);
    DWORD type = GetFileType(out), mode;
    if (type == FILE_TYPE_PIPE || type == FILE_TYPE_UNKNOWN ||
        GetConsoleMode(out, &mode) || (out == err && out != NULL)) return 1;
    if (type != FILE_TYPE_DISK) return 0;
    BY_HANDLE_FILE_INFORMATION a, b;
    return GetFileInformationByHandle(out, &a) && GetFileInformationByHandle(err, &b) &&
        a.dwVolumeSerialNumber == b.dwVolumeSerialNumber &&
        a.nFileIndexHigh == b.nFileIndexHigh && a.nFileIndexLow == b.nFileIndexLow;
}
#else
#include <errno.h>
#include <pthread.h>
#include <sys/stat.h>
#include <unistd.h>

static pthread_mutex_t hmje_stdout_mutex = PTHREAD_MUTEX_INITIALIZER;
static int hmje_stdout_forked_child;

static int64_t hmje_stdout_raw(const unsigned char *data, size_t length) {
    ssize_t written;
    do {
        written = write(STDOUT_FILENO, data, length);
    } while (written < 0 && errno == EINTR);
    return written;
}

static int hmje_stdout_is_line_buffered(void) {
    struct stat out, err;
    return isatty(STDOUT_FILENO) || fstat(STDOUT_FILENO, &out) != 0 ||
        S_ISFIFO(out.st_mode) || S_ISSOCK(out.st_mode) ||
        (fstat(STDERR_FILENO, &err) == 0 && out.st_dev == err.st_dev && out.st_ino == err.st_ino);
}
#endif

static void hmje_stdout_lock(void) {
#ifdef _WIN32
    AcquireSRWLockExclusive(&hmje_stdout_mutex);
#else
    pthread_mutex_lock(&hmje_stdout_mutex);
#endif
    /* Only a termination handler can hold this flag without the host mutex. */
    while (atomic_flag_test_and_set_explicit(&hmje_stdout_buffer_lock, memory_order_acquire)) {}
}

static void hmje_stdout_unlock(void) {
    atomic_flag_clear_explicit(&hmje_stdout_buffer_lock, memory_order_release);
#ifdef _WIN32
    ReleaseSRWLockExclusive(&hmje_stdout_mutex);
#else
    pthread_mutex_unlock(&hmje_stdout_mutex);
#endif
}

static void hmje_stdout_write_all(const unsigned char *data, size_t length) {
    while (length > 0) {
        int64_t written = hmje_stdout_raw(data, length);
        if (written <= 0) break;
        data += (size_t)written;
        length -= (size_t)written;
    }
}

static void hmje_stdout_drain_locked(void) {
    size_t length = hmje_stdout_length;
    hmje_stdout_length = 0;
    hmje_stdout_write_all(hmje_stdout_buffer, length);
}

void hmje_host_stdout_flush(void) {
#ifndef _WIN32
    if (hmje_stdout_forked_child) return;
#endif
    hmje_stdout_lock();
    hmje_stdout_drain_locked();
    hmje_stdout_unlock();
}

/* A crashing thread may already own the buffer. Never wait for it. */
static void hmje_stdout_flush_on_termination(void) {
    if (atomic_flag_test_and_set_explicit(&hmje_stdout_buffer_lock, memory_order_acquire)) return;
    hmje_stdout_drain_locked();
    atomic_flag_clear_explicit(&hmje_stdout_buffer_lock, memory_order_release);
}

static void hmje_stdout_crash_signal(int number) {
    hmje_stdout_flush_on_termination();
    signal(number, SIG_DFL);
    raise(number);
}

#ifdef _WIN32
static LPTOP_LEVEL_EXCEPTION_FILTER hmje_stdout_previous_exception_filter;

static LONG WINAPI hmje_stdout_unhandled_exception(EXCEPTION_POINTERS *exception) {
    hmje_stdout_flush_on_termination();
    return hmje_stdout_previous_exception_filter
        ? hmje_stdout_previous_exception_filter(exception) : EXCEPTION_CONTINUE_SEARCH;
}

static BOOL WINAPI hmje_stdout_console_event(DWORD event) {
    (void)event;
    hmje_stdout_flush_on_termination();
    return FALSE; /* Continue to the application's or the default handler. */
}

static void hmje_stdout_install_hooks(void) {
    static const int signals[] = { SIGABRT, SIGINT, SIGTERM };
    for (size_t i = 0; i < sizeof(signals) / sizeof(signals[0]); ++i) {
        void (*previous)(int) = signal(signals[i], hmje_stdout_crash_signal);
        if (previous != SIG_DFL && previous != SIG_ERR) signal(signals[i], previous);
    }
    hmje_stdout_previous_exception_filter = SetUnhandledExceptionFilter(hmje_stdout_unhandled_exception);
    (void)SetConsoleCtrlHandler(hmje_stdout_console_event, TRUE);
}
#else
static void hmje_stdout_fork_prepare(void) {
    hmje_stdout_lock();
    hmje_stdout_drain_locked();
}

static void hmje_stdout_fork_child(void) {
    hmje_stdout_forked_child = 1;
    hmje_stdout_unlock();
}

static void hmje_stdout_install_hooks(void) {
    (void)pthread_atfork(hmje_stdout_fork_prepare, hmje_stdout_unlock, hmje_stdout_fork_child);
    static const int signals[] = {
        SIGILL, SIGTRAP, SIGABRT, SIGSEGV, SIGBUS, SIGFPE, SIGTERM, SIGHUP, SIGINT, SIGQUIT
    };
    for (size_t i = 0; i < sizeof(signals) / sizeof(signals[0]); ++i) {
        struct sigaction current;
        if (sigaction(signals[i], NULL, &current) != 0 ||
            current.sa_handler != SIG_DFL || (current.sa_flags & SA_SIGINFO)) continue;
        struct sigaction handler = {0};
        handler.sa_handler = hmje_stdout_crash_signal;
        sigemptyset(&handler.sa_mask);
        handler.sa_flags = SA_RESETHAND | SA_NODEFER;
        (void)sigaction(signals[i], &handler, NULL);
    }
}
#endif

static int64_t hmje_stdout_write(const unsigned char *data, size_t length) {
    if (length == 0) return 0;
#ifndef _WIN32
    if (hmje_stdout_forked_child) return hmje_stdout_raw(data, length);
#endif
    hmje_stdout_lock();
    if (hmje_stdout_mode == 0) {
        hmje_stdout_mode = hmje_stdout_is_line_buffered() ? 1 : 2;
        (void)atexit(hmje_host_stdout_flush);
        hmje_stdout_install_hooks();
    }
    if (length > HMJE_STDOUT_CAPACITY - hmje_stdout_length) hmje_stdout_drain_locked();
    if (length >= HMJE_STDOUT_CAPACITY) {
        hmje_stdout_write_all(data, length);
    } else {
        memcpy(hmje_stdout_buffer + hmje_stdout_length, data, length);
        hmje_stdout_length += length;
        if (hmje_stdout_length == HMJE_STDOUT_CAPACITY ||
            (hmje_stdout_mode == 1 && memchr(data, '\n', length) != NULL))
            hmje_stdout_drain_locked();
    }
    hmje_stdout_unlock();
    return (int64_t)length;
}
