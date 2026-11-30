/*
 * windows_shim.c — hmje 앱을 hosted Windows 프로세스(MSVC ABI)로 돌릴 때의 시스템콜 구현. posix_host_shim.c(macOS)/android_shim.c(Android)와
 * 나란한 시스템콜 경계다.
 *
 * ── 창/프레임버퍼는 windows_window.c(Win32 + D3D11) 소유 ──────────────────────────────
 * 이 파일은 순수 C 시스템콜 디스패치만 담당하고, 프레임버퍼/입력 4개 함수는 extern
 * 선언만 해서 windows_window.c의 강한 정의를 호출한다(posix_host_shim.c ↔
 * posix_host_window.m과 같은 분리 원칙 — Windows는 창 없는 빌드 변형이 없어서 weak 기본값이
 * 필요 없다는 점만 다르다).
 *
 * ── 구현된 syscall (docs/syscall.md 의미 준수, posix_host_shim.c와 동일 계약) ────────────
 *   0  SYS_EXIT                   → exit(code)
 *   1  SYS_WRITE                  → WriteFile(표준출력, ...) — fd 1/2만 지원
 *   3  SYS_SLEEP_MS / 61 SLEEP_US → Sleep(ms 단위, us는 반올림)
 *   4  SYS_ALLOC / 6 SYS_FREE     → malloc/free (Windows 힙 주소는 Bionic과 달리 부호
 *                                   있는 i64 비교 문제가 없다 — android_shim.c의 저주소
 *                                   arena 우회가 여기선 불필요)
 *   5  SYS_READ                   → ReadFile(핸들) — 객체 핸들(=진짜 HANDLE)에도 그대로 동작
 *   13 SYS_PROCESS_ID             → GetCurrentProcessId
 *   15 SYS_YIELD                  → SwitchToThread
 *   18/19 SYS_VM_RESERVE/RELEASE  → VirtualAlloc(MEM_RESERVE), 페이지 접근 시 커밋 / VirtualFree(MEM_RELEASE)
 *   20 SYS_OBJECT_OPEN_GRAPH_WALK → "/system/fonts/{name}" → 자원 fonts/{name}(실행파일.assets\fonts\{name})
 *                                   (CreateFileW — macOS/Android와 같은 원칙)
 *   21 SYS_CLOSE                  → CloseHandle
 *   22 SYS_OBJECT_STAT            → GetFileSizeEx를 64바이트 레코드로 번역
 *   37 SYS_OBJECT_READ_AT         → ReadFile + OVERLAPPED(Offset/OffsetHigh) — Windows는
 *                                   pread가 없으므로 OVERLAPPED 포지셔널 read로 흉내낸다.
 *                                   동기 핸들에서는 지정 위치에서 완료될 때까지 기다리는 대신
 *                                   Win32 file pointer도 그 위치 뒤로 갱신된다. HMJE 파일 API는
 *                                   streaming SYS_READ와 혼용하지 않고 READ_AT만 쓰므로 위치
 *                                   지정 계약에는 영향이 없다.
 *   38 SYS_OBJECT_WRITE_AT        → WriteFile + OVERLAPPED 위치지정 쓰기
 *   42 SYS_OBJECT_SYNC            → FlushFileBuffers 영속성 장벽
 *   54/55/62 SYS_FRAMEBUFFER_*    → windows_window.c (Win32 + D3D11)
 *   56 SYS_INPUT_POLL             → windows_window.c
 *   아래 SYS_FILE_* 항목은 HMJE_PLATFORM_LEGACY_FILE_TEST 시험 오라클 전용이다.
 *   제품의 파일 API는 표준호스트의 직접 FFI 구현을 사용한다.
 *   75 SYS_FILE_OPEN              → 앱 전용 데이터 루트 아래 CreateFileW. CREATE_NEW로
 *                                   배타 생성하고 UTF-8 경로를 UTF-16으로 변환한다.
 *   76 SYS_FILE_LIST              → 열린 디렉터리 HANDLE을 FileIdBothDirectoryInfo로
 *                                   열거해 플랫폼 중립 64바이트 레코드로 변환한다.
 *   85/86/87 SYS_SOCKET_*         → Winsock TCP connect/send/recv
 *   118/119 SYS_SOCKET_LISTEN/ACCEPT → 루프백 듣기·수락(windows_socket_server.inc)
 *   91 SYS_FILE_LOCK              → LockFileEx로 EOF에서 멀리 떨어진 예약 sentinel byte를
 *                                   잠근다. 실제 자료 범위와 겹치지 않아 advisory 동작이다.
 *   92 SYS_FILE_UNLINK            → 같은 자료 루트의 일반 파일 pathname을 DeleteFileW로
 *                                   제거한다. 디렉터리는 제거하지 않는다.
 *   94 SYS_FILE_IDENTITY          → 열린 HANDLE의 volume/file-index identity.
 *
 * 스텁(HMJE_WINDOWS_ENOSYS=-38): 그 외 전부(IPC/부트모듈/디버그/객체 그래프 나머지,
 * UDP) — 다른 hosted 플랫폼과 같은 범위(android_shim.c 참고).
 */

/* The socket helpers (strcpy on fixed, bounded host buffers) and sscanf-style parsing would
 * otherwise print MSVC CRT deprecation warnings in every build. */
