/* Desktop window session state, shared by Cocoa, Win32 and X11 hosts.
 * Each application gets one bounded, atomically replaced state file. The file
 * contains only value-input windows marked active by the compiler, plus the
 * last frame for every named window. Closed windows retain their frame but
 * lose their active bit. A quit preserves active bits for the next launch. */
#ifndef HMJE_WINDOW_PERSIST_H
#define HMJE_WINDOW_PERSIST_H
#include "host_policy_symbols.h"
#include "hmje_platform_test.h"
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <errno.h>
#include <stddef.h>
#ifdef _WIN32
#include <windows.h>
#else
#include <unistd.h>
#include <sys/stat.h>
#ifdef __APPLE__
#include <mach-o/dyld.h>
#endif
#endif

#define HMJE_PERSIST_MAX_RECORDS 256
#define HMJE_PERSIST_MAX_TEXT 65536
typedef struct hmje_persist_record {
    uint64_t runtime_id;
    char *key, *payload;
    uint32_t key_len, payload_len;
    int32_t x, y, width, height;
    uint32_t has_frame, active;
} hmje_persist_record;
/* POD ABI storage; HMJE owns every record transition and file-format decision. */
typedef struct hmje_persist_model {
    uint32_t count;
    int32_t loaded;
    hmje_persist_record records[HMJE_PERSIST_MAX_RECORDS];
} hmje_persist_model;
_Static_assert(sizeof(hmje_persist_record) == 56 && offsetof(hmje_persist_record, key_len) == 24,
               "window state record ABI");
_Static_assert(sizeof(hmje_persist_model) == 14344 && offsetof(hmje_persist_model, records) == 8,
               "window state model ABI");
static hmje_persist_model hmje_persist_model_storage;
/* Native migration harnesses can still select the loaded/path boundary. */
#define hmje_persist_records (hmje_persist_model_storage.records)
#define hmje_persist_count (hmje_persist_model_storage.count)
#define hmje_persist_loaded (hmje_persist_model_storage.loaded)
#define HMJE_PERSIST_MODEL ((uintptr_t)&hmje_persist_model_storage)
/* Generated from the project manifest by the product linker. */
#ifdef _WIN32
extern const unsigned char hmje_window_app_identity[];
#else
/* Old bootstrap linkers predate the generated identity object. */
#ifndef HMJE_PERSIST_EXTERNAL_IDENTITY
__attribute__((weak)) const unsigned char hmje_window_app_identity[] = "";
#else
extern const unsigned char hmje_window_app_identity[];
#endif
#endif
#ifdef _WIN32
static wchar_t hmje_persist_path[32768];
#else
static char hmje_persist_path[4096];
#endif

