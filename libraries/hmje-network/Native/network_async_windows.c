#define WIN32_LEAN_AND_MEAN
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <process.h>
#include <errno.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "async_host_runtime.h"

#include "hmje_platform_contract.h"

#include "network_decrypt_worker.h"

int64_t hmje_network_trace_stage(uint64_t stage, uint64_t a, uint64_t b, uint64_t c) {
    /* Win32 distinguishes an empty variable from an absent one without CRT
     * getenv's deprecation or an allocation on every trace call. */
    SetLastError(ERROR_SUCCESS);
    DWORD trace_length = GetEnvironmentVariableA("HMJE_NETWORK_TRACE", NULL, 0);
    if (trace_length != 0 || GetLastError() != ERROR_ENVVAR_NOT_FOUND) {
        fprintf(stderr, "[network] h2 stage=%llu a=%llu b=%llu c=%llu\n",
                (unsigned long long)stage, (unsigned long long)a,
                (unsigned long long)b, (unsigned long long)c);
        fflush(stderr);
    }
    return 0;
}

int64_t hmje_network_socket_shutdown(int64_t handle) {
    if (handle <= 0) return -ERR_BAD_FD;
    if (shutdown((SOCKET)(uintptr_t)handle, SD_BOTH) != 0) {
        int error = WSAGetLastError();
        if (error == WSAENOTSOCK) return -ERR_BAD_FD;
        if (error == WSAENOTCONN) return -ERR_SOCKET_NOT_CONNECTED;
        if (error == WSAEINVAL) return -ERR_INVALID_ARGUMENT;
        return -ERR_IO;
    }
    return 0;
}

#include "network_connect_worker.h"