#define _CRT_SECURE_NO_WARNINGS
#define WIN32_LEAN_AND_MEAN
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include "hmje_platform_error.h"
#include <shellapi.h>
#include <limits.h>
#include <stdint.h>
#include <time.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <wchar.h>

#include "host_stdout.inc"

#define HMJE_WINDOWS_ENOSYS (-38LL)

typedef long long i64;
typedef unsigned long long u64;

#include "windows_thread_api.inc"
#include "windows_audio.inc"


/* Win32 오류를 HMJE/POSIX 호스트와 같은 음수 errno 공간으로 정규화한다. 운영체제의
 * ERROR_* 숫자를 그대로 새 ABI로 누출하지 않는다. */
static i64 win32_error_result(DWORD error) {
    return -(i64)hmje_platform_win32_error(error);
}

/* 단일 파일 빌드의 자원 뿌리는 제품 조정기가 생성한 헤더로 전달한다.
 * UNC 경로를 -D 매크로로 전달하면 셸·PowerShell·CRT argv의 인용 처리가
 * 따옴표·백슬래시를 바꿀 수 있으므로 파일 내용으로 전달한다. */


#ifdef __has_include
#if __has_include("hmje_windows_resources_config.h")
#include "hmje_windows_resources_config.h"
#endif
#endif

/* 범용 파일 API의 앱 전용 자료 루트. 실행 위치가 달라도 게스트 로컬 디스크를 쓰도록
 * 기본값은 CWD 기준 상대 경로로 유지한다. 테스트 러너는 C:의 전용 임시 CWD에서 실행한다. */
#ifndef HMJE_WINDOWS_FILE_DATA_DIR
#define HMJE_WINDOWS_FILE_DATA_DIR "host_app_data"
#endif

/* windows_window.c (Win32 + D3D11) 구현. 인자/반환은 hmje_arch_syscall* 규약과 1:1
 * (posix_host_window.m/android_jni.c와 같은 확장자 간 extern 다리 패턴). */
extern i64 hmje_windows_ui_accessibility(i64 operation, i64 address, i64 length);
extern i64 hmje_windows_system_theme(void);

extern i64 hmje_windows_framebuffer_info(i64 out_address, i64 out_length);
extern i64 hmje_windows_framebuffer_blit(i64 buffer_address, i64 width, i64 height, i64 pitch, i64 x, i64 y);
extern i64 hmje_windows_framebuffer_present(i64 rects_address, i64 count);
extern i64 hmje_windows_gpu_command(i64 kind, i64 request_address, i64 request_length);
extern i64 hmje_windows_input_poll(void);
extern i64 hmje_windows_input_poll2(i64 out_address, i64 out_length);
extern i64 hmje_windows_text_input_control(i64 request);
extern i64 hmje_windows_text_input_caret(i64 position, i64 size);
extern i64 hmje_windows_ui_window_config(i64 title_address, i64 title_length, i64 flags);
/* 데스크톱 창 관리(SYS_UI_WINDOW 117): windows_window.c(여러 창·창 fiber), headless는 ENOSYS. */
extern i64 hmje_windows_ui_window(i64 operation, i64 argument1, i64 argument2);
extern i64 hmje_windows_ui_drag_drop(i64 operation, i64 address, i64 capacity);
/* 앱을 연 주소(SYS_APP_OPEN_URL 120): windows_window.c(windows_open_url.inc), headless는 ENOSYS. */
extern i64 hmje_windows_app_open_url(i64 operation, i64 address, i64 capacity);

/* ---- 단조 시계: QueryPerformanceCounter (Sleep()은 ms 단위뿐이라 us는 반올림) --------- */

/* ---- SYS_VM_RESERVE/RELEASE: Win32 페이지 접근 시 커밋 -------------------- */
#include "windows_virtual_memory.inc"

/* ---- 제품 자원: 논리 이름 → 실행파일.assets\{이름} ---------------------------------------
 * 표준 자원 API(library/Sources/표준/resource.hmje)의 Windows 원천. 논리 이름의 `/`는
 * `\`로 바꾼다. 프로젝트 그래프가 없는 단일 파일 개발 빌드는 제품 조정기가
 * hmje_windows_resources_config.h에 HMJE_WINDOWS_RESOURCES_DIR(HMJE_UI_ROOT\assets)을 박는다.
 * 옛 `/system/fonts/{name}` graph walk는 `fonts/{name}` 자원의 별칭이다. */
static int windows_resource_name_valid(const char *name, size_t name_len) {
    if (name == NULL || name_len == 0 || name_len > 1024) {
        return 0;
    }
    size_t component_start = 0;
    for (size_t i = 0; i <= name_len; ++i) {
        char byte = i < name_len ? name[i] : '/';
        if (byte == '\0' || byte == '\\' || byte == ':') {
            return 0;
        }
        if (byte != '/') {
            continue;
        }
        size_t component_len = i - component_start;
        if (component_len == 0 ||
            (component_len == 1 && name[component_start] == '.') ||
            (component_len == 2 && name[component_start] == '.' && name[component_start + 1] == '.')) {
            return 0;
        }
        component_start = i + 1;
    }
    return 1;
}