static uint64_t hmje_persist_hash(const void *data, size_t length) {
    return hmje_policy_persist_hash((uintptr_t)data, length);
}
static int hmje_persist_component(const char *name) {
    return hmje_policy_persist_component((uintptr_t)name,
#ifdef _WIN32
        1
#else
        0
#endif
    );
}
static FILE *hmje_persist_open(const char *mode, int temporary);
#ifdef _WIN32
static int hmje_persist_directory(const wchar_t *path) {
    if (CreateDirectoryW(path, NULL)) return 1;
    if (GetLastError() != ERROR_ALREADY_EXISTS) return 0;
    DWORD attributes = GetFileAttributesW(path);
    return attributes != INVALID_FILE_ATTRIBUTES && (attributes & FILE_ATTRIBUTE_DIRECTORY) != 0;
}
#else
static int hmje_persist_directory(const char *path) {
    if (mkdir(path, 0700) == 0) return 1;
    if (errno != EEXIST) return 0;
    struct stat info;
    return stat(path, &info) == 0 && S_ISDIR(info.st_mode);
}
static int hmje_persist_directories(char *path) {
    for (char *p = path + 1; *p; ++p) {
        if (*p != '/') continue;
        *p = 0;
        int ok = hmje_persist_directory(path);
        *p = '/';
        if (!ok) return 0;
    }
    return hmje_persist_directory(path);
}
#endif
static void hmje_persist_migrate(
#ifdef _WIN32
    const wchar_t *old_path
#else
    const char *old_path
#endif
) {
#ifdef _WIN32
    FILE *existing = _wfopen(hmje_persist_path, L"rb");
    FILE *old = _wfopen(old_path, L"rb");
#else
    FILE *existing = fopen(hmje_persist_path, "rb");
    FILE *old = fopen(old_path, "rb");
#endif
    if (!hmje_policy_persist_shouldmigrate((uintptr_t)existing, (uintptr_t)old)) {
        if (existing) fclose(existing);
        if (old) fclose(old);
        return;
    }
    FILE *dest = hmje_persist_open("wb", 1);
    if (!dest) { fclose(old); return; }
    unsigned char buffer[8192];
    int ok = hmje_policy_persist_migratecopy((uintptr_t)old, (uintptr_t)dest, (uintptr_t)buffer);
    fclose(old);
    if (fclose(dest) != 0) ok = 0;
#ifdef _WIN32
    wchar_t temp[32768]; wcscpy_s(temp, 32768, hmje_persist_path); wcscat_s(temp, 32768, L".tmp");
    if (ok && MoveFileExW(temp, hmje_persist_path, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH))
        DeleteFileW(old_path);
    else DeleteFileW(temp);
#else
    char temp[4096]; snprintf(temp, sizeof(temp), "%s.tmp", hmje_persist_path);
    if (ok && rename(temp, hmje_persist_path) == 0) unlink(old_path);
    else unlink(temp);
#endif
}
static FILE *hmje_persist_open(const char *mode, int temporary) {
#ifdef _WIN32
    wchar_t path[32768];
    wcscpy_s(path, 32768, hmje_persist_path);
    if (temporary) wcscat_s(path, 32768, L".tmp");
    return _wfopen(path, mode[0] == 'r' ? L"rb" : L"wb");
#else
    char path[4096];
    snprintf(path, sizeof(path), "%s%s", hmje_persist_path, temporary ? ".tmp" : "");
    return fopen(path, mode);
#endif
}
static void hmje_persist_save(void) {
    if (!hmje_policy_persist_loaded(HMJE_PERSIST_MODEL) || !hmje_persist_path[0]) return;
    FILE *file = hmje_persist_open("wb", 1);
    if (!file) return;
    uint64_t scratch[4];
    int ok = hmje_policy_persist_write(HMJE_PERSIST_MODEL, (uintptr_t)file, (uintptr_t)scratch);
    ok = fclose(file) == 0 && ok;
    if (!ok) return;
#ifdef _WIN32
    wchar_t temp[32768]; wcscpy_s(temp, 32768, hmje_persist_path); wcscat_s(temp, 32768, L".tmp");
    MoveFileExW(temp, hmje_persist_path, MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH);
#else
    char temp[4096]; snprintf(temp, sizeof(temp), "%s.tmp", hmje_persist_path);
    rename(temp, hmje_persist_path);
#endif
}
/* Test harnesses provide a scratch HOME, even when the OS or desktop session
 * also supplies a real LOCALAPPDATA or XDG_STATE_HOME. */
static int hmje_persist_selftest(void) {
    const char *background = hmje_test_getenv("HMJE_POSIX_SELFTEST_BACKGROUND");
    return (background && strcmp(background, "1") == 0) ||
        hmje_test_getenv("HMJE_POSIX_SELFTEST_POINTER") ||
        hmje_test_getenv("HMJE_POSIX_SELFTEST_RESIZE") ||
        hmje_test_getenv("HMJE_POSIX_SELFTEST_LATENCY") ||
        hmje_test_getenv("HMJE_POSIX_SELFTEST_REOPEN") ||
        hmje_test_getenv("HMJE_POSIX_SELFTEST_CLIPBOARD") ||
        hmje_test_getenv("HMJE_WINDOWS_SELFTEST") ||
        hmje_test_getenv("HMJE_WINDOWS_SELFTEST_RESIZE");
}

static void hmje_persist_init(void) {
    if (!hmje_policy_persist_begin(HMJE_PERSIST_MODEL)) return;
    int selftest = hmje_persist_selftest();
#ifdef _WIN32
    wchar_t executable[32768], directory[32768], old_path[32768], identity[1024];
    DWORD exe_length = GetModuleFileNameW(NULL, executable, 32768);
    DWORD dir_length = GetEnvironmentVariableW(selftest ? L"HOME" : L"LOCALAPPDATA", directory, 32768);
    if (!exe_length || exe_length >= 32768 || !dir_length || dir_length >= 32000 ||
        !hmje_persist_component((const char *)hmje_window_app_identity)) return;
    int converted = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
        (const char *)hmje_window_app_identity, -1, identity, 1024);
    if (!converted) return;
    if (selftest) {
        if (wcscat_s(directory, 32768, L"\\.hmje-selftest-windows") != 0 ||
            !hmje_persist_directory(directory)) return;
    }
    uint64_t hash = hmje_persist_hash(executable, exe_length * sizeof(wchar_t));
    swprintf_s(old_path, 32768, L"%ls\\hmje-window-%016llx.bin", directory,
               (unsigned long long)hash);
    if (swprintf_s(hmje_persist_path, 32768, L"%ls\\%ls\\window-state.bin", directory, identity) < 0) return;
    wchar_t app_dir[32768];
    if (swprintf_s(app_dir, 32768, L"%ls\\%ls", directory, identity) < 0 ||
        !hmje_persist_directory(app_dir)) return;
