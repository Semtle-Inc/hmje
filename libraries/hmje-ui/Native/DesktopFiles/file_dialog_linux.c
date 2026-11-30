#define _GNU_SOURCE
#include "file_dialog.h"
#include "file_dialog_pending.c"
#include <dlfcn.h>
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/wait.h>
#include <unistd.h>

/* The portal libraries are loaded at runtime, so GUI apps need no GLib
 * development headers or link flags. These are the public GIO/GLib ABI. */
typedef void GVariant;
typedef void GDBusConnection;
typedef void GError;
/* Internal picker kinds. The public hmje_ui_choose_file action 3 is KIND_OPEN_MANY;
 * folders have no public action number (hmje_ui_choose_folder). */
enum { KIND_OPEN = 1, KIND_SAVE = 2, KIND_FOLDER = 3, KIND_OPEN_MANY = 4 };
/* A result is a malloc'd buffer of NUL-separated items (no trailing NUL). */
typedef struct {
    char *data;
    size_t length;
} Joined;
typedef struct {
    int finished;
    unsigned response;
    Joined uris;
} PortalResult;

static int joined_append(Joined *joined, const char *item, size_t length) {
    size_t extra = length + (joined->length ? 1 : 0);
    char *grown = realloc(joined->data, joined->length + extra);
    if (!grown) return 0;
    joined->data = grown;
    if (joined->length) joined->data[joined->length++] = 0;
    memcpy(joined->data + joined->length, item, length);
    joined->length += length;
    return 1;
}

static struct {
    void *gio, *glib;
    GDBusConnection *(*bus_get_sync)(int, void *, GError **);
    const char *(*get_unique_name)(GDBusConnection *);
    unsigned (*signal_subscribe)(GDBusConnection *, const char *, const char *,
                                  const char *, const char *, const char *, int,
                                  void *, void *, void *);
    void (*signal_unsubscribe)(GDBusConnection *, unsigned);
    GVariant *(*call_sync)(GDBusConnection *, const char *, const char *,
                            const char *, const char *, GVariant *, const void *,
                            int, int, void *, GError **);
    GVariant *(*variant_new_parsed)(const char *, ...);
    void (*variant_get)(GVariant *, const char *, ...);
    int (*variant_lookup)(GVariant *, const char *, const char *, ...);
    void (*variant_unref)(GVariant *);
    int (*main_context_iteration)(void *, int);
    unsigned (*timeout_add_seconds)(unsigned, int (*)(void *), void *);
    int (*source_remove)(unsigned);
    char *(*filename_from_uri)(const char *, char **, GError **);
    void (*free)(void *);
    void (*strfreev)(char **);
    void (*error_free)(GError *);
    void (*object_unref)(void *);
} api;
static int api_ready;
static unsigned request_sequence;

static int load_portal(void) {
    if (api_ready) return api_ready > 0;
    api_ready = -1;
    api.gio = dlopen("libgio-2.0.so.0", RTLD_LAZY | RTLD_LOCAL);
    api.glib = dlopen("libglib-2.0.so.0", RTLD_LAZY | RTLD_LOCAL);
    if (!api.gio || !api.glib) return 0;
#define LOAD(field, library, symbol) do { \
    *(void **)(&api.field) = dlsym(api.library, symbol); \
    if (!api.field) return 0; \
} while (0)
    LOAD(bus_get_sync, gio, "g_bus_get_sync");
    LOAD(get_unique_name, gio, "g_dbus_connection_get_unique_name");
    LOAD(signal_subscribe, gio, "g_dbus_connection_signal_subscribe");
    LOAD(signal_unsubscribe, gio, "g_dbus_connection_signal_unsubscribe");
    LOAD(call_sync, gio, "g_dbus_connection_call_sync");
    LOAD(filename_from_uri, gio, "g_filename_from_uri");
    LOAD(object_unref, gio, "g_object_unref");
    LOAD(variant_new_parsed, glib, "g_variant_new_parsed");
    LOAD(variant_get, glib, "g_variant_get");
    LOAD(variant_lookup, glib, "g_variant_lookup");
    LOAD(variant_unref, glib, "g_variant_unref");
    LOAD(main_context_iteration, glib, "g_main_context_iteration");
    LOAD(timeout_add_seconds, glib, "g_timeout_add_seconds");
    LOAD(source_remove, glib, "g_source_remove");
    LOAD(free, glib, "g_free");
    LOAD(strfreev, glib, "g_strfreev");
    LOAD(error_free, glib, "g_error_free");