static i64 open_resource_file(const char *name, size_t name_len) {
    WCHAR full[32768];
    size_t capacity = sizeof(full) / sizeof(full[0]);
    size_t prefix_length = 0;
#ifdef HMJE_WINDOWS_RESOURCES_DIR
    int root_length = MultiByteToWideChar(CP_UTF8, 0, HMJE_WINDOWS_RESOURCES_DIR, -1, full, (int)capacity);
    if (root_length <= 1) {
        return -(i64)ERR_NOT_FOUND;
    }
    prefix_length = (size_t)root_length - 1;
    if (prefix_length + 1 >= capacity) {
        return -(i64)ERR_NOT_FOUND;
    }
    full[prefix_length++] = L'\\';
#else
    DWORD executable_length = GetModuleFileNameW(NULL, full, (DWORD)capacity);
    if (executable_length == 0 || executable_length >= (DWORD)capacity) {
        return -(i64)ERR_NOT_FOUND;
    }
    WCHAR *filename = full;
    for (WCHAR *cursor = full; *cursor != L'\0'; ++cursor) {
        if (*cursor == L'\\' || *cursor == L'/') {
            filename = cursor + 1;
        }
    }
    WCHAR *extension = NULL;
    for (WCHAR *cursor = filename; *cursor != L'\0'; ++cursor) {
        if (*cursor == L'.') {
            extension = cursor;
        }
    }
    if (extension != NULL && _wcsicmp(extension, L".exe") == 0) {
        *extension = L'\0';
        executable_length = (DWORD)(extension - full);
    }
    static const WCHAR suffix[] = L".assets\\";
    size_t suffix_length = (sizeof(suffix) / sizeof(suffix[0])) - 1;
    if ((size_t)executable_length + suffix_length + 1 >= capacity) {
        return -(i64)ERR_NOT_FOUND;
    }
    memcpy(full + executable_length, suffix, suffix_length * sizeof(WCHAR));
    prefix_length = (size_t)executable_length + suffix_length;
#endif
    int name_wide_length = MultiByteToWideChar(
        CP_UTF8, MB_ERR_INVALID_CHARS, name, (int)name_len, NULL, 0
    );
    if (name_wide_length <= 0 || prefix_length + (size_t)name_wide_length + 1 > capacity) {
        return -(i64)ERR_NOT_FOUND;
    }
    if (MultiByteToWideChar(
            CP_UTF8,
            MB_ERR_INVALID_CHARS,
            name,
            (int)name_len,
            full + prefix_length,
            name_wide_length
        ) != name_wide_length) {
        return -(i64)ERR_NOT_FOUND;
    }
    for (size_t i = prefix_length; i < prefix_length + (size_t)name_wide_length; ++i) {
        if (full[i] == L'/') {
            full[i] = L'\\';
        }
    }
    full[prefix_length + (size_t)name_wide_length] = L'\0';
    HANDLE handle = CreateFileW(full, GENERIC_READ, FILE_SHARE_READ, NULL, OPEN_EXISTING,
                                FILE_ATTRIBUTE_NORMAL, NULL);
    if (handle == INVALID_HANDLE_VALUE) {
        return -(i64)ERR_NOT_FOUND;
    }
    BY_HANDLE_FILE_INFORMATION information;
    if (!GetFileInformationByHandle(handle, &information) ||
            (information.dwFileAttributes & FILE_ATTRIBUTE_DIRECTORY) != 0) {
        CloseHandle(handle);
        return -(i64)ERR_NOT_FOUND;
    }
    return (i64)(uintptr_t)handle;
}

/* 표준 자원 API의 hosted 원천(library/Sources/표준호스트/resource). */
i64 hmje_resource_open(const char *name, u64 name_len) {
    if (!windows_resource_name_valid(name, (size_t)name_len)) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    return open_resource_file(name, (size_t)name_len);
}

static i64 object_open_graph_walk(i64 path_addr, i64 path_len) {
    static const char prefix[] = "/system/fonts/";
    const size_t prefix_len = sizeof(prefix) - 1;
    if (path_len <= 0 || (u64)path_len <= prefix_len) {
        return HMJE_WINDOWS_ENOSYS;
    }
    const char *path_bytes = (const char *)(uintptr_t)(u64)path_addr;
    if (memcmp(path_bytes, prefix, prefix_len) != 0) {
        return HMJE_WINDOWS_ENOSYS;
    }
    /* "/system/fonts/{rel}" → 자원 "fonts/{rel}". */
    const char *name = path_bytes + sizeof("/system/") - 1;
    size_t name_len = (size_t)path_len - (sizeof("/system/") - 1);
    if (name_len > 1024 || !windows_resource_name_valid(name, name_len)) {
        return HMJE_WINDOWS_ENOSYS;
    }
    i64 handle = open_resource_file(name, name_len);
    return handle > 0 ? handle : HMJE_WINDOWS_ENOSYS;
}

/* ---- SYS_OBJECT_STAT / SYS_OBJECT_READ_AT / SYS_CLOSE: 진짜 HANDLE 기준 -------------- */

