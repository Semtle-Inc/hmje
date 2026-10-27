/* Windows toast notifications over the WinRT ABI, written as plain C.
 *
 * This file deliberately uses neither the C++ standard library nor C++/WinRT:
 * a C++ translation unit links msvcprt and makes every HmjeUI executable
 * import MSVCP140.dll (VC++ redistributable), so an app would not start on a
 * clean Windows install. Only kernel32/ole32/runtimeobject/shell32 are used. */
#define WIN32_LEAN_AND_MEAN
#define COBJMACROS
#include <windows.h>
#include <shobjidl.h>
#include <roapi.h>
#include <winstring.h>
#include <inspectable.h>
#include <windows.data.xml.dom.h>
#include <windows.ui.notifications.h>
#include <stdint.h>
#include <string.h>

void hmje_async_complete_u64(uint64_t token, int32_t status, uint64_t value);

typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotificationManagerStatics ToastStatics;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotificationManagerStatics2 ToastStatics2;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotificationHistory ToastHistory;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotifier ToastNotifier;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotificationFactory ToastFactory;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotification Toast;
typedef __x_ABI_CWindows_CUI_CNotifications_CIToastNotification2 Toast2;
typedef __x_ABI_CWindows_CData_CXml_CDom_CIXmlDocument XmlDocument;
typedef __x_ABI_CWindows_CData_CXml_CDom_CIXmlDocumentIO XmlDocumentIO;
typedef __FITypedEventHandler_2_Windows__CUI__CNotifications__CToastNotification_IInspectable ActivatedHandler;
typedef __FITypedEventHandler_2_Windows__CUI__CNotifications__CToastNotification_IInspectableVtbl ActivatedVtbl;

/* The SDK headers only declare the IIDs for C; no import library defines them.
 * Values are the MIDL_INTERFACE GUIDs from the Windows SDK 10.0.26100 headers. */
#define IID_DEF(name, a, b, c, d0, d1, d2, d3, d4, d5, d6, d7) \
    static const GUID name = { a, b, c, { d0, d1, d2, d3, d4, d5, d6, d7 } }
IID_DEF(kIidUnknown, 0x00000000, 0x0000, 0x0000, 0xC0, 0, 0, 0, 0, 0, 0, 0x46);
IID_DEF(kIidAgile, 0x94ea2b94, 0xe9cc, 0x49e0, 0xc0, 0xff, 0xee, 0x64, 0xca, 0x8f, 0x5b, 0x90);
IID_DEF(kIidStatics, 0x50ac103f, 0xd235, 0x4598, 0xbb, 0xef, 0x98, 0xfe, 0x4d, 0x1a, 0x3a, 0xd4);
IID_DEF(kIidStatics2, 0x7ab93c52, 0x0e48, 0x4750, 0xba, 0x9d, 0x1a, 0x41, 0x13, 0x98, 0x18, 0x47);
IID_DEF(kIidFactory, 0x04124b20, 0x82c6, 0x4229, 0xb1, 0x09, 0xfd, 0x9e, 0xd4, 0x66, 0x2b, 0x53);
IID_DEF(kIidToast2, 0x9dfb9fd1, 0x143a, 0x490e, 0x90, 0xbf, 0xb9, 0xfb, 0xa7, 0x13, 0x2d, 0xe7);
IID_DEF(kIidXmlDocument, 0xf7f3a506, 0x1e87, 0x42d6, 0xbc, 0xfb, 0xb8, 0xc8, 0x09, 0xfa, 0x54, 0x94);
IID_DEF(kIidXmlDocumentIO, 0x6cd0e74e, 0xee65, 0x4489, 0x9e, 0xbf, 0xca, 0x43, 0xe8, 0x7b, 0xa6, 0x37);
/* ITypedEventHandler<ToastNotification, IInspectable>: WinRT pinterface IID
 * (UUIDv5 of the signature), not a header constant. */
IID_DEF(kIidActivated, 0xab54de2d, 0x97d9, 0x5528, 0xb6, 0xad, 0x10, 0x5a, 0xfe, 0x15, 0x65, 0x30);

#define CLICK_CAPACITY 256
#define ID_BYTES_MAX 256
#define RETAINED_MAX 256

typedef struct { uint8_t length; char bytes[ID_BYTES_MAX - 1]; } ClickId;