#else
    char executable[4096] = {0};
#ifdef __APPLE__
    uint32_t capacity = sizeof(executable);
    if (_NSGetExecutablePath(executable, &capacity) != 0) return;
#else
    ssize_t n = readlink("/proc/self/exe", executable, sizeof(executable) - 1);
    if (n <= 0) return;
    executable[n] = 0;
#endif
    const char *directory = getenv("HOME");
    /* Old bootstrap linkers do not emit identity yet. Their compiler tools do
     * not persist windows; use the executable name until the new linker runs. */
    const char *identity = *hmje_window_app_identity ? (const char *)hmje_window_app_identity : strrchr(executable, '/');
    if (!*hmje_window_app_identity && identity) ++identity;
    if (!directory || !*directory || strlen(directory) > 3500 || !hmje_persist_component(identity)) return;
    uint64_t hash = hmje_persist_hash(executable, strlen(executable));
    char old_path[4096], app_dir[4096];
    snprintf(old_path, sizeof(old_path), "%s/.hmje-window-%016llx.bin", directory,
             (unsigned long long)hash);
    int length;
    if (selftest) {
        length = snprintf(app_dir, sizeof(app_dir), "%s/.hmje-selftest-windows/%s", directory, identity);
    } else {
#ifdef __APPLE__
        length = snprintf(app_dir, sizeof(app_dir), "%s/Library/Application Support/%s", directory, identity);
#else
        const char *state_home = getenv("XDG_STATE_HOME");
        char fallback[4096];
        if (!state_home || !*state_home) {
            snprintf(fallback, sizeof(fallback), "%s/.local/state", directory);
            state_home = fallback;
        }
        length = snprintf(app_dir, sizeof(app_dir), "%s/%s", state_home, identity);
#endif
    }
    if (length < 0 || (size_t)length >= sizeof(app_dir) || !hmje_persist_directories(app_dir)) return;
    if (snprintf(hmje_persist_path, sizeof(hmje_persist_path), "%s/window-state.bin", app_dir) >=
        (int)sizeof(hmje_persist_path)) return;
#endif
    if (!selftest) hmje_persist_migrate(old_path);
    FILE *file = hmje_persist_open("rb", 0);
    if (!file) return;
    uint64_t scratch[4];
    hmje_policy_persist_read(HMJE_PERSIST_MODEL, (uintptr_t)file, (uintptr_t)scratch);
    fclose(file);
}
static hmje_persist_record *hmje_persist_bind(uint64_t runtime_id, const char *key, size_t key_len,
                                               const char *payload, size_t payload_len, int active) {
    uint64_t input[5] = {(uintptr_t)key, key_len, (uintptr_t)payload, payload_len, (uint64_t)(int64_t)active};
    if (!hmje_policy_persist_bindvalid((uintptr_t)input)) return NULL;
    hmje_persist_init();
    hmje_persist_record *record = (hmje_persist_record *)(uintptr_t)
        hmje_policy_persist_bind(HMJE_PERSIST_MODEL, runtime_id, (uintptr_t)input);
    if (record) hmje_persist_save();
    return record;
}
static hmje_persist_record *hmje_persist_runtime(uint64_t id) {
    hmje_persist_init();
    return (hmje_persist_record *)(uintptr_t)hmje_policy_persist_runtime(HMJE_PERSIST_MODEL, id);
}
static void hmje_persist_close(uint64_t id, int quitting) {
    hmje_persist_record *record = hmje_persist_runtime(id);
    if (hmje_policy_persist_close((uintptr_t)record, (uint64_t)(int64_t)quitting)) hmje_persist_save();
}
static void hmje_persist_frame(uint64_t id, int x, int y, int width, int height) {
    hmje_persist_record *record = hmje_persist_runtime(id);
    if (getenv("HMJE_WINDOW_PERSIST_DEBUG"))
        fprintf(stderr, "window-persist: frame id=%llu bound=%d %d,%d %dx%d\n",
                (unsigned long long)id, record != NULL, x, y, width, height);
    if (hmje_policy_persist_frame((uintptr_t)record, x, y, width, height)) hmje_persist_save();
}
/* Returns the Nth active payload for a screen prefix, or -1. */
static int64_t hmje_persist_restore(const char *prefix, size_t prefix_len, uint32_t index,
                                    char *buffer, size_t capacity) {
    hmje_persist_init();
    uint64_t input[5] = {(uintptr_t)prefix, prefix_len, index, (uintptr_t)buffer, capacity};
    return hmje_policy_persist_restore(HMJE_PERSIST_MODEL, (uintptr_t)input);
}
#endif