static i64 object_stat(i64 handle, i64 out_addr, i64 out_len) {
    if (handle == 0 || (HANDLE)(uintptr_t)handle == INVALID_HANDLE_VALUE) {
        return -(i64)ERR_BAD_HANDLE;
    }
    if (out_addr == 0 || out_len < 64) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    LARGE_INTEGER size;
    if (!GetFileSizeEx((HANDLE)(uintptr_t)handle, &size)) {
        return win32_error_result(GetLastError());
    }
    u64 record[8];
    memset(record, 0, sizeof(record));
    record[0] = (u64)handle;
    record[3] = (u64)size.QuadPart;
    memcpy((void *)(uintptr_t)(u64)out_addr, record, sizeof(record));
    return 0;
}


/* SYS_OBJECT_READ_AT(37): OVERLAPPED의 Offset/OffsetHigh로 위치 지정 read. 동기 HANDLE은
 * 지정 위치에서 완료될 때까지 기다리고 file pointer도 갱신한다. 범용 파일 API는 같은
 * HANDLE의 streaming SYS_READ와 혼용하지 않는다는 Windows hosted 전제가 있다. */
static i64 object_read_at(i64 handle, i64 offset, i64 out_addr, i64 length, i64 flags, i64 reserved) {
    if (handle == 0 || (HANDLE)(uintptr_t)handle == INVALID_HANDLE_VALUE) {
        return -(i64)ERR_BAD_HANDLE;
    }
    if (offset < 0 || length < 0 || (length != 0 && out_addr == 0) ||
        flags != 0 || reserved != 0) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    if ((u64)length > (u64)MAXDWORD) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    OVERLAPPED overlapped;
    memset(&overlapped, 0, sizeof(overlapped));
    overlapped.Offset = (DWORD)((u64)offset & 0xFFFFFFFFu);
    overlapped.OffsetHigh = (DWORD)((u64)offset >> 32);
    DWORD read_bytes = 0;
    BOOL ok = ReadFile((HANDLE)(uintptr_t)handle, (LPVOID)(uintptr_t)(u64)out_addr,
                        (DWORD)length, &read_bytes, &overlapped);
    if (!ok) {
        /* ERROR_HANDLE_EOF는 "0바이트 읽음"으로, 다른 실패와 구분해 정상 반환한다. */
        if (GetLastError() == ERROR_HANDLE_EOF) {
            return 0;
        }
        return win32_error_result(GetLastError());
    }
    return (i64)read_bytes;
}

/* SYS_OBJECT_WRITE_AT(38): 동기 HANDLE + OVERLAPPED offset 조합은 해당 위치에서 작업이
 * 끝날 때까지 반환하지 않는다. FILE_FLAG_OVERLAPPED를 쓰지 않으므로 별도 event 수명이나
 * ERROR_IO_PENDING 처리도 필요 없다. */
static i64 object_write_at(i64 handle, i64 offset, i64 in_addr, i64 length, i64 flags, i64 reserved) {
    if (handle == 0 || (HANDLE)(uintptr_t)handle == INVALID_HANDLE_VALUE) {
        return -(i64)ERR_BAD_HANDLE;
    }
    if (offset < 0 || length < 0 || (length != 0 && in_addr == 0) ||
        flags != 0 || reserved != 0) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    if ((u64)length > (u64)MAXDWORD) {
        return -(i64)ERR_INVALID_ARGUMENT;
    }
    OVERLAPPED overlapped;
    memset(&overlapped, 0, sizeof(overlapped));
    overlapped.Offset = (DWORD)((u64)offset & 0xFFFFFFFFu);
    overlapped.OffsetHigh = (DWORD)((u64)offset >> 32);
    DWORD written_bytes = 0;
    BOOL ok = WriteFile((HANDLE)(uintptr_t)handle, (LPCVOID)(uintptr_t)(u64)in_addr,
                        (DWORD)length, &written_bytes, &overlapped);
    return ok ? (i64)written_bytes : win32_error_result(GetLastError());
}

/* SYS_OBJECT_SYNC(42): Windows의 명시적 file durability barrier. */
static i64 object_sync(i64 handle) {
    if (handle == 0 || (HANDLE)(uintptr_t)handle == INVALID_HANDLE_VALUE) {
        return -(i64)ERR_BAD_HANDLE;
    }
    return FlushFileBuffers((HANDLE)(uintptr_t)handle) ? 0 : win32_error_result(GetLastError());
}

#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
#include "../../tests/platform_contract/windows_legacy_file.inc"
#endif

/* ---- SYS_SOCKET_CONNECT/SEND/RECV: Winsock TCP client ------------------------------ */

static INIT_ONCE winsock_init_once = INIT_ONCE_STATIC_INIT;
static int winsock_init_status = WSANOTINITIALISED;

static BOOL CALLBACK winsock_initialize(PINIT_ONCE once, PVOID parameter, PVOID *context) {
    WSADATA data;
    (void)once;
    (void)parameter;
    (void)context;
    winsock_init_status = WSAStartup(MAKEWORD(2, 2), &data);
    return TRUE;
}

static int ensure_winsock(void) {
    if (!InitOnceExecuteOnce(&winsock_init_once, winsock_initialize, NULL, NULL)) {
        return 0;
    }
    return winsock_init_status == 0;
}

/* HMJE L1 uses the host's existing thread-safe Winsock lifetime. */
i64 hmje_plat_socket_init(void) {
    return ensure_winsock() ? 0 : -ERR_IO;
}