#undef LOAD
    api_ready = 1;
    return 1;
}

static int timeout_request(void *data) {
    ((PortalResult *)data)->finished = 2;
    return 0;
}

static void response_signal(GDBusConnection *connection, const char *sender,
                            const char *path, const char *interface_name,
                            const char *signal_name, GVariant *parameters,
                            void *user_data) {
    (void)connection; (void)sender; (void)path;
    (void)interface_name; (void)signal_name;
    PortalResult *result = user_data;
    GVariant *options = NULL;
    api.variant_get(parameters, "(u@a{sv})", &result->response, &options);
    if (result->response == 0) {
        char **uris = NULL;
        if (api.variant_lookup(options, "uris", "^as", &uris) && uris)
            for (size_t i = 0; uris[i]; ++i)
                if (!joined_append(&result->uris, uris[i], strlen(uris[i]))) {
                    free(result->uris.data);
                    result->uris.data = NULL;
                    result->uris.length = 0;
                    break;
                }
        if (uris) api.strfreev(uris);
    }
    api.variant_unref(options);
    result->finished = 1;
}

/* Returns -4 if the portal cannot be reached, to allow the fallback. */
static int portal_choose(int64_t action, Joined *paths) {
    if (!load_portal()) return -4;
    GError *error = NULL;
    GDBusConnection *connection = api.bus_get_sync(2, NULL, &error);
    if (!connection) {
        if (error) api.error_free(error);
        return -4;
    }
    const char *unique = api.get_unique_name(connection);
    if (!unique) { api.object_unref(connection); return -4; }
    char sender[128], request_path[256], parameter[256];
    size_t n = strlen(unique);
    if (n >= sizeof(sender)) { api.object_unref(connection); return -4; }
    for (size_t i = 1; i < n; ++i)
        sender[i - 1] = unique[i] == '.' ? '_' : unique[i];
    sender[n - 1] = 0;
    char token[64];
    snprintf(token, sizeof(token), "hmje_%ld_%ld_%u", (long)getpid(),
             (long)action, ++request_sequence);
    snprintf(request_path, sizeof(request_path),
             "/org/freedesktop/portal/desktop/request/%s/%s", sender, token);
    snprintf(parameter, sizeof(parameter),
             "('', '%s', {'handle_token': <'%s'>%s})",
             action == KIND_OPEN || action == KIND_OPEN_MANY ? "Open File" :
             action == KIND_FOLDER ? "Open Folder" : "Save File",
             token, action == KIND_FOLDER ? ", 'directory': <true>" :
                    action == KIND_OPEN_MANY ? ", 'multiple': <true>" : "");
    PortalResult result = {0, 0, {NULL, 0}};
    unsigned subscription = api.signal_subscribe(connection,
        "org.freedesktop.portal.Desktop", "org.freedesktop.portal.Request",
        "Response", request_path, NULL, 0, (void *)response_signal, &result, NULL);
    GVariant *reply = api.call_sync(connection, "org.freedesktop.portal.Desktop",
        "/org/freedesktop/portal/desktop", "org.freedesktop.portal.FileChooser",
        action == KIND_SAVE ? "SaveFile" : "OpenFile",
        api.variant_new_parsed(parameter), NULL, 0, 10000, NULL, &error);
    int status = -4;
    if (reply) {
        unsigned timer = api.timeout_add_seconds(300, timeout_request, &result);
        while (!result.finished) api.main_context_iteration(NULL, 1);
        if (timer && result.finished == 1) api.source_remove(timer);
        status = result.uris.data ? 1 : (result.response == 1 ? 0 : -2);
        if (result.uris.data) {
            /* Single pickers take the first URI only; several keep them all. */
            const char *item = result.uris.data, *end = result.uris.data + result.uris.length;
            while (item < end && status == 1) {
                size_t item_length = strnlen(item, (size_t)(end - item));
                char *uri = strndup(item, item_length);
                char *decoded = uri ? api.filename_from_uri(uri, NULL, NULL) : NULL;
                free(uri);
                if (!decoded || !*decoded ||
                    !joined_append(paths, decoded, strlen(decoded))) status = -2;
                if (decoded) api.free(decoded);
                if (action != KIND_OPEN_MANY) break;
                item += item_length + 1;
            }
            free(result.uris.data);
            if (status != 1) { free(paths->data); paths->data = NULL; paths->length = 0; }
        }
        api.variant_unref(reply);
    }
    if (error) api.error_free(error);
    api.signal_unsubscribe(connection, subscription);
    api.object_unref(connection);
    return status;
}