static SRWLOCK clicks_lock = SRWLOCK_INIT;
static CONDITION_VARIABLE clicks_changed = CONDITION_VARIABLE_INIT;
static ClickId click_queue[CLICK_CAPACITY];
static unsigned click_head, click_count;
static Toast *retained[RETAINED_MAX];
static unsigned retained_count;
static int click_waiter_active;
static __declspec(thread) int runtime_ready;

static void *heap_alloc(size_t size) { return HeapAlloc(GetProcessHeap(), 0, size); }
static void heap_free(void *pointer) { if (pointer) HeapFree(GetProcessHeap(), 0, pointer); }

/* ---- click queue ---- */
static void click_push(const char *bytes, size_t length) {
    AcquireSRWLockExclusive(&clicks_lock);
    if (click_count >= CLICK_CAPACITY) {
        click_head = (click_head + 1) % CLICK_CAPACITY;
        click_count--;
    }
    ClickId *slot = &click_queue[(click_head + click_count) % CLICK_CAPACITY];
    slot->length = (uint8_t)length;
    memcpy(slot->bytes, bytes, length);
    click_count++;
    ReleaseSRWLockExclusive(&clicks_lock);
    WakeAllConditionVariable(&clicks_changed);
}

/* ---- Activated delegate: a hand-built COM object (one per toast) ---- */
typedef struct {
    ActivatedVtbl *lpVtbl;
    volatile LONG references;
    size_t length;
    char id[ID_BYTES_MAX - 1];
} Handler;

static HRESULT STDMETHODCALLTYPE handler_query(ActivatedHandler *self, REFIID iid, void **out) {
    if (!out) return E_POINTER;
    if (IsEqualGUID(iid, &kIidUnknown) || IsEqualGUID(iid, &kIidAgile) ||
        IsEqualGUID(iid, &kIidActivated)) {
        InterlockedIncrement(&((Handler *)self)->references);
        *out = self;
        return S_OK;
    }
    *out = NULL;
    return E_NOINTERFACE;
}
static ULONG STDMETHODCALLTYPE handler_add_ref(ActivatedHandler *self) {
    return (ULONG)InterlockedIncrement(&((Handler *)self)->references);
}
static ULONG STDMETHODCALLTYPE handler_release(ActivatedHandler *self) {
    LONG left = InterlockedDecrement(&((Handler *)self)->references);
    if (left == 0) heap_free(self);
    return (ULONG)left;
}
static HRESULT STDMETHODCALLTYPE handler_invoke(ActivatedHandler *self, Toast *sender,
    IInspectable *args) {
    Handler *handler = (Handler *)self;
    (void)sender; (void)args;
    click_push(handler->id, handler->length);
    return S_OK;
}
static ActivatedVtbl handler_vtable = {
    handler_query, handler_add_ref, handler_release, handler_invoke
};

/* ---- strings ---- */
static int app_id(WCHAR *output) {   /* output: at least 256 WCHARs */
    DWORD length = GetEnvironmentVariableW(L"HMJE_APP_USER_MODEL_ID", NULL, 0);
    if (length > 1 && length < 256) {
        DWORD copied = GetEnvironmentVariableW(L"HMJE_APP_USER_MODEL_ID", output, length);
        if (copied && copied < length) { output[copied] = 0; return 1; }
    }
    lstrcpyW(output, L"net.semtle.HunminIDE");
    return 1;
}
/* UTF-8 -> heap UTF-16 (NUL terminated). Returns 0 on invalid input. */
static int wide(const uint8_t *bytes, uint64_t length, WCHAR **result, int *count) {
    *result = NULL; *count = 0;
    if ((!bytes && length) || length > 131072) return 0;
    WCHAR *buffer;
    int chars = 0;
    if (length) {
        chars = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (const char *)bytes,
            (int)length, NULL, 0);
        if (chars <= 0) return 0;
    }
    buffer = (WCHAR *)heap_alloc(((size_t)chars + 1) * sizeof(WCHAR));
    if (!buffer) return 0;
    if (chars && MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (const char *)bytes,
        (int)length, buffer, chars) != chars) { heap_free(buffer); return 0; }
    buffer[chars] = 0;
    for (int i = 0; i < chars; i++) if (buffer[i] == 0) { heap_free(buffer); return 0; }
    *result = buffer; *count = chars;
    return 1;
}
static size_t escape_into(WCHAR *output, const WCHAR *value, int count) {
    size_t used = 0;
    for (int i = 0; i < count; i++) {
        WCHAR c = value[i];
        const WCHAR *text = NULL;
        switch (c) {
        case L'&': text = L"&amp;"; break;
        case L'<': text = L"&lt;"; break;
        case L'>': text = L"&gt;"; break;
        case L'"': text = L"&quot;"; break;
        case L'\'': text = L"&apos;"; break;
        default: if (c >= 32 || c == L'\n' || c == L'\t') output[used++] = c;
        }
        if (text) { size_t n = lstrlenW(text); memcpy(output + used, text, n * sizeof(WCHAR)); used += n; }
    }
    return used;
}
static size_t append(WCHAR *output, size_t used, const WCHAR *text) {
    size_t n = lstrlenW(text);
    memcpy(output + used, text, n * sizeof(WCHAR));
    return used + n;
}