#if HMJE_PLATFORM_TEST_BUILD
enum windows_socket_connect_failure {
    WINDOWS_SOCKET_CONNECT_OTHER = 0,
    WINDOWS_SOCKET_CONNECT_REFUSED,
    WINDOWS_SOCKET_CONNECT_TIMEOUT,
};

static i64 windows_socket_connect(i64 host_addr, i64 host_len, i64 port, i64 timeout_ms) {
    if (host_addr == 0 || host_len <= 0 || host_len >= 256 || port <= 0 || port > 65535 ||
        !ensure_winsock()) {
        return HMJE_WINDOWS_ENOSYS;
    }
    const char *host_bytes = (const char *)(uintptr_t)(u64)host_addr;
    if (memchr(host_bytes, '\0', (size_t)host_len) != NULL) {
        return HMJE_WINDOWS_ENOSYS;
    }
    char host[256];
    memcpy(host, host_bytes, (size_t)host_len);
    host[host_len] = '\0';

    char port_text[16];
    _snprintf_s(port_text, sizeof(port_text), _TRUNCATE, "%lld", (long long)port);

    struct addrinfo hints;
    memset(&hints, 0, sizeof(hints));
    hints.ai_family = AF_UNSPEC;
    hints.ai_socktype = SOCK_STREAM;
    hints.ai_protocol = IPPROTO_TCP;

    struct addrinfo *addresses = NULL;
    if (getaddrinfo(host, port_text, &hints, &addresses) != 0 || addresses == NULL) {
        return -(i64)ERR_SOCKET_HOST_NOT_FOUND;
    }

    i64 effective_timeout = timeout_ms > 0 ? timeout_ms : SOCKET_DEFAULT_TIMEOUT_MS;
    enum windows_socket_connect_failure last_failure = WINDOWS_SOCKET_CONNECT_OTHER;
    for (struct addrinfo *address = addresses; address != NULL; address = address->ai_next) {
        SOCKET sock = socket(address->ai_family, address->ai_socktype, address->ai_protocol);
        if (sock == INVALID_SOCKET) {
            continue;
        }
        u_long nonblocking = 1;
        if (ioctlsocket(sock, FIONBIO, &nonblocking) != 0) {
            closesocket(sock);
            continue;
        }

        int result = connect(sock, address->ai_addr, (int)address->ai_addrlen);
        if (result == SOCKET_ERROR) {
            int error = WSAGetLastError();
            if (error != WSAEWOULDBLOCK && error != WSAEINPROGRESS && error != WSAEINVAL) {
                last_failure = error == WSAECONNREFUSED
                    ? WINDOWS_SOCKET_CONNECT_REFUSED
                    : WINDOWS_SOCKET_CONNECT_OTHER;
                closesocket(sock);
                continue;
            }

            fd_set writable;
            fd_set exceptional;
            FD_ZERO(&writable);
            FD_ZERO(&exceptional);
            FD_SET(sock, &writable);
            FD_SET(sock, &exceptional);
            struct timeval wait;
            wait.tv_sec = (long)(effective_timeout / 1000);
            wait.tv_usec = (long)((effective_timeout % 1000) * 1000);
            int selected = select(0, NULL, &writable, &exceptional, &wait);
            if (selected == 0) {
                last_failure = WINDOWS_SOCKET_CONNECT_TIMEOUT;
                closesocket(sock);
                continue;
            }
            if (selected == SOCKET_ERROR) {
                last_failure = WINDOWS_SOCKET_CONNECT_OTHER;
                closesocket(sock);
                continue;
            }

            int socket_error = 0;
            int socket_error_length = (int)sizeof(socket_error);
            if (getsockopt(sock, SOL_SOCKET, SO_ERROR, (char *)&socket_error,
                           &socket_error_length) != 0 || socket_error != 0) {
                last_failure = socket_error == WSAECONNREFUSED
                    ? WINDOWS_SOCKET_CONNECT_REFUSED
                    : WINDOWS_SOCKET_CONNECT_OTHER;
                closesocket(sock);
                continue;
            }
        }

        u_long blocking = 0;
        if (ioctlsocket(sock, FIONBIO, &blocking) != 0) {
            closesocket(sock);
            continue;
        }
        freeaddrinfo(addresses);
        return (i64)(u64)(uintptr_t)sock;
    }

    freeaddrinfo(addresses);
    if (last_failure == WINDOWS_SOCKET_CONNECT_REFUSED) {
        return -(i64)ERR_SOCKET_CONN_REFUSED;
    }
    if (last_failure == WINDOWS_SOCKET_CONNECT_TIMEOUT) {
        return -(i64)ERR_SOCKET_TIMEOUT;
    }
    return HMJE_WINDOWS_ENOSYS;
}

#endif

static i64 windows_socket_send(i64 handle, i64 in_addr, i64 length) {
    if (handle <= 0 || length < 0 || (length != 0 && in_addr == 0) || !ensure_winsock()) {
        return HMJE_WINDOWS_ENOSYS;
    }
    if (length == 0) {
        return 0;
    }
    int amount = length > INT_MAX ? INT_MAX : (int)length;
    int written = send((SOCKET)(uintptr_t)(u64)handle,
                       (const char *)(uintptr_t)(u64)in_addr, amount, 0);
    if (written == SOCKET_ERROR) {
        int error = WSAGetLastError();
        if (error == WSAENOTCONN || error == WSAECONNRESET || error == WSAESHUTDOWN) {
            return -(i64)ERR_SOCKET_NOT_CONNECTED;
        }
        return HMJE_WINDOWS_ENOSYS;
    }
    return (i64)written;
}