static int zenity_available(void) {
    const char *env = getenv("PATH");
    if (!env) return 0;
    char *paths = strdup(env), *save = NULL;
    if (!paths) return 0;
    int found = 0;
    for (char *part = strtok_r(paths, ":", &save); part;
         part = strtok_r(NULL, ":", &save)) {
        char candidate[4096];
        if (snprintf(candidate, sizeof(candidate), "%s/zenity", part) < (int)sizeof(candidate)
            && access(candidate, X_OK) == 0) { found = 1; break; }
    }
    free(paths);
    return found;
}

static int zenity_choose(int64_t action, const char *initial, const char *prompt, Joined *paths) {
    if (!zenity_available()) return -2;
    int pipefd[2];
    if (pipe(pipefd) != 0) return -2;
    pid_t pid = fork();
    if (pid < 0) { close(pipefd[0]); close(pipefd[1]); return -2; }
    if (pid == 0) {
        close(pipefd[0]);
        dup2(pipefd[1], STDOUT_FILENO);
        close(pipefd[1]);
        const char *args[12] = {"zenity", "--file-selection", NULL};
        int next = 2;
        if (action == KIND_SAVE) args[next++] = "--save";
        if (action == KIND_FOLDER) args[next++] = "--directory";
        if (action == KIND_OPEN_MANY) { args[next++] = "--multiple"; args[next++] = "--separator=\n"; }
        if (initial && *initial) { args[next++] = "--filename"; args[next++] = initial; }
        if (prompt && *prompt) { args[next++] = "--ok-label"; args[next++] = prompt; }
        args[next] = NULL;
        execvp("zenity", (char *const *)args);
        _exit(127);
    }
    close(pipefd[1]);
    /* The output is not bounded: grow until EOF. */
    char *buffer = NULL;
    size_t used = 0, room = 0;
    int failed = 0;
    for (;;) {
        if (used == room) {
            size_t bigger = room ? room * 2 : 8192;
            char *grown = realloc(buffer, bigger);
            if (!grown) { failed = 1; break; }
            buffer = grown;
            room = bigger;
        }
        ssize_t got = read(pipefd[0], buffer + used, room - used);
        if (got < 0 && errno == EINTR) continue;
        if (got <= 0) break;
        used += (size_t)got;
    }
    close(pipefd[0]);
    int wait_status = 0;
    if (waitpid(pid, &wait_status, 0) != pid || !WIFEXITED(wait_status) || failed) { free(buffer); return -2; }
    if (WEXITSTATUS(wait_status) == 1) { free(buffer); return 0; }
    if (WEXITSTATUS(wait_status) != 0 || !used) { free(buffer); return -2; }
    if (buffer[used - 1] == '\n') --used;
    int status = used ? 1 : -2;
    /* Multiple paths come back separated by newlines (a path that itself
     * contains a newline cannot be told apart; the portal route has no such limit). */
    size_t start = 0;
    while (status == 1 && start < used) {
        size_t stop = start;
        if (action == KIND_OPEN_MANY) while (stop < used && buffer[stop] != '\n') ++stop;
        else stop = used;
        if (stop == start || buffer[start] != '/' || memchr(buffer + start, 0, stop - start) ||
            !joined_append(paths, buffer + start, stop - start)) status = -2;
        start = stop + 1;
    }
    free(buffer);
    if (status != 1) { free(paths->data); paths->data = NULL; paths->length = 0; }
    return status;
}