static HRESULT prepare_runtime(const WCHAR *id) {
    if (!runtime_ready) {
        HRESULT result = RoInitialize(RO_INIT_MULTITHREADED);
        if (FAILED(result) && result != RPC_E_CHANGED_MODE) return result;
        runtime_ready = 1;
    }
    return SetCurrentProcessExplicitAppUserModelID(id);
}
static HRESULT activation_factory(const WCHAR *name, REFIID iid, void **factory) {
    HSTRING_HEADER header;
    HSTRING string;
    HRESULT result = WindowsCreateStringReference(name, (UINT32)lstrlenW(name), &header, &string);
    if (FAILED(result)) return result;
    return RoGetActivationFactory(string, iid, factory);
}
static HRESULT create_notifier(const WCHAR *id, ToastNotifier **notifier) {
    ToastStatics *statics = NULL;
    HSTRING_HEADER header;
    HSTRING string;
    HRESULT result = activation_factory(L"Windows.UI.Notifications.ToastNotificationManager",
        &kIidStatics, (void **)&statics);
    if (FAILED(result)) return result;
    result = WindowsCreateStringReference(id, (UINT32)lstrlenW(id), &header, &string);
    if (SUCCEEDED(result))
        result = statics->lpVtbl->CreateToastNotifierWithId(statics, string, notifier);
    statics->lpVtbl->Release(statics);
    return result;
}

/* 알림 영역 11 비트: 1 게시, 2 권한 요청(현재 설정 읽기), 4 클릭 사건, 8 같은 식별자로 교체. */
uint64_t hmje_plat_notification_supported(void) { return 15; }

void hmje_ui_notification_request_async(uint64_t token) {
    WCHAR id[256];
    ToastNotifier *notifier = NULL;
    __x_ABI_CWindows_CUI_CNotifications_CNotificationSetting setting = 0;
    app_id(id);
    HRESULT result = prepare_runtime(id);
    if (SUCCEEDED(result)) result = create_notifier(id, &notifier);
    if (SUCCEEDED(result)) result = notifier->lpVtbl->get_Setting(notifier, &setting);
    if (notifier) notifier->lpVtbl->Release(notifier);
    if (SUCCEEDED(result)) {
        hmje_async_complete_u64(token, 0, setting == NotificationSetting_Enabled ? 1 : 0);
    } else if (result == HRESULT_FROM_WIN32(ERROR_NOT_FOUND)) {
        /* Classic unpackaged apps may post a toast even when Settings() has
         * no per-app entry yet (ERROR_NOT_FOUND). Show() reports real failures. */
        hmje_async_complete_u64(token, 0, 1);
    } else {
        hmje_async_complete_u64(token, 5, 0);
    }
}