static i64 windows_socket_recv(i64 handle, i64 out_addr, i64 length, i64 flags) {
    if (handle <= 0 || length < 0 || (length != 0 && out_addr == 0) ||
        (flags & ~SOCKET_RECV_NONBLOCK) != 0 || !ensure_winsock()) {
        return HMJE_WINDOWS_ENOSYS;
    }
    if (length == 0) {
        return 0;
    }
    int amount = length > INT_MAX ? INT_MAX : (int)length;
    if ((flags & SOCKET_RECV_NONBLOCK) != 0) {
        fd_set readable;
        FD_ZERO(&readable);
        FD_SET((SOCKET)(uintptr_t)(u64)handle, &readable);
        struct timeval no_wait;
        no_wait.tv_sec = 0;
        no_wait.tv_usec = 0;
        int selected = select(0, &readable, NULL, NULL, &no_wait);
        if (selected == SOCKET_ERROR) {
            return HMJE_WINDOWS_ENOSYS;
        }
        if (selected == 0) {
            return -(i64)ERR_SOCKET_WOULD_BLOCK;
        }
    }
    int received = recv((SOCKET)(uintptr_t)(u64)handle,
                        (char *)(uintptr_t)(u64)out_addr, amount, 0);
    if (received == SOCKET_ERROR) {
        int error = WSAGetLastError();
        if (error == WSAEWOULDBLOCK) {
            return -(i64)ERR_SOCKET_WOULD_BLOCK;
        }
        if (error == WSAENOTCONN || error == WSAECONNRESET || error == WSAESHUTDOWN) {
            return -(i64)ERR_SOCKET_NOT_CONNECTED;
        }
        return HMJE_WINDOWS_ENOSYS;
    }
    return (i64)received;
}

/* ---- SYS_SOCKET_LISTEN/ACCEPT, 비차단 송신, 비동기 준비 대기: 듣기(서버) 소켓 ---------- */
#include "windows_socket_server.inc"

static i64 windows_close_handle_or_socket(i64 handle) {
    if (handle == 0) {
        return -(i64)ERR_BAD_HANDLE;
    }
    if (ensure_winsock()) {
        SOCKET sock = (SOCKET)(uintptr_t)(u64)handle;
        int socket_type = 0;
        int socket_type_length = (int)sizeof(socket_type);
        if (getsockopt(sock, SOL_SOCKET, SO_TYPE, (char *)&socket_type, &socket_type_length) == 0) {
            return closesocket(sock) == 0 ? 0 : HMJE_WINDOWS_ENOSYS;
        }
    }
    return CloseHandle((HANDLE)(uintptr_t)(u64)handle)
        ? 0
        : win32_error_result(GetLastError());
}

static i64 windows_ui_clipboard(i64 operation, i64 address, i64 length) {
    if (operation == 2) return 3;
    if (operation == 0) {
        if (!OpenClipboard(NULL)) return -(i64)ERR_BUSY;
        HANDLE value = GetClipboardData(CF_UNICODETEXT);
        if (value == NULL) { CloseClipboard(); return 0; }
        const WCHAR *wide = (const WCHAR *)GlobalLock(value);
        if (wide == NULL) { CloseClipboard(); return -(i64)ERR_IO; }
        size_t wide_length = wcslen(wide);
        if (wide_length > INT_MAX) {
            GlobalUnlock(value);
            CloseClipboard();
            return -(i64)ERR_IO;
        }
        int bytes = WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, wide, (int)wide_length,
                                        NULL, 0, NULL, NULL);
        i64 result = bytes == 0 && wide_length != 0 ? -(i64)ERR_IO : (i64)bytes;
        if (result >= 0 && address != 0 && length >= result && result > 0) {
            int copied = WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, wide, (int)wide_length,
                                             (char *)(uintptr_t)(u64)address,
                                             (int)result, NULL, NULL);
            if (copied != (int)result) result = -(i64)ERR_IO;
        }
        GlobalUnlock(value);
        CloseClipboard();
        return result;
    }
    if (operation == 1) {
        if (length < 0 || length > INT_MAX || (address == 0 && length != 0)) return -(i64)ERR_BAD_ADDRESS;
        int wide_count = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
                                             (const char *)(uintptr_t)(u64)address,
                                             (int)length, NULL, 0);
        if (wide_count == 0 && length != 0) return -(i64)ERR_IO;
        SIZE_T bytes = ((SIZE_T)wide_count + 1u) * sizeof(WCHAR);
        HGLOBAL block = GlobalAlloc(GMEM_MOVEABLE, bytes);
        if (block == NULL) return -(i64)ERR_NO_MEMORY;
        WCHAR *wide = (WCHAR *)GlobalLock(block);
        if (wide == NULL) { GlobalFree(block); return -(i64)ERR_NO_MEMORY; }
        if (wide_count > 0)
            MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
                                (const char *)(uintptr_t)(u64)address,
                                (int)length, wide, wide_count);
        wide[wide_count] = L'\0';
        GlobalUnlock(block);
        if (!OpenClipboard(NULL)) { GlobalFree(block); return -(i64)ERR_BUSY; }
        if (!EmptyClipboard() || SetClipboardData(CF_UNICODETEXT, block) == NULL) {
            CloseClipboard(); GlobalFree(block); return -(i64)ERR_IO;
        }
        CloseClipboard(); /* ownership of block transferred to the system */
        return length;
    }
    return -(i64)ERR_BAD_ADDRESS;
}

