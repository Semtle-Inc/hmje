#include <stddef.h>
extern void hmje_plat_resolver_set_cancel_token(uint64_t token);
/* Resolver/connect runs HMJE on a private worker. Only copied POD crosses
 * threads; completion owns a newly connected socket, including cancellation. */
typedef struct {
    uint64_t host_length, port, timeout_ms, token;
    int64_t (*run)(void);
    char host[256];
} hmje_network_connect_request;
_Static_assert(offsetof(hmje_network_connect_request, host) == 40, "HMJE connect POD layout");
#ifdef _WIN32
static __declspec(thread) hmje_network_connect_request *hmje_network_connect_context;
#else
static _Thread_local hmje_network_connect_request *hmje_network_connect_context;
#endif
uint64_t hmje_network_connect_current(void) {
    return (uint64_t)(uintptr_t)hmje_network_connect_context;
}
static void hmje_network_close_owned_socket(uint64_t value) {
#ifdef _WIN32
    closesocket((SOCKET)(uintptr_t)value);
#else
    close((int)value);
#endif
}
#ifdef _WIN32
static unsigned __stdcall hmje_network_connect_worker(void *opaque) {
#else
static void *hmje_network_connect_worker(void *opaque) {
#endif
    hmje_network_connect_request *request = opaque;
    hmje_network_connect_context = request;
    hmje_plat_resolver_set_cancel_token(request->token);
    int64_t result = request->run();
    hmje_plat_resolver_set_cancel_token(0);
    hmje_network_connect_context = NULL;
    if (result <= 0) hmje_async_complete_u64(request->token, (int)-result, 0);
    else hmje_async_complete_owned_u64(request->token, 0, (uint64_t)result,
                                       hmje_network_close_owned_socket);
    free(request);
    return 0;
}
void hmje_network_connect_async(uint64_t run, uint64_t host, uint64_t length,
                                uint64_t port, uint64_t timeout, uint64_t token) {
    /* Memory safety at the FFI boundary; semantic validation is HMJE. */
    if (!run || !host || !length || length >= 256) {
        hmje_async_complete_u64(token, ERR_INVALID_ARGUMENT, 0);
        return;
    }
    hmje_network_connect_request *request = malloc(sizeof(*request));
    if (!request) { hmje_async_complete_u64(token, ERR_NO_MEMORY, 0); return; }
    request->host_length = length; request->port = port;
    request->timeout_ms = timeout; request->token = token;
    request->run = (int64_t (*)(void))(uintptr_t)run;
    memcpy(request->host, (void *)(uintptr_t)host, (size_t)length);
    request->host[length] = 0;
#ifdef _WIN32
    uintptr_t worker = _beginthreadex(NULL, 0, hmje_network_connect_worker, request, 0, NULL);
    if (worker) { CloseHandle((HANDLE)worker); return; }
#else
    pthread_t worker;
    if (pthread_create(&worker, NULL, hmje_network_connect_worker, request) == 0) {
        pthread_detach(worker); return;
    }
#endif
    free(request);
    hmje_async_complete_u64(token, ERR_IO, 0);
}