static HRESULT post_toast(const WCHAR *id, const WCHAR *tag, const WCHAR *payload,
    const char *captured, size_t captured_length) {
    HSTRING_HEADER header_a, header_b, header_c;
    HSTRING string_a, string_b, string_c;
    IInspectable *instance = NULL;
    XmlDocument *document = NULL;
    XmlDocumentIO *document_io = NULL;
    ToastFactory *factory = NULL;
    Toast *toast = NULL;
    Toast2 *toast2 = NULL;
    Handler *handler = NULL;
    ToastNotifier *notifier = NULL;
    ToastStatics2 *statics2 = NULL;
    ToastHistory *history = NULL;
    EventRegistrationToken registration;
    HRESULT result;

    /* XmlDocument */
    result = WindowsCreateStringReference(L"Windows.Data.Xml.Dom.XmlDocument",
        (UINT32)lstrlenW(L"Windows.Data.Xml.Dom.XmlDocument"), &header_a, &string_a);
    if (FAILED(result)) goto done;
    result = RoActivateInstance(string_a, &instance);
    if (FAILED(result)) goto done;
    result = instance->lpVtbl->QueryInterface(instance, &kIidXmlDocumentIO, (void **)&document_io);
    if (FAILED(result)) goto done;
    result = instance->lpVtbl->QueryInterface(instance, &kIidXmlDocument, (void **)&document);
    if (FAILED(result)) goto done;
    result = WindowsCreateStringReference(payload, (UINT32)lstrlenW(payload), &header_b, &string_b);
    if (FAILED(result)) goto done;
    result = document_io->lpVtbl->LoadXml(document_io, string_b);
    if (FAILED(result)) goto done;

    /* ToastNotification (tag/group let a later post replace this one) */
    result = activation_factory(L"Windows.UI.Notifications.ToastNotification",
        &kIidFactory, (void **)&factory);
    if (FAILED(result)) goto done;
    result = factory->lpVtbl->CreateToastNotification(factory, document, &toast);
    if (FAILED(result)) goto done;
    result = toast->lpVtbl->QueryInterface(toast, &kIidToast2, (void **)&toast2);
    if (FAILED(result)) goto done;
    result = WindowsCreateStringReference(tag, (UINT32)lstrlenW(tag), &header_c, &string_c);
    if (FAILED(result)) goto done;
    result = toast2->lpVtbl->put_Tag(toast2, string_c);
    if (FAILED(result)) goto done;
    result = WindowsCreateStringReference(L"hmje", 4, &header_a, &string_a);
    if (FAILED(result)) goto done;
    result = toast2->lpVtbl->put_Group(toast2, string_a);
    if (FAILED(result)) goto done;

    handler = (Handler *)heap_alloc(sizeof(Handler));
    if (!handler) { result = E_OUTOFMEMORY; goto done; }
    handler->lpVtbl = &handler_vtable;
    handler->references = 1;
    handler->length = captured_length;
    memcpy(handler->id, captured, captured_length);
    result = toast->lpVtbl->add_Activated(toast, (ActivatedHandler *)handler, &registration);
    if (FAILED(result)) goto done;

    result = create_notifier(id, &notifier);
    if (FAILED(result)) goto done;
    result = activation_factory(L"Windows.UI.Notifications.ToastNotificationManager",
        &kIidStatics2, (void **)&statics2);
    if (FAILED(result)) goto done;
    result = statics2->lpVtbl->get_History(statics2, &history);
    if (FAILED(result)) goto done;
    {
        HSTRING_HEADER header_id;
        HSTRING string_id;
        result = WindowsCreateStringReference(id, (UINT32)lstrlenW(id), &header_id, &string_id);
        if (FAILED(result)) goto done;
        result = history->lpVtbl->RemoveGroupedTagWithId(history, string_c, string_a, string_id);
        if (FAILED(result)) goto done;
    }
    result = notifier->lpVtbl->Show(notifier, toast);
    if (FAILED(result)) goto done;

    /* Keep the toast alive so its Activated handler can still fire. */
    toast->lpVtbl->AddRef(toast);
    AcquireSRWLockExclusive(&clicks_lock);
    if (retained_count >= RETAINED_MAX) {
        Toast *oldest = retained[0];
        memmove(retained, retained + 1, (RETAINED_MAX - 1) * sizeof(retained[0]));
        retained_count--;
        ReleaseSRWLockExclusive(&clicks_lock);
        oldest->lpVtbl->Release(oldest);
        AcquireSRWLockExclusive(&clicks_lock);
    }
    retained[retained_count++] = toast;
    ReleaseSRWLockExclusive(&clicks_lock);
    result = S_OK;
done:
    if (history) history->lpVtbl->Release(history);
    if (statics2) statics2->lpVtbl->Release(statics2);
    if (notifier) notifier->lpVtbl->Release(notifier);
    if (handler) handler->lpVtbl->Release((ActivatedHandler *)handler);
    if (toast2) toast2->lpVtbl->Release(toast2);
    if (toast) toast->lpVtbl->Release(toast);
    if (factory) factory->lpVtbl->Release(factory);
    if (document) document->lpVtbl->Release(document);
    if (document_io) document_io->lpVtbl->Release(document_io);
    if (instance) instance->lpVtbl->Release(instance);
    return result;
}