#if HMJE_PLATFORM_TEST_BUILD
#include "../../tests/platform_contract/windows_legacy_primitives.inc"
#endif

static i64 hmje_windows_dispatch(i64 number, i64 a1, i64 a2, i64 a3, i64 a4, i64 a5, i64 a6) {
    (void)a5;
    (void)a6;
    switch (number) {
    case SYS_EXIT:
        hmje_host_stdout_flush();
        ExitProcess((UINT)a1);
    case SYS_WRITE: {
        if (a3 < 0) return 0;
        if (a1 != 2) return hmje_stdout_write((const unsigned char *)(uintptr_t)(u64)a2, (size_t)a3);
        hmje_host_stdout_flush();
        HANDLE out = GetStdHandle(STD_ERROR_HANDLE);
        DWORD written = 0;
        WriteFile(out, (LPCVOID)(uintptr_t)(u64)a2, (DWORD)a3, &written, NULL);
        return (i64)written;
    }
    case SYS_READ: {
        if (a1 == 0) hmje_host_stdout_flush();
        HANDLE input = a1 == 0 ? GetStdHandle(STD_INPUT_HANDLE) : (HANDLE)(uintptr_t)a1;
        DWORD read_bytes = 0;
        BOOL ok = ReadFile(input, (LPVOID)(uintptr_t)(u64)a2, (DWORD)a3, &read_bytes, NULL);
        return ok ? (i64)read_bytes : HMJE_WINDOWS_ENOSYS;
    }
    case SYS_SLEEP_MS:
        hmje_host_stdout_flush();
        /* 음수를 DWORD로 자르면 INFINITE(0xFFFFFFFF)나 수십 일이 된다. */
        if (a1 <= 0) return 0;
        Sleep(a1 >= (i64)INFINITE ? INFINITE - 1 : (DWORD)a1);
        return 0;
    case SYS_SLEEP_US:
        hmje_host_stdout_flush();
        if (a1 <= 0) return 0;
        Sleep(a1 / 1000 >= (i64)INFINITE - 1 ? INFINITE - 1 : (DWORD)((a1 + 999) / 1000));
        return 0;
    case SYS_ALLOC: {
        void *block = malloc((size_t)(u64)a1);
        return block == NULL ? 0 : (i64)(u64)(uintptr_t)block;
    }
    case SYS_FREE:
        free((void *)(uintptr_t)(u64)a1);
        return 0;
    case SYS_PROCESS_ID:
        return (i64)GetCurrentProcessId();
    case SYS_YIELD:
        SwitchToThread();
        return 0;
    case SYS_VM_RESERVE:
        return vm_reserve((u64)a1);
    case SYS_VM_RELEASE:
        return vm_release((u64)a1);
    case SYS_OBJECT_OPEN_GRAPH_WALK:
        return object_open_graph_walk(a1, a2);
    case SYS_CLOSE:
        return windows_close_handle_or_socket(a1);
    case SYS_OBJECT_STAT:
        return object_stat(a1, a2, a3);
    case SYS_OBJECT_READ_AT:
        return object_read_at(a1, a2, a3, a4, a5, a6);
    case SYS_OBJECT_WRITE_AT:
        return object_write_at(a1, a2, a3, a4, a5, a6);
    case SYS_OBJECT_SYNC:
        return object_sync(a1);
#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
    case SYS_FILE_OPEN:
        return file_open(a1, a2, a3);
#endif
#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
    case SYS_FILE_LIST:
        return file_list(a1, a2, a3);
#endif
    case SYS_SOCKET_CONNECT:
#if HMJE_PLATFORM_TEST_BUILD
        return windows_socket_connect(a1, a2, a3, a4);
#else
        return -ERR_NOT_SUPPORTED;
#endif
    case SYS_SOCKET_SEND:
        return a4 == 0 ? windows_socket_send(a1, a2, a3) : windows_socket_send_flags(a1, a2, a3, a4);
    case SYS_SOCKET_LISTEN:
        return windows_socket_listen(a1, a2, a3, a4, a5, a6);
    case SYS_SOCKET_ACCEPT:
        return windows_socket_accept(a1, a2);
    case SYS_SOCKET_RECV:
        return windows_socket_recv(a1, a2, a3, a4);
    case SYS_GPU_COMMAND:
        return hmje_windows_gpu_command(a1, a2, a3);
#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
    case SYS_FILE_LOCK:
        return file_lock(a1, a2, a3);
#endif
#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
    case SYS_FILE_UNLINK:
        return file_unlink(a1, a2, a3);
#endif
#if defined(HMJE_PLATFORM_LEGACY_FILE_TEST) && HMJE_PLATFORM_LEGACY_FILE_TEST
    case SYS_FILE_IDENTITY:
        return file_identity(a1, a2, a3);
#endif
    case SYS_FRAMEBUFFER_INFO:
        return hmje_windows_framebuffer_info(a1, a2);
    case SYS_FRAMEBUFFER_BLIT:
        return hmje_windows_framebuffer_blit(a1, a2, a3, a4, a5, a6);
    case SYS_FRAMEBUFFER_PRESENT:
        return hmje_windows_framebuffer_present(a1, a2);
    case SYS_INPUT_POLL:
        return hmje_windows_input_poll();
    case SYS_INPUT_POLL2:
        return hmje_windows_input_poll2(a1, a2);
    case SYS_UI_ACCESSIBILITY:
        return hmje_windows_ui_accessibility(a1, a2, a3);
    case SYS_UI_SYSTEM_THEME: {
        char override[16] = {0};
        DWORD length = GetEnvironmentVariableA("HMJE_SYSTEM_THEME", override, sizeof(override));
        if (length == 4 && strcmp(override, "dark") == 0) return 2;
        if (length == 5 && strcmp(override, "light") == 0) return 1;
        return hmje_windows_system_theme();
    }
    case SYS_TEXT_INPUT_CONTROL2:
        /* a1 = 2: where the UI drew the composition (IME window placement).
         * Secure native input (a1 = 1) is not implemented here. */
        if (a1 == 2) return hmje_windows_text_input_caret(a2, a3);
        return HMJE_WINDOWS_ENOSYS;
    case SYS_TEXT_INPUT_CONTROL:
        return hmje_windows_text_input_control(a1);
    case SYS_UI_WINDOW_CONFIG:
        return hmje_windows_ui_window_config(a1, a2, a3);
    case SYS_AUDIO_CAPTURE_OPEN:
        return windows_audio_open(a1, a2);
    case SYS_AUDIO_CAPTURE_READ:
        return windows_audio_read(a1, a2, a3, a4, a5);
    case SYS_AUDIO_CAPTURE_CONTROL:
        return windows_audio_control(a1, a2);
    case SYS_AUDIO_CAPTURE_PERMISSION:
        return windows_audio_permission(a1);
    case SYS_UI_CLIPBOARD:
        return windows_ui_clipboard(a1, a2, a3);
    case SYS_UI_WINDOW:
        return hmje_windows_ui_window(a1, a2, a3);
    case SYS_APP_OPEN_URL:
        return hmje_windows_app_open_url(a1, a2, a3);
    case SYS_UI_DRAG_DROP:
        return hmje_windows_ui_drag_drop(a1, a2, a3);
    default:
        return HMJE_WINDOWS_ENOSYS;
    }
}

