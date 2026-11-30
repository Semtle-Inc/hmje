#ifndef HMJE_COMPILER_WINDOWS_HOST_PATH_H
#define HMJE_COMPILER_WINDOWS_HOST_PATH_H

#if defined(_WIN32)
#define WIN32_LEAN_AND_MEAN
#define NOMINMAX
#include <windows.h>
#include <limits.h>
#include <stdint.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

/* Win32 rejects a DOS path of MAX_PATH (260) UTF-16 units or more, and
 * CreateDirectoryW one of 248 or more, unless the machine-wide
 * LongPathsEnabled policy is on and the executable opts in. Build caches,
 * work slots and resource folders under a deep checkout cross that limit, so
 * such paths become \\?\ extended paths, which every *W file API accepts up to
 * 32767 units without any policy. Shorter paths are returned unchanged. Win32
 * does not normalize the \\?\ form, so relative paths and "." / ".." are
 * resolved with GetFullPathNameW first (which is not limited to MAX_PATH). */
#define HMJE_WINDOWS_SHORT_PATH_LIMIT 248

static int hmje_windows_path_is_extended(const wchar_t *path) {
    return path[0] == L'\\' && path[1] == L'\\' &&
           (path[2] == L'?' || path[2] == L'.') && path[3] == L'\\';
}

/* Takes ownership of path; returns it or its extended replacement. */
static wchar_t *hmje_windows_extended_path(wchar_t *path) {
    size_t length = wcslen(path);
    int drive_absolute = length >= 3 && path[1] == L':' && path[2] == L'\\';
    int unc = path[0] == L'\\' && path[1] == L'\\';
    if (hmje_windows_path_is_extended(path)) return path;
    if (length < HMJE_WINDOWS_SHORT_PATH_LIMIT && (drive_absolute || unc)) return path;
    DWORD needed = GetFullPathNameW(path, 0, NULL, NULL);
    if (!needed || needed > 32767) return path;
    wchar_t *full = malloc(((size_t)needed + 8) * sizeof(wchar_t));
    if (!full) return path;
    DWORD written = GetFullPathNameW(path, needed, full, NULL);
    if (!written || written >= needed || written < HMJE_WINDOWS_SHORT_PATH_LIMIT ||
        hmje_windows_path_is_extended(full)) {
        free(full);
        return path;
    }
    if (full[0] == L'\\' && full[1] == L'\\') {
        /* \\server\share\x -> \\?\UNC\server\share\x */
        memmove(full + 8, full + 2, ((size_t)written - 1) * sizeof(wchar_t));
        memcpy(full, L"\\\\?\\UNC\\", 8 * sizeof(wchar_t));
    } else if (full[1] == L':') {
        memmove(full + 4, full, ((size_t)written + 1) * sizeof(wchar_t));
        memcpy(full, L"\\\\?\\", 4 * sizeof(wchar_t));
    } else {
        free(full);
        return path;
    }
    free(path);
    return full;
}

/* UTF-8 source paths are not NUL-terminated. Extended Win32 paths require
 * backslashes; normalize separators only at the path boundary, never argv. */
static wchar_t *hmje_windows_host_path(uint64_t address, uint64_t length) {
    if (!address || !length || length >= 65536 || length > INT_MAX) return NULL;
    const char *bytes = (const char *)(uintptr_t)address;
    if (memchr(bytes, 0, (size_t)length)) return NULL;
    int count = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, bytes,
                                    (int)length, NULL, 0);
    if (count <= 0) return NULL;
    wchar_t *path = malloc(((size_t)count + 1) * sizeof(wchar_t));
    if (!path) return NULL;
    if (MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, bytes, (int)length,
                            path, count) != count) {
        free(path);
        return NULL;
    }
    path[count] = 0;
    for (int i = 0; i < count; ++i) if (path[i] == L'/') path[i] = L'\\';
    return hmje_windows_extended_path(path);
}
#endif
#endif