void hmje_ui_notification_post_async(const uint8_t *title, uint64_t title_length,
    const uint8_t *body, uint64_t body_length, const uint8_t *identifier,
    uint64_t identifier_length, uint64_t token) {
    WCHAR *title_text = NULL, *body_text = NULL, *id_text = NULL, *payload = NULL;
    int title_chars, body_chars, id_chars;
    WCHAR app[256];
    int32_t status = 5;
    if (!wide(title, title_length, &title_text, &title_chars) ||
        !wide(body, body_length, &body_text, &body_chars) ||
        !wide(identifier, identifier_length, &id_text, &id_chars) ||
        id_chars == 0 || id_chars > 64) {
        status = 22;
        goto done;
    }
    app_id(app);
    if (FAILED(prepare_runtime(app))) goto done;
    /* The legacy text template invokes ToastNotification::Activated for a
     * running unpackaged desktop app without a COM toast activator. */
    payload = (WCHAR *)heap_alloc((6 * ((size_t)title_chars + body_chars) + 256) * sizeof(WCHAR));
    if (!payload) goto done;
    {
        size_t used = append(payload, 0,
            L"<toast><visual><binding template=\"ToastText02\"><text id=\"1\">");
        used += escape_into(payload + used, title_text, title_chars);
        used = append(payload, used, L"</text><text id=\"2\">");
        used += escape_into(payload + used, body_text, body_chars);
        used = append(payload, used, L"</text></binding></visual></toast>");
        payload[used] = 0;
    }
    if (SUCCEEDED(post_toast(app, id_text, payload, (const char *)identifier,
        (size_t)identifier_length))) status = 0;
done:
    heap_free(title_text); heap_free(body_text); heap_free(id_text); heap_free(payload);
    hmje_async_complete_u64(token, status, status == 0 ? 1 : 0);
}

int64_t hmje_ui_notification_click_next(uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!output || !written || !capacity) return -22;
    AcquireSRWLockExclusive(&clicks_lock);
    if (click_count == 0) { ReleaseSRWLockExclusive(&clicks_lock); return 0; }
    ClickId *front = &click_queue[click_head];
    if (front->length > capacity) { ReleaseSRWLockExclusive(&clicks_lock); return -34; }
    *written = front->length;
    memcpy(output, front->bytes, front->length);
    click_head = (click_head + 1) % CLICK_CAPACITY;
    click_count--;
    ReleaseSRWLockExclusive(&clicks_lock);
    return 1;
}

static DWORD WINAPI click_waiter(LPVOID argument) {
    uint64_t token = *(uint64_t *)argument;
    heap_free(argument);
    AcquireSRWLockExclusive(&clicks_lock);
    while (click_count == 0)
        SleepConditionVariableSRW(&clicks_changed, &clicks_lock, INFINITE, 0);
    click_waiter_active = 0;
    ReleaseSRWLockExclusive(&clicks_lock);
    hmje_async_complete_u64(token, 0, 1);
    return 0;
}

void hmje_ui_notification_click_wait_async(uint64_t token) {
    int busy;
    AcquireSRWLockExclusive(&clicks_lock);
    busy = click_waiter_active;
    if (!busy) click_waiter_active = 1;
    ReleaseSRWLockExclusive(&clicks_lock);
    if (busy) { hmje_async_complete_u64(token, 16, 0); return; }
    uint64_t *argument = (uint64_t *)heap_alloc(sizeof(uint64_t));
    HANDLE thread = NULL;
    if (argument) {
        *argument = token;
        thread = CreateThread(NULL, 0, click_waiter, argument, 0, NULL);
        if (!thread) heap_free(argument);
    }
    if (thread) { CloseHandle(thread); return; }
    AcquireSRWLockExclusive(&clicks_lock);
    click_waiter_active = 0;
    ReleaseSRWLockExclusive(&clicks_lock);
    hmje_async_complete_u64(token, 12, 0);
}

int64_t hmje_ui_notification_badge(int64_t number) {
    (void)number; return -38; /* 앱 아이콘 배지는 구현하지 않는다: 정규 미지원 번호 */
}