/* ---- runtime/user/syscall.hmje가 요구하는 4개 심볼 (고정 계약) ----------------------- */

i64 hmje_arch_syscall0(i64 number) {
    return hmje_windows_dispatch(number, 0, 0, 0, 0, 0, 0);
}

i64 hmje_arch_syscall1(i64 number, i64 arg1) {
    return hmje_windows_dispatch(number, arg1, 0, 0, 0, 0, 0);
}

i64 hmje_arch_syscall3(i64 number, i64 arg1, i64 arg2, i64 arg3) {
    return hmje_windows_dispatch(number, arg1, arg2, arg3, 0, 0, 0);
}

i64 hmje_arch_syscall6(i64 number, i64 arg1, i64 arg2, i64 arg3, i64 arg4, i64 arg5, i64 arg6) {
    return hmje_windows_dispatch(number, arg1, arg2, arg3, arg4, arg5, arg6);
}

/* UTF-8 NFC hook for `문자열NFC정규화`. Paths from this host's pickers are
 * already composed, so the bytes pass through unchanged (macOS normalizes in
 * posix_host_shim.c). output=NULL queries the length. */
int64_t hmje_string_nfc_utf8(const uint8_t *input, uint64_t length,
                             uint8_t *output, uint64_t capacity) {
    if (!input) return -1;
    if (output && capacity >= length) memcpy(output, input, (size_t)length);
    return (int64_t)length;
}

/* Gesture record v1: this backend does not yet publish neutral gestures. */
int64_t hmje_plat_gesture_supported(void) { return 0; }
int64_t hmje_plat_gesture_poll(void *out, uint64_t length) {
    (void)out; (void)length;
    return -38;
}

/* Query through the linked L1 provider without making discovery select a GUI. */
uint64_t hmje_plat_clipboard_supported(void) {
    i64 bits = windows_ui_clipboard(2, 0, 0);
    return bits > 0 ? (uint64_t)bits : 0;
}

/* 알림 영역 11. 공급자의 강한 정의가 없으면 0이다. COFF는 weak 속성 대신 링커 대체 이름을 쓴다. */
uint64_t hmje_plat_notification_unsupported(void) { return 0; }
#if defined(_MSC_VER)
#pragma comment(linker, "/alternatename:hmje_plat_notification_supported=hmje_plat_notification_unsupported")
#else
__attribute__((weak)) uint64_t hmje_plat_notification_supported(void) { return 0; }
#endif

#include "socket_resolver.inc"