int64_t hmje_ui_file_dialog_supported(void) {
    if (zenity_available()) return 1;
    if (!getenv("DBUS_SESSION_BUS_ADDRESS") || !load_portal()) return 0;
    GError *error = NULL;
    GDBusConnection *connection = api.bus_get_sync(2, NULL, &error);
    if (!connection) {
        if (error) api.error_free(error);
        return 0;
    }
    GVariant *reply = api.call_sync(connection, "org.freedesktop.DBus",
        "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner",
        api.variant_new_parsed("('org.freedesktop.portal.Desktop',)"),
        NULL, 0, 3000, NULL, &error);
    int available = 0;
    if (reply) {
        api.variant_get(reply, "(b)", &available);
        api.variant_unref(reply);
    }
    if (error) api.error_free(error);
    api.object_unref(connection);
    return available;
}

/* Delivers the joined paths (see file_dialog.h) and frees them. */
static int64_t deliver_joined(Joined *paths, uint8_t *output, uint64_t capacity, uint64_t *written) {
    int64_t status = hmje_ui_pending_deliver((const uint8_t *)paths->data, paths->length,
                                             output, capacity, written);
    free(paths->data);
    paths->data = NULL;
    paths->length = 0;
    return status;
}

int64_t hmje_ui_choose_file(int64_t action, uint8_t *output,
                            uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (action != 1 && action != 2 && action != 3)) return -1;
    hmje_ui_pending_clear();
    int kind = action == 3 ? KIND_OPEN_MANY : (int)action;
    Joined paths = {NULL, 0};
    int status = portal_choose(kind, &paths);
    if (status == -4) status = zenity_choose(kind, NULL, NULL, &paths);
    if (status != 1) return status;
    return deliver_joined(&paths, output, capacity, written);
}

int64_t hmje_ui_choose_folder(const uint8_t *initial, uint64_t initial_length,
                              const uint8_t *prompt, uint64_t prompt_length,
                              uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (initial_length && !initial) ||
        (prompt_length && !prompt) ||
        (initial_length && initial[0] != '/') ||
        (initial_length && memchr(initial, 0, initial_length)) ||
        (prompt_length && memchr(prompt, 0, prompt_length))) return -1;
    hmje_ui_pending_clear();
    char *initial_text = initial_length ? strndup((const char *)initial, (size_t)initial_length) : NULL;
    char *prompt_text = prompt_length ? strndup((const char *)prompt, (size_t)prompt_length) : NULL;
    if ((initial_length && !initial_text) || (prompt_length && !prompt_text)) {
        free(initial_text); free(prompt_text); return -2;
    }
    Joined paths = {NULL, 0};
    int status = (initial_length || prompt_length) ? -4 : portal_choose(KIND_FOLDER, &paths);
    if (status == -4) status = zenity_choose(KIND_FOLDER, initial_text, prompt_text, &paths);
    free(initial_text);
    free(prompt_text);
    if (status != 1) return status;
    return deliver_joined(&paths, output, capacity, written);
}

#include "file_dialog_async_stub.c"
