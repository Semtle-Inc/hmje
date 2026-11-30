#include <X11/cursorfont.h>
/* Linux desktop host. X11 is also available through Xwayland on Wayland desktops.
 * The HMJE CPU command interpreter writes canonical XRGB8888 pixels here. */
#define _GNU_SOURCE
#define _POSIX_C_SOURCE 200809L
#include <X11/Xlib.h>
#include <X11/XKBlib.h>
#include <X11/Xatom.h>
#include <X11/keysym.h>
#include <X11/Xutil.h>
#include <X11/Xresource.h>
#include <stdint.h>
#include "device_scale.h"
#include <stdlib.h>
#include <string.h>
#include <stdio.h>
#include <locale.h>
#include <time.h>
#include <wchar.h>
#include <sys/socket.h>
#include <sys/un.h>
#include <unistd.h>
#include <fcntl.h>
#include <errno.h>
#include <strings.h>
#include <stddef.h>
#include <limits.h>
#include <dlfcn.h>
#include <arpa/inet.h>
#include "pointer_input.h"
#include "text_input_control.h"
#include "posix_host_ime_policy.h"

typedef int64_t i64;
typedef uint64_t u64;
#include "window_persist.h"
#include "window_core.h"
#include "window_close_reason.h"
typedef struct DropRecord {
    struct DropRecord *next;
    size_t length;
    unsigned char bytes[];
} DropRecord;
#define KIND(n) ((u64)(n) << 56)
#define ENOSYS_ (-38LL)
i64 hmje_posix_ui_window(i64 operation, i64 a, i64 b);
static Display *display;
/* Integer surface scale, fixed for the process (see x11_pick_scale). Windows and
 * the surface are in X pixels (= physical pixels); this is what HmjeUI divides by. */
static u64 host_scale = 1;
static u64 host_scale_fixed = 65536;
static Atom wm_delete;
static u64 pending_activation_id;
static XIM xim;
#include "accessibility_snapshot.h"

typedef struct XWindowState {
    struct XWindowState *next;
    AxSnapshot *ax_snapshot;
    AxQueue ax_queue;
    u64 close_reason;
    u64 id;
    Window w_window;
    Cursor pointer_shape;
    i64 pointer_shape_kind;
    GC w_gc;
    Pixmap w_backing;
    unsigned w_backing_width, w_backing_height;
    XIC w_xic;
    unsigned w_width, w_height;
    uint32_t *w_pixels;
    char *w_title;
    int w_close_sent, w_resize_pending, closing, linked, had_saved_frame, key_active, shown;
    int center_unsaved, opener_center_x, opener_center_y;
    u64 w_events[1024];
    unsigned w_event_head, w_event_tail;
    hmje_pointer_ring w_pointers;
    u64 w_buttons_down;
    DropRecord *w_drop_head, *w_drop_tail;
    unsigned w_drop_count;
    Window w_drag_source;
    Atom w_drag_target;
    u64 w_drag_kind, w_drag_x, w_drag_y;
    int w_drag_entered;
    int w_drag_incremental;
    unsigned char *w_drag_bytes;
    size_t w_drag_length;
    Atom w_drag_data_type;
    uint32_t w_preedit[256];
    unsigned w_preedit_count, w_preedit_caret;
} XWindowState;
static XWindowState *find_id(u64 id);
static XWindowState main_state;
static XWindowState *active = &main_state, *window_states;
static u64 g_window_core[HMJE_WINDOW_CORE_WORDS];
static const hmje_window_primitive *window_primitives(void);
static void window_core_ensure(void) {
    (void)hmje_window_core_init((uintptr_t)g_window_core, (uintptr_t)window_primitives());
}
static u64 next_window_id = 1;
static int window_events_aware, quit_requested, close_reason_events;
static u64 last_window_policy = 1;
static Window selection_window;
static Atom clipboard_atom, primary_atom, utf8_atom, targets_atom, selection_property;
static Atom xdnd_aware, xdnd_enter, xdnd_position, xdnd_status, xdnd_leave;
static Atom xdnd_drop, xdnd_finished, xdnd_selection, xdnd_type_list;
static Atom xdnd_action_copy, xdnd_property, uri_list_atom, plain_utf8_atom;
static Atom png_atom, jpeg_atom, incr_atom;
static unsigned char *clipboard;
static size_t clipboard_length;
static unsigned char *selection_result;
static size_t selection_result_length;
static int selection_finished;
/* Only the SelectionNotify answering the clipboard read we are waiting for
 * may fill selection_result. Any other notify (a late reply after a timeout,
 * or one forged by another X client) is dropped. */
static int selection_waiting;
static Atom selection_wanted_selection, selection_wanted_target;
#define cur_window (active->w_window)
#define gc (active->w_gc)
#define xic (active->w_xic)
#define cur_width (active->w_width)
#define cur_height (active->w_height)
#define pixels (active->w_pixels)
#define title (active->w_title)
#define close_sent (active->w_close_sent)
#define resize_pending (active->w_resize_pending)
#define events (active->w_events)
#define event_head (active->w_event_head)
#define event_tail (active->w_event_tail)
#define pointers (active->w_pointers)
#define buttons_down (active->w_buttons_down)

static uint64_t now_ms(void) {
    struct timespec now; clock_gettime(CLOCK_MONOTONIC, &now);
    return (uint64_t)now.tv_sec * 1000 + now.tv_nsec / 1000000;
}
static XWindowState *find_window(Window xid) {
    for (XWindowState *state = window_states; state; state = state->next)
        if (state->w_window == xid) return state;
    return NULL;
}
/* V2 exposes a rounded integer scale; V4 exposes exact 16.16 density.
 * Native pixel coordinates stay physical. RESOURCE_MANAGER changes notify all
 * windows even when their pixel size is unchanged. GDK_SCALE stays integer. */
static u64 scale_from_integer_text(const char *text) {
    if (!text) return 0;
    u64 value = 0; int digits = 0;
    while (*text >= '0' && *text <= '9') {
        value = value * 10 + (u64)(*text++ - '0');
        if (++digits > 6) return 0;
    }
    return digits && !*text && value >= 1 && value <= 4 ? value : 0;
}
/* Xft.dpi and HMJE_LINUX_SCALE preserve decimal device density in v4.
 * GDK_SCALE keeps its documented integer meaning. Conversion here is ABI glue;
 * logical geometry, raster sizes and scroll phase policy belong to HmjeUI. */
static u64 fixed_from_text(const char *text, int dpi) {
    if (!text || !*text) return 0;
    const char *scan = text;
    while (*scan == ' ' || *scan == '\t') scan++;
    int digits = 0;
    while (*scan >= '0' && *scan <= '9') { scan++; if (++digits > 6) return 0; }
    if (!digits) return 0;
    if (*scan == '.') {
        scan++;
        if (*scan < '0' || *scan > '9') return 0;
        while (*scan >= '0' && *scan <= '9') scan++;
    }
    while (*scan == ' ' || *scan == '\t' || *scan == '\n') scan++;
    if (*scan) return 0;
    char *end = NULL;
    double v = strtod(text, &end);
    if (end == text) return 0;
    while (*end == ' ' || *end == '\t' || *end == '\n') end++;
    if (*end || !(v > 0.0 && v <= 999999.0)) return 0;
    if (dpi) v /= 96.0;
    else if (v < 1.0 || v > 4.0) return 0;
    if (v < 1.0) v = 1.0;
    if (v > 4.0) v = 4.0;
    return (u64)(v * 65536.0 + 0.5);
}
static u64 x11_pick_scale_fixed(const char *override, const char *gdk, const char *xft_dpi) {
    u64 scale = fixed_from_text(override, 0);
    if (!scale) scale = scale_from_integer_text(gdk) * 65536;
    if (!scale) scale = fixed_from_text(xft_dpi, 1);
    return scale ? scale : 65536;
}
#ifdef HMJE_X11_TEST
static u64 x11_pick_scale(const char *override, const char *gdk, const char *xft_dpi) {
    return (x11_pick_scale_fixed(override, gdk, xft_dpi) + 32768) / 65536;
}
#endif
static u64 resolve_host_scale_fixed(Display *connection) {
    const char *override = getenv("HMJE_LINUX_SCALE"), *gdk = getenv("GDK_SCALE");
    if (override && *override && !fixed_from_text(override, 0))
        fprintf(stderr, "hmje-linux-gui: ignoring HMJE_LINUX_SCALE=%s (want 1..4, decimal allowed)\n", override);
    if (gdk && *gdk && !scale_from_integer_text(gdk))
        fprintf(stderr, "hmje-linux-gui: ignoring GDK_SCALE=%s (want 1..4)\n", gdk);
    char dpi_text[32] = "";
    unsigned char *property = NULL;
    Atom type = None; int format = 0; unsigned long count = 0, left = 0;
    XGetWindowProperty(connection, DefaultRootWindow(connection), XA_RESOURCE_MANAGER,
                       0, 262144, False, XA_STRING, &type, &format, &count, &left, &property);
    char *resources = type == XA_STRING && format == 8 ? (char *)property : NULL;
    if (resources) {
        XrmInitialize();
        XrmDatabase database = XrmGetStringDatabase(resources);
        if (database) {
            char *type = NULL; XrmValue value = {0, NULL};
            if (XrmGetResource(database, "Xft.dpi", "Xft.Dpi", &type, &value) &&
                type && !strcmp(type, "String") && value.addr && value.size > 0 &&
                value.size < sizeof(dpi_text)) {
                memcpy(dpi_text, value.addr, value.size);
                dpi_text[sizeof(dpi_text) - 1] = 0;
            }
            XrmDestroyDatabase(database);
        }
    }
    if (property) XFree(property);
    return x11_pick_scale_fixed(override, gdk, dpi_text);
}
#ifdef HMJE_X11_TEST
u64 hmje_posix_test_window_id(void) { return (u64)cur_window; }
u64 hmje_posix_test_pick_scale_fixed(const char *override, const char *gdk, const char *xft_dpi) {
    return x11_pick_scale_fixed(override, gdk, xft_dpi);
}
u64 hmje_posix_test_pick_scale(const char *override, const char *gdk, const char *xft_dpi) {
    return x11_pick_scale(override, gdk, xft_dpi);
}
#endif
/* Window sizes cross the host ABI and the persisted frame in points (the macOS
 * unit); X windows, the surface and pointer events are in pixels. */
static unsigned points_to_pixels(u64 points) {
    if (points > 16384) return 16385; /* reject oversized ABI dimensions before multiplying */
    return (unsigned)((points * host_scale_fixed + 32768) / 65536);
}
static int pixels_to_points(int device) {
    return device <= 0 ? device : (int)hmje_device_point_extent((u64)device, host_scale_fixed);
}
static int ensure_display(void) {
    if (display) return 1;
    setlocale(LC_CTYPE, ""); XSetLocaleModifiers("");
    display = XOpenDisplay(NULL);
    if (!display) { fprintf(stderr, "hmje-linux-gui: 디스플레이(DISPLAY)를 열 수 없습니다. X 서버가 켜져 있는지 확인하세요\n"); return 0; }
    /* Repeats are KeyPress, not synthetic KeyRelease/KeyPress pairs. HMJE
     * owns the pressed/consumed state until the actual physical release. */
    Bool detectable = False;
    (void)XkbSetDetectableAutoRepeat(display, True, &detectable);
    int screen = DefaultScreen(display);
    Visual *visual = DefaultVisual(display, screen);
    if (DefaultDepth(display, screen) != 24 || visual->red_mask != 0xff0000 ||
        visual->green_mask != 0x00ff00 || visual->blue_mask != 0x0000ff) {
        fprintf(stderr, "hmje-linux-gui: XRGB8888 TrueColor 시각 정보가 필요합니다\n"); return 0;
    }
    host_scale_fixed = resolve_host_scale_fixed(display);
    host_scale = (host_scale_fixed + 32768) / 65536;
    XSelectInput(display, DefaultRootWindow(display), PropertyChangeMask);
    wm_delete = XInternAtom(display, "WM_DELETE_WINDOW", False);
    clipboard_atom = XInternAtom(display, "CLIPBOARD", False);
    primary_atom = XA_PRIMARY;
    utf8_atom = XInternAtom(display, "UTF8_STRING", False);
    targets_atom = XInternAtom(display, "TARGETS", False);
    selection_property = XInternAtom(display, "HMJE_SELECTION_RESULT", False);
    xdnd_aware = XInternAtom(display, "XdndAware", False);
    xdnd_enter = XInternAtom(display, "XdndEnter", False);
    xdnd_position = XInternAtom(display, "XdndPosition", False);
    xdnd_status = XInternAtom(display, "XdndStatus", False);
    xdnd_leave = XInternAtom(display, "XdndLeave", False);
    xdnd_drop = XInternAtom(display, "XdndDrop", False);
    xdnd_finished = XInternAtom(display, "XdndFinished", False);
    xdnd_selection = XInternAtom(display, "XdndSelection", False);
    xdnd_type_list = XInternAtom(display, "XdndTypeList", False);
    xdnd_action_copy = XInternAtom(display, "XdndActionCopy", False);
    xdnd_property = XInternAtom(display, "HMJE_XDND_RESULT", False);
    uri_list_atom = XInternAtom(display, "text/uri-list", False);
    plain_utf8_atom = XInternAtom(display, "text/plain;charset=utf-8", False);
    png_atom = XInternAtom(display, "image/png", False);
    jpeg_atom = XInternAtom(display, "image/jpeg", False);
    incr_atom = XInternAtom(display, "INCR", False);
    selection_window = XCreateSimpleWindow(display, RootWindow(display, screen),
                                            -1, -1, 1, 1, 0, 0, 0);
    if (!selection_window) return 0;
    XSelectInput(display, selection_window, PropertyChangeMask);
    xim = XOpenIM(display, NULL, NULL, NULL);
    return 1;
}

static void selection_event(const XEvent *event) {
    if (event->type == SelectionRequest) {
        const XSelectionRequestEvent *request = &event->xselectionrequest;
        XSelectionEvent reply = {0};
        reply.type = SelectionNotify; reply.display = display;
        reply.requestor = request->requestor; reply.selection = request->selection;
        reply.target = request->target; reply.time = request->time; reply.property = None;
        Atom property = request->property == None ? request->target : request->property;
        if (request->selection == clipboard_atom &&
            XGetSelectionOwner(display, clipboard_atom) == selection_window) {
            if (request->target == targets_atom) {
                Atom offered[] = {targets_atom, utf8_atom};
                XChangeProperty(display, request->requestor, property, XA_ATOM, 32,
                                PropModeReplace, (unsigned char *)offered, 2);
                reply.property = property;
            } else if (request->target == utf8_atom && clipboard_length <= 10000000) {
                XChangeProperty(display, request->requestor, property, utf8_atom, 8,
                                PropModeReplace, clipboard, (int)clipboard_length);
                reply.property = property;
            }
        }
        XSendEvent(display, request->requestor, False, NoEventMask, (XEvent *)&reply);
        XFlush(display);
    } else if (event->type == SelectionNotify &&
               event->xselection.requestor == selection_window) {
        if (!selection_waiting ||
            event->xselection.selection != selection_wanted_selection ||
            event->xselection.target != selection_wanted_target)
            return; /* leave the property alone: the awaited reply may reuse it */
        selection_waiting = 0;
        selection_finished = 1;
        free(selection_result); selection_result = NULL; selection_result_length = 0;
        if (event->xselection.property == None) return;
        Atom type = None; int format = 0;
        unsigned long items = 0, after = 0; unsigned char *data = NULL;
        int result = XGetWindowProperty(display, selection_window, selection_property,
                                        0, 2500000, True, AnyPropertyType,
                                        &type, &format, &items, &after, &data);
        if (result == Success && format == 8 && after == 0 && items <= 10000000 &&
            (type == utf8_atom || type == XA_STRING)) {
            /* ICCCM STRING is Latin-1; convert it before handing text to HMJE. */
            size_t capacity = type == XA_STRING ? items * 2 : items;
            selection_result = malloc(capacity + 1);
            if (selection_result) {
                if (type == utf8_atom) {
                    memcpy(selection_result, data, items); selection_result_length = items;
                } else {
                    for (unsigned long i = 0; i < items; i++) {
                        unsigned char c = data[i];
                        if (c < 128) selection_result[selection_result_length++] = c;
                        else { selection_result[selection_result_length++] = 0xc0 | (c >> 6);
                               selection_result[selection_result_length++] = 0x80 | (c & 63); }
                    }
                }
                selection_result[selection_result_length] = 0;
            }
        }
        if (data) XFree(data);
    }
}

static void push(u64 event) {
    unsigned next = (event_head + 1) % 1024;
    if (next != event_tail) { events[event_head] = event; event_head = next; }
}
static u64 pop(void) {
    active->close_reason = 0;
    if (event_head == event_tail) return 0;
    u64 event = events[event_tail]; event_tail = (event_tail + 1) % 1024; return hmje_window_close_decode(event, &active->close_reason, close_reason_events);
}
static void resize_surface(unsigned w, unsigned h) {
    if (!w || !h || w > 16384 || h > 16384 || (w == cur_width && h == cur_height && pixels)) return;
    uint32_t *next = calloc((size_t)w * h, 4);
    if (!next) return;
    /* Resize is an input notification, not a completed application frame.
     * Expose can arrive before the CPU renderer finishes its next frame. Keep
     * the last image visible at the new extent instead of presenting zeroes. */
    if (pixels && cur_width && cur_height) {
        for (unsigned y = 0; y < h; ++y) {
            size_t source_y = (uint64_t)y * cur_height / h;
            for (unsigned x = 0; x < w; ++x)
                next[(size_t)y * w + x] = pixels[source_y * cur_width + (uint64_t)x * cur_width / w];
        }
    }
    free(pixels); pixels = next; cur_width = w; cur_height = h; resize_pending = 1;
}
static void preedit_start(XIM im, XPointer client, XPointer call);
static void preedit_draw(XIM im, XPointer client, XPointer call);
static void preedit_caret(XIM im, XPointer client, XPointer call);
static void preedit_done(XIM im, XPointer client, XPointer call);
static void set_window_title(Window target, const char *value) {
    /* WM_NAME's STRING encoding is not UTF-8. EWMH window managers prefer
     * _NET_WM_NAME, whose declared type preserves Korean and other Unicode. */
    XStoreName(display, target, value);
    XChangeProperty(display, target, XInternAtom(display, "_NET_WM_NAME", False),
                    utf8_atom, 8, PropModeReplace,
                    (const unsigned char *)value, (int)strlen(value));
}
static int ensure_window(void) {
    window_core_ensure();
    if (cur_window) return 1;
    if (!ensure_display()) return 0;
    int screen = DefaultScreen(display);
    if (!cur_width) cur_width = points_to_pixels(1180);
    if (!cur_height) cur_height = points_to_pixels(860);
    cur_window = XCreateSimpleWindow(display, RootWindow(display, screen), 0, 0,
                                  cur_width, cur_height, 0, 0, 0);
    if (!cur_window) return 0;
    XSelectInput(display, cur_window, ExposureMask | StructureNotifyMask | KeyPressMask |
        KeyReleaseMask | ButtonPressMask | ButtonReleaseMask | PointerMotionMask |
        FocusChangeMask | PropertyChangeMask);
    XSetWMProtocols(display, cur_window, &wm_delete, 1);
    unsigned long xdnd_version = 5;
    XChangeProperty(display, cur_window, xdnd_aware, XA_ATOM, 32,
                    PropModeReplace, (unsigned char *)&xdnd_version, 1);
    set_window_title(cur_window, title ? title : "HMJE");
    gc = XCreateGC(display, cur_window, 0, NULL);
    if (xim) {
        XIMCallback start = {(XPointer)active, (XIMProc)preedit_start};
        XIMCallback draw = {(XPointer)active, (XIMProc)preedit_draw};
        XIMCallback caret = {(XPointer)active, (XIMProc)preedit_caret};
        XIMCallback done = {(XPointer)active, (XIMProc)preedit_done};
        XVaNestedList callbacks = XVaCreateNestedList(0,
            XNPreeditStartCallback, &start, XNPreeditDrawCallback, &draw,
            XNPreeditCaretCallback, &caret, XNPreeditDoneCallback, &done, NULL);
        if (callbacks) {
            xic = XCreateIC(xim, XNInputStyle, XIMPreeditCallbacks | XIMStatusNothing,
                            XNClientWindow, cur_window, XNFocusWindow, cur_window,
                            XNPreeditAttributes, callbacks, NULL);
            XFree(callbacks);
        }
        if (!xic) xic = XCreateIC(xim, XNInputStyle, XIMPreeditNothing | XIMStatusNothing,
                                  XNClientWindow, cur_window, XNFocusWindow, cur_window, NULL);
    }
    resize_surface(cur_width, cur_height);
    resize_pending = 0;
    /* The first root chooses geometry before the window manager sees this window. */
    XFlush(display);
    if (!active->linked) {
        if (!active->id) active->id = next_window_id++;
        active->next = window_states; window_states = active; active->linked = 1;
    }
    if (active == &main_state) {
        (void)hmje_window_core_bind_root((uintptr_t)g_window_core, active->id);
        hmje_persist_record *saved = hmje_persist_bind(active->id, "__main__", 8, "", 0, 0);
        if (saved && saved->has_frame) {
            active->had_saved_frame = 1;
            XMoveResizeWindow(display, cur_window, saved->x, saved->y,
                              points_to_pixels((u64)saved->width), points_to_pixels((u64)saved->height));
            resize_surface(points_to_pixels((u64)saved->width), points_to_pixels((u64)saved->height));
        }
    }
    return 1;
}
/* The server can apply a resize after poll returns, while the application is
 * drawing. Its background must already contain a completed frame: waiting for
 * the next Expose leaves the server-cleared window black during that draw. */
static int prepare_backing_frame(void) {
    if (!cur_window || !pixels) return 0;
    Pixmap previous = active->w_backing, next = previous;
    if (!next || active->w_backing_width != cur_width || active->w_backing_height != cur_height)
        next = XCreatePixmap(display, cur_window, cur_width, cur_height, 24);
    if (!next) return 0;
    XImage *image = XCreateImage(display, DefaultVisual(display, DefaultScreen(display)),
        24, ZPixmap, 0, (char *)pixels, cur_width, cur_height, 32, (int)cur_width * 4);
    if (!image) { if (next != previous) XFreePixmap(display, next); return 0; }
    XPutImage(display, next, gc, image, 0, 0, 0, 0, cur_width, cur_height);
    image->data = NULL; XDestroyImage(image);
    if (next != previous) {
        XSetWindowBackgroundPixmap(display, cur_window, next);
        if (previous) XFreePixmap(display, previous);
        active->w_backing = next;
        active->w_backing_width = cur_width; active->w_backing_height = cur_height;
    }
    return 1;
}
static void present(void) {
    if (!prepare_backing_frame()) return;
    if (!active->shown) { XMapWindow(display, cur_window); active->shown = 1; }
    XCopyArea(display, active->w_backing, cur_window, gc, 0, 0,
              cur_width, cur_height, 0, 0);
    XFlush(display);
}
static void emit_preedit(void) {
    for (unsigned i = 0; i < active->w_preedit_count; i++)
        push(KIND(8) | active->w_preedit[i]);
    unsigned caret = active->w_preedit_caret;
    if (caret > active->w_preedit_count) caret = active->w_preedit_count;
    push(KIND(8) | 4194304ULL | caret);
}
static void clear_preedit(void) {
    if (!active->w_preedit_count) return;
    active->w_preedit_count = active->w_preedit_caret = 0;
    emit_preedit();
}
static void push_text(const char *s, int n) {
    clear_preedit();
    int continuation = 0;
    for (int i = 0; i < n;) {
        unsigned char c = (unsigned char)s[i++];
        u64 cp = c;
        int extra = 0;
        if ((c & 0xe0) == 0xc0) { cp = c & 31; extra = 1; }
        else if ((c & 0xf0) == 0xe0) { cp = c & 15; extra = 2; }
        else if ((c & 0xf8) == 0xf0) { cp = c & 7; extra = 3; }
        else if (c >= 128) continue;
        if (i + extra > n) break;
        while (extra--) { unsigned char d = (unsigned char)s[i++]; cp = (cp << 6) | (d & 63); }
        if (cp >= 32 && cp != 127 && cp <= 0x10ffff) {
            push(KIND(4) | cp | (continuation ? 2097152ULL : 0)); continuation = 1;
        }
    }
}
static void preedit_start(XIM im, XPointer client, XPointer call) {
    (void)im; (void)call;
    XWindowState *previous = active; active = (XWindowState *)client;
    clear_preedit(); active = previous;
}
static void preedit_draw(XIM im, XPointer client, XPointer call) {
    (void)im;
    XIMPreeditDrawCallbackStruct *change = (XIMPreeditDrawCallbackStruct *)call;
    if (!change) return;
    XWindowState *previous = active; active = (XWindowState *)client;
    if (change->chg_first < 0 || change->chg_length < 0 ||
        (unsigned)change->chg_first > active->w_preedit_count ||
        (unsigned)change->chg_length > active->w_preedit_count - (unsigned)change->chg_first) {
        active = previous; return;
    }
    uint32_t inserted[256]; unsigned count = 0;
    XIMText *text = change->text;
    if (text && (text->encoding_is_wchar ? text->string.wide_char != NULL :
                                    text->string.multi_byte != NULL)) {
        if (text->length > 256) { active = previous; return; }
        if (text->encoding_is_wchar) {
            for (unsigned i = 0; i < text->length; i++) {
                uint32_t cp = (uint32_t)text->string.wide_char[i];
                inserted[count++] = cp <= 0x10ffff && !(cp >= 0xd800 && cp <= 0xdfff) ? cp : 0xfffd;
            }
        } else {
            const char *cursor = text->string.multi_byte;
            mbstate_t state = {0};
            for (unsigned i = 0; i < text->length; i++) {
                wchar_t wc = 0;
                size_t width = mbrtowc(&wc, cursor, MB_CUR_MAX, &state);
                if (width == (size_t)-1 || width == (size_t)-2 || width == 0) {
                    inserted[count++] = 0xfffd; cursor++; memset(&state, 0, sizeof(state));
                } else { inserted[count++] = (uint32_t)wc; cursor += width; }
            }
        }
    } else if (text && text->feedback) {
        /* Feedback-only changes leave the displayed string intact. */
        active->w_preedit_caret = change->caret < 0 ? 0 : (unsigned)change->caret;
        emit_preedit(); active = previous; return;
    }
    unsigned first = (unsigned)change->chg_first, removed = (unsigned)change->chg_length;
    unsigned old = active->w_preedit_count;
    if (old - removed + count > 256) { active = previous; return; }
    memmove(active->w_preedit + first + count, active->w_preedit + first + removed,
            (old - first - removed) * sizeof(uint32_t));
    memcpy(active->w_preedit + first, inserted, count * sizeof(uint32_t));
    active->w_preedit_count = old - removed + count;
    active->w_preedit_caret = change->caret < 0 ? 0 : (unsigned)change->caret;
    emit_preedit(); active = previous;
}
static void preedit_caret(XIM im, XPointer client, XPointer call) {
    (void)im;
    XIMPreeditCaretCallbackStruct *caret = (XIMPreeditCaretCallbackStruct *)call;
    if (!caret) return;
    XWindowState *previous = active; active = (XWindowState *)client;
    active->w_preedit_caret = caret->position < 0 ? 0 : (unsigned)caret->position;
    emit_preedit(); active = previous;
}
static void preedit_done(XIM im, XPointer client, XPointer call) {
    (void)im; (void)call;
    XWindowState *previous = active; active = (XWindowState *)client;
    clear_preedit(); active = previous;
}
#ifdef HMJE_X11_TEST
void hmje_posix_test_preedit_wide(const wchar_t *value, unsigned count,
                                 int first, int removed, int caret) {
    if (!ensure_window()) abort();
    XIMText text = {0}; text.length = (unsigned short)count;
    text.encoding_is_wchar = True; text.string.wide_char = (wchar_t *)value;
    XIMPreeditDrawCallbackStruct change = {caret, first, removed, value ? &text : NULL};
    preedit_draw(xim, (XPointer)active, (XPointer)&change);
}
void hmje_posix_test_preedit_utf8(const char *value, unsigned count,
                                 int first, int removed, int caret) {
    if (!ensure_window()) abort();
    XIMText text = {0}; text.length = (unsigned short)count;
    text.encoding_is_wchar = False; text.string.multi_byte = (char *)value;
    XIMPreeditDrawCallbackStruct change = {caret, first, removed, value ? &text : NULL};
    preedit_draw(xim, (XPointer)active, (XPointer)&change);
}
void hmje_posix_test_preedit_done(void) {
    preedit_done(xim, (XPointer)active, NULL);
}
#endif
static u64 pointer_event(unsigned kind, int x, int y, unsigned button, int pressed) {
    return KIND(kind) | ((u64)(x < 0 ? 0 : x) & 0xffffff) |
        (((u64)(y < 0 ? 0 : y) & 0xffffff) << 24) |
        ((u64)button << 48) | (pressed ? (1ULL << 55) : 0);
}
/* XDND v5: local file URIs, UTF-8 text and PNG/JPEG are admitted. The host keeps
 * the same six-u64 record as AppKit. File paths are NFC before delivery. */
static void drop_enqueue(XWindowState *state, u64 kind, u64 phase,
                         const unsigned char *data, size_t length) {
    if (!state || !kind || length > (8u << 20) || state->id == 0) return;
    DropRecord *record = malloc(sizeof(*record) + 48 + length);
    if (!record) return;
    record->next = NULL; record->length = 48 + length;
    u64 header[6] = {kind, phase, state->w_drag_x, state->w_drag_y, state->id, length};
    memcpy(record->bytes, header, 48);
    if (length) memcpy(record->bytes + 48, data, length);
    if (state->w_drop_tail) state->w_drop_tail->next = record;
    else state->w_drop_head = record;
    state->w_drop_tail = record;
    state->w_drop_count++;
    if (state->w_drop_count > 256) {
        DropRecord *old = state->w_drop_head;
        state->w_drop_head = old->next;
        free(old);
        state->w_drop_count--;
    }
}
static void xdnd_reply(Window source, Atom message, Window destination, long flags) {
    if (!source) return;
    XClientMessageEvent reply = {0};
    reply.type = ClientMessage; reply.display = display; reply.window = source;
    reply.message_type = message; reply.format = 32;
    reply.data.l[0] = (long)destination; reply.data.l[1] = flags;
    if (message == xdnd_status) reply.data.l[4] = (long)xdnd_action_copy;
    else reply.data.l[2] = (long)xdnd_action_copy;
    XSendEvent(display, source, False, NoEventMask, (XEvent *)&reply);
    XFlush(display);
}
static int hex_digit(unsigned char c) {
    if (c >= '0' && c <= '9') return c - '0';
    if (c >= 'a' && c <= 'f') return c - 'a' + 10;
    if (c >= 'A' && c <= 'F') return c - 'A' + 10;
    return -1;
}
static unsigned char *uri_paths(const unsigned char *input, size_t length, size_t *out_length) {
    unsigned char *out = malloc(length + 1);
    if (!out) return NULL;
    size_t used = 0;
    for (size_t start = 0; start < length;) {
        size_t end = start;
        while (end < length && input[end] != '\n' && input[end] != '\r') end++;
        size_t path = start;
        if (end >= start + 7 && !memcmp(input + start, "file://", 7)) {
            path = start + 7;
            if (path + 9 <= end && !memcmp(input + path, "localhost", 9)) path += 9;
            if (path < end && input[path] == '/') {
                size_t mark = used;
                for (size_t i = path; i < end; i++) {
                    unsigned char c = input[i];
                    if (c == '%' && i + 2 < end) {
                        int hi = hex_digit(input[i + 1]), lo = hex_digit(input[i + 2]);
                        if (hi >= 0 && lo >= 0) { c = (unsigned char)((hi << 4) | lo); i += 2; }
                    }
                    if (c == 0) { used = mark; break; }
                    out[used++] = c;
                }
                if (used > mark) out[used++] = 0;
            }
        }
        start = end;
        while (start < length && (input[start] == '\n' || input[start] == '\r')) start++;
    }
    *out_length = used;
    return out;
}

/* libunistring is loaded at runtime so non-drop X11 apps do not gain a link
 * dependency. If it is absent, reject file drops instead of breaking the NFC
 * path contract. Each output segment remains NUL separated. */
static unsigned char *nfc_paths(unsigned char *paths, size_t *length) {
    typedef unsigned char *(*normalize_fn)(const void *, const unsigned char *, size_t,
                                           unsigned char *, size_t *);
    static normalize_fn normalize;
    static const void *nfc;
    static int loaded;
    if (!loaded) {
        const char *names[] = {"libunistring.so.5", "libunistring.so.2",
                               "libunistring.so.6", "libunistring.so"};
        for (size_t i = 0; i < sizeof(names) / sizeof(names[0]); i++) {
            void *library = dlopen(names[i], RTLD_NOW | RTLD_LOCAL);
            if (!library) continue;
            normalize_fn candidate = (normalize_fn)dlsym(library, "u8_normalize");
            const void *form = dlsym(library, "uninorm_nfc");
            if (candidate && form) {
                normalize = candidate;
                nfc = form;
                break;
            }
            dlclose(library);
        }
        loaded = 1;
    }
    if (!normalize) { free(paths); return NULL; }
    size_t capacity = *length + 1, used = 0;
    unsigned char *result = malloc(capacity);
    if (!result) { free(paths); return NULL; }
    for (size_t start = 0; start < *length;) {
        size_t end = start;
        while (end < *length && paths[end]) end++;
        size_t normalized_length = 0;
        unsigned char *normalized = normalize(nfc, paths + start, end - start,
                                               NULL, &normalized_length);
        if (!normalized || normalized_length > (8u << 20) ||
            used + normalized_length + 1 > (8u << 20)) {
            free(normalized); free(result); free(paths); return NULL;
        }
        if (used + normalized_length + 1 > capacity) {
            size_t next = used + normalized_length + 1;
            unsigned char *grown = realloc(result, next);
            if (!grown) { free(normalized); free(result); free(paths); return NULL; }
            result = grown; capacity = next;
        }
        memcpy(result + used, normalized, normalized_length);
        used += normalized_length;
        result[used++] = 0;
        free(normalized);
        start = end + 1;
    }
    free(paths);
    *length = used;
    return result;
}
#ifdef HMJE_X11_TEST
unsigned char *hmje_posix_test_nfc_paths(unsigned char *paths, size_t *length) {
    return nfc_paths(paths, length);
}
#endif
static void xdnd_clear_transfer(XWindowState *state) {
    free(state->w_drag_bytes);
    state->w_drag_bytes = NULL;
    state->w_drag_length = 0;
    state->w_drag_data_type = None;
    state->w_drag_incremental = 0;
}
static void xdnd_finish_transfer(XWindowState *state, Atom type,
                                 const unsigned char *data, size_t length) {
    int accepted = 0;
    if (state->w_drag_kind == 1 && type == uri_list_atom) {
        size_t paths_length = 0;
        unsigned char *paths = uri_paths(data, length, &paths_length);
        if (paths && paths_length) paths = nfc_paths(paths, &paths_length);
        if (paths && paths_length) { drop_enqueue(state, 1, 4, paths, paths_length); accepted = 1; }
        free(paths);
    } else if (state->w_drag_kind == 2 &&
               (type == utf8_atom || type == plain_utf8_atom || type == XA_STRING)) {
        drop_enqueue(state, 2, 4, data, length); accepted = 1;
    } else if (state->w_drag_kind == 3 && (type == png_atom || type == jpeg_atom)) {
        drop_enqueue(state, 3, 4, data, length); accepted = 1;
    }
    xdnd_reply(state->w_drag_source, xdnd_finished, state->w_window, accepted ? 1 : 0);
    xdnd_clear_transfer(state);
    state->w_drag_source = 0; state->w_drag_kind = 0; state->w_drag_target = None;
}
static void xdnd_selection_ready(XWindowState *state, const XSelectionEvent *event) {
    if (!state->w_drag_kind || event->property != xdnd_property) {
        xdnd_finish_transfer(state, None, NULL, 0); return;
    }
    Atom type = None; int format = 0; unsigned long items = 0, after = 0;
    unsigned char *data = NULL;
    int ok = XGetWindowProperty(display, state->w_window, xdnd_property, 0,
        (8u << 20) / 4, False, AnyPropertyType, &type, &format, &items, &after, &data) == Success;
    if (ok && type == incr_atom && format == 32 && items >= 1) {
        unsigned long announced = ((unsigned long *)data)[0];
        if (announced <= (8u << 20)) {
            state->w_drag_incremental = 1;
            XDeleteProperty(display, state->w_window, xdnd_property);
            XFlush(display);
        } else xdnd_finish_transfer(state, None, NULL, 0);
    } else if (ok && format == 8 && after == 0 && items <= (8u << 20)) {
        xdnd_finish_transfer(state, type, data, (size_t)items);
        XDeleteProperty(display, state->w_window, xdnd_property);
    } else {
        xdnd_finish_transfer(state, None, NULL, 0);
        XDeleteProperty(display, state->w_window, xdnd_property);
    }
    if (data) XFree(data);
}
static void xdnd_incremental_ready(XWindowState *state) {
    Atom type = None; int format = 0; unsigned long items = 0, after = 0;
    unsigned char *data = NULL;
    int ok = XGetWindowProperty(display, state->w_window, xdnd_property, 0,
        (8u << 20) / 4, True, AnyPropertyType, &type, &format, &items, &after, &data) == Success;
    if (!ok || format != 8 || after || items > (8u << 20) - state->w_drag_length ||
        (items && state->w_drag_data_type != None && type != state->w_drag_data_type)) {
        XDeleteProperty(display, state->w_window, xdnd_property);
        xdnd_finish_transfer(state, None, NULL, 0);
    } else if (!items) {
        xdnd_finish_transfer(state, state->w_drag_data_type,
                             state->w_drag_bytes, state->w_drag_length);
    } else {
        unsigned char *grown = realloc(state->w_drag_bytes, state->w_drag_length + items);
        if (!grown) xdnd_finish_transfer(state, None, NULL, 0);
        else {
            state->w_drag_bytes = grown;
            memcpy(grown + state->w_drag_length, data, items);
            state->w_drag_length += items;
            state->w_drag_data_type = type;
        }
    }
    if (data) XFree(data);
}
static void xdnd_message(XWindowState *state, const XClientMessageEvent *event) {
    if (event->message_type == xdnd_enter) {
        xdnd_clear_transfer(state);
        state->w_drag_source = (Window)event->data.l[0];
        state->w_drag_kind = 0; state->w_drag_target = None;
        state->w_drag_entered = 0;
        Atom offered[3] = {(Atom)event->data.l[2], (Atom)event->data.l[3], (Atom)event->data.l[4]};
        Atom *list = offered; unsigned long count = 3;
        unsigned char *allocated = NULL;
        if (event->data.l[1] & 1) {
            Atom type = None; int format = 0; unsigned long after = 0;
            if (XGetWindowProperty(display, state->w_drag_source, xdnd_type_list, 0, 256,
                                   False, XA_ATOM, &type, &format, &count, &after, &allocated) == Success &&
                format == 32 && allocated) list = (Atom *)allocated;
            else count = 0;
        }
        for (unsigned long i = 0; i < count; i++)
            if (list[i] == uri_list_atom) { state->w_drag_kind = 1; state->w_drag_target = uri_list_atom; break; }
        if (!state->w_drag_kind) for (unsigned long i = 0; i < count; i++)
            if (list[i] == png_atom || list[i] == jpeg_atom) {
                state->w_drag_kind = 3; state->w_drag_target = list[i]; break;
            }
        if (!state->w_drag_kind) for (unsigned long i = 0; i < count; i++)
            if (list[i] == utf8_atom || list[i] == plain_utf8_atom) {
                state->w_drag_kind = 2; state->w_drag_target = list[i]; break;
            }
        if (allocated) XFree(allocated);
    } else if (event->message_type == xdnd_position) {
        int root_x = (short)((event->data.l[2] >> 16) & 0xffff);
        int root_y = (short)(event->data.l[2] & 0xffff);
        Window child = None; int x = 0, y = 0;
        XTranslateCoordinates(display, DefaultRootWindow(display), state->w_window,
                              root_x, root_y, &x, &y, &child);
        state->w_drag_x = (u64)(x < 0 ? 0 : x);
        state->w_drag_y = (u64)(y < 0 ? 0 : y);
        drop_enqueue(state, state->w_drag_kind, state->w_drag_entered ? 2 : 1, NULL, 0);
        state->w_drag_entered = 1;
        xdnd_reply(state->w_drag_source, xdnd_status, state->w_window,
                   state->w_drag_kind ? 1 : 0);
    } else if (event->message_type == xdnd_leave) {
        drop_enqueue(state, state->w_drag_kind, 3, NULL, 0);
        xdnd_clear_transfer(state);
        state->w_drag_source = 0; state->w_drag_kind = 0; state->w_drag_target = None;
    } else if (event->message_type == xdnd_drop) {
        if (!state->w_drag_kind) {
            xdnd_reply(state->w_drag_source, xdnd_finished, state->w_window, 0);
            return;
        }
        XConvertSelection(display, xdnd_selection, state->w_drag_target, xdnd_property,
                          state->w_window, (Time)event->data.l[2]);
        XFlush(display);
    }
}
static void pointer_sample(unsigned phase, int x, int y, unsigned button, int sx, int sy) {
    hmje_pointer_record record = {0};
    struct timespec now; clock_gettime(CLOCK_MONOTONIC, &now);
    record.phase = phase; record.pointer_id = 1; record.x = x; record.y = y;
    record.time_us = (u64)now.tv_sec * 1000000 + now.tv_nsec / 1000;
    record.changed_button = button; record.buttons = buttons_down;
    record.scroll_x = sx; record.scroll_y = sy; record.tool = HMJE_POINTER_TOOL_MOUSE;
    record.flags = HMJE_POINTER_CAP_BUTTONS |
        (phase == HMJE_POINTER_PHASE_SCROLL ? HMJE_POINTER_CAP_SCROLL : 0);
    hmje_pointer_ring_push(&pointers, record);
}
#include "linux_accessibility.inc"

static void url_pump(void);
static unsigned x11_key_scan(XKeyEvent *key, KeySym sym) {
    unsigned scan = key->keycode >= 8 ? key->keycode - 8 : key->keycode;
    if (sym == XK_Tab || sym == XK_ISO_Left_Tab) scan = 15;
    else if (sym == XK_Return || sym == XK_KP_Enter) scan = 28;
    else if (sym == XK_BackSpace) scan = 14;
    else if (sym == XK_Escape) scan = 1;
    else if (sym == XK_Home) scan = 71;
    else if (sym == XK_End) scan = 79;
    else if (sym == XK_Left) scan = 75;
    else if (sym == XK_Right) scan = 77;
    else if (sym == XK_Up) scan = 72;
    else if (sym == XK_Down) scan = 80;
    else if (sym == XK_Page_Up) scan = 73;
    else if (sym == XK_Page_Down) scan = 81;
    else if (sym == XK_Insert) scan = 82;
    else if (sym == XK_Delete) scan = 83;
    else if (sym == XK_Control_L || sym == XK_Control_R) scan = 29;
    else if (sym == XK_Alt_L || sym == XK_Alt_R || sym == XK_ISO_Level3_Shift) scan = 56;
    else if (sym == XK_Super_L || sym == XK_Super_R) scan = 91;
    else if (scan > 88) scan = 0;
    return scan;
}
static u64 x11_key_modifiers(unsigned state) {
    u64 mods = (1ULL << 22) | (1ULL << 23);
    if (state & ShiftMask) mods |= 1ULL << 16;
    if (state & ControlMask) {
        mods |= 1ULL << 17;
        if (!(state & (Mod1Mask | Mod5Mask))) mods |= 1ULL << 20;
    }
    if (state & (Mod1Mask | Mod5Mask)) mods |= 1ULL << 18;
    if (state & Mod4Mask) mods |= 1ULL << 19;
    return mods;
}
static void commit_navigation_preedit(void) {
    uint32_t pending[256];
    unsigned count = active->w_preedit_count;
    memcpy(pending, active->w_preedit, count * sizeof(*pending));
    char *text = xic ? Xutf8ResetIC(xic) : NULL;
    if (text && *text) push_text(text, (int)strlen(text));
    else {
        clear_preedit();
        for (unsigned i = 0; i < count; i++)
            push(KIND(4) | pending[i] | (i ? 2097152ULL : 0));
    }
    if (text) XFree(text);
}

#ifdef HMJE_X11_TEST
void hmje_posix_test_navigation_commit(void) { commit_navigation_preedit(); }
void hmje_posix_test_navigation_context(XIC context) {
    XIC previous = xic;
    xic = context;
    commit_navigation_preedit();
    xic = previous;
}
#endif

static void pump(void) {
    url_pump();
    ax_bus_pump();
    if (!display) return;
    while (XPending(display)) {
        XEvent e; XNextEvent(display, &e);
        if (e.type == PropertyNotify && e.xproperty.window == DefaultRootWindow(display) &&
            e.xproperty.atom == XA_RESOURCE_MANAGER) {
            u64 next = resolve_host_scale_fixed(display);
            if (next != host_scale_fixed) {
                u64 old = host_scale_fixed;
                host_scale_fixed = next; host_scale = (next + 32768) / 65536;
                XWindowState *saved = active;
                for (XWindowState *w = window_states; w; w = w->next) {
                    if (!w->w_window || w->closing) continue;
                    active = w;
                    unsigned width = points_to_pixels(hmje_device_point_extent(cur_width, old));
                    unsigned height = points_to_pixels(hmje_device_point_extent(cur_height, old));
                    if (width && height && width <= 16384 && height <= 16384) {
                        resize_surface(width, height);
                        prepare_backing_frame();
                        XResizeWindow(display, cur_window, width, height);
                    }
                    resize_pending = 1;
                }
                active = saved; XFlush(display);
            }
            continue;
        }
        if (e.type == MappingNotify) { XRefreshKeyboardMapping(&e.xmapping); continue; }
        if (e.type == SelectionRequest || e.type == SelectionClear ||
            (e.type == SelectionNotify && e.xselection.requestor == selection_window)) {
            selection_event(&e); continue;
        }
        XWindowState *previous = active;
        XWindowState *target = find_window(e.xany.window);
        if (!target) {
            /* XIM transports (including IBus) use a private protocol window.
             * Its ClientMessages must reach Xlib even though it is not an app
             * window; otherwise the input context never enables conversion. */
            XFilterEvent(&e, None);
            continue;
        }
        active = target;
        /* XIM can consume focus events; keep the per-window state either way. */
        if (e.type == FocusIn) target->key_active = 1;
        if (e.type == FocusOut) target->key_active = 0;
        int was_preedit = target->w_preedit_count > 0;
        KeySym movement = e.type == KeyPress && was_preedit ? XLookupKeysym(&e.xkey, 0) : NoSymbol;
        int navigation = movement >= XK_Home && movement <= XK_Begin && was_preedit &&
            hmje_ime_navigation_key(x11_key_scan(&e.xkey, movement), x11_key_modifiers(e.xkey.state), 0);
        if (navigation) commit_navigation_preedit();
        if (!navigation && XFilterEvent(&e, cur_window)) { active = previous; continue; }
        switch (e.type) {
        case PropertyNotify:
            if (target->w_drag_incremental && e.xproperty.atom == xdnd_property &&
                e.xproperty.state == PropertyNewValue)
                xdnd_incremental_ready(target);
            break;
        case SelectionNotify:
            if (e.xselection.selection == xdnd_selection) xdnd_selection_ready(target, &e.xselection);
            break;
        case ConfigureNotify:
            resize_surface((unsigned)e.xconfigure.width, (unsigned)e.xconfigure.height);
            hmje_persist_frame(target->id, e.xconfigure.x, e.xconfigure.y,
                               pixels_to_points(e.xconfigure.width),
                               pixels_to_points(e.xconfigure.height));
            break;
        case Expose: if (e.xexpose.count == 0) present(); break;
        case ClientMessage:
            if (e.xclient.message_type == xdnd_enter ||
                e.xclient.message_type == xdnd_position ||
                e.xclient.message_type == xdnd_leave ||
                e.xclient.message_type == xdnd_drop)
                xdnd_message(target, &e.xclient);
            else if ((Atom)e.xclient.data.l[0] == wm_delete)
                push(window_events_aware ? hmje_window_close_event(KIND(9) | 1, WINDOW_CLOSE_REASON_BUTTON) : KIND(6));
            break;
        case FocusIn: if (target->pointer_shape) XDefineCursor(display, target->w_window, target->pointer_shape); target->key_active = 1; if (xic) XSetICFocus(xic); if (window_events_aware) push(KIND(9) | 2); break;
        case FocusOut: XUndefineCursor(display, target->w_window); target->key_active = 0; if (xic) XUnsetICFocus(xic); if (window_events_aware) push(KIND(9) | 3); break;
        case MotionNotify:
            pointer_sample(buttons_down ? HMJE_POINTER_PHASE_MOVE : HMJE_POINTER_PHASE_HOVER,
                           e.xmotion.x, e.xmotion.y, 0, 0, 0);
            push(pointer_event(1, e.xmotion.x, e.xmotion.y, 0, 0)); break;
        case ButtonPress: case ButtonRelease: {
            unsigned b = e.xbutton.button;
            if (b >= 4 && b <= 7) {
                if (e.type == ButtonPress) {
                    /* Match the AppKit/Windows notch contract: vertical POLL1
                     * only. A second POLL2 drag delta resets its pending target. */
                    if (b <= 5) {
                        push(pointer_event(1, e.xbutton.x, e.xbutton.y, 0, 0));
                        push(KIND(3) | 1 | (b == 5 ? (1ULL << 55) : 0));
                    } else {
                        /* POLL1 has no horizontal axis. One notch is 48 points;
                         * AppKit signs are positive for seeing left/up. */
                        pointer_sample(HMJE_POINTER_PHASE_SCROLL, e.xbutton.x, e.xbutton.y,
                                       0, b == 6 ? 48 : -48, 0);
                    }
                }
            } else {
                unsigned mapped = b == 1 ? 0 : b == 3 ? 1 : b == 2 ? 2 : b;
                if (mapped < 64) {
                    if (e.type == ButtonPress) buttons_down |= 1ULL << mapped;
                    else buttons_down &= ~(1ULL << mapped);
                }
                pointer_sample(e.type == ButtonPress ? HMJE_POINTER_PHASE_DOWN : HMJE_POINTER_PHASE_UP,
                               e.xbutton.x, e.xbutton.y, mapped, 0, 0);
                push(pointer_event(1, e.xbutton.x, e.xbutton.y, 0, 0));
                push(pointer_event(2, e.xbutton.x, e.xbutton.y, mapped, e.type == ButtonPress));
            }
            break;
        }
        case KeyPress: case KeyRelease: {
            KeySym sym = XLookupKeysym(&e.xkey, 0);
            unsigned scan = x11_key_scan(&e.xkey, sym);
            int down = e.type == KeyPress;
            unsigned state = e.xkey.state;
            unsigned changed = 0;
            if (sym == XK_Shift_L || sym == XK_Shift_R) changed = ShiftMask;
            else if (sym == XK_Control_L || sym == XK_Control_R) changed = ControlMask;
            else if (sym == XK_Alt_L || sym == XK_Alt_R) changed = Mod1Mask;
            else if (sym == XK_ISO_Level3_Shift) changed = Mod5Mask;
            else if (sym == XK_Super_L || sym == XK_Super_R) changed = Mod4Mask;
            /* XKeyEvent state precedes this key transition. */
            state = down ? state | changed : state & ~changed;
            u64 mods = x11_key_modifiers(state);
            if (down && window_events_aware && (state & ControlMask) && !(state & (Mod1Mask | Mod4Mask)) && sym == XK_w) {
                push(hmje_window_close_event(KIND(9) | 1, (state & ShiftMask) ? WINDOW_CLOSE_REASON_WINDOW : WINDOW_CLOSE_REASON_KEY));
                break;
            }
            if (down && window_events_aware && (state & ControlMask) && !(state & (Mod1Mask | Mod4Mask)) && sym == XK_q) {
                (void)hmje_posix_ui_window(10, 0, 0);
                break;
            }
            if (scan != 28) push((scan & 255) | (down ? 256 : 0) | mods);
            if (down && !navigation && (!(state & ControlMask) || (state & Mod5Mask))) {
                char buf[256]; KeySym unused; Status status; int n;
                if (xic) n = Xutf8LookupString(xic, &e.xkey, buf, sizeof(buf), &unused, &status);
                else n = XLookupString(&e.xkey, buf, sizeof(buf), &unused, NULL);
                if (n > 0) push_text(buf, n);
            }
            /* Enter actions can distinguish IME commit from ordinary Return. */
            if (scan == 28)
                push((scan & 255) | (down ? 256 : 0) | mods |
                     ((down && was_preedit) ? (1ULL << 21) : 0));
            break;
        }
        }
        active = previous;
    }
    if (pending_activation_id) {
        XWindowState *target = find_id(pending_activation_id);
        if (!target || !target->w_window || target->closing) {
            pending_activation_id = 0;
        } else {
            XWindowAttributes attributes;
            /* A window manager maps a new/restored client asynchronously. X11
             * rejects focus on an unmapped client with fatal BadMatch. */
            if (XGetWindowAttributes(display, target->w_window, &attributes) &&
                attributes.map_state == IsViewable) {
                XSetInputFocus(display, target->w_window, RevertToParent, CurrentTime);
                pending_activation_id = 0;
                XFlush(display);
            }
        }
    }
}
i64 hmje_posix_framebuffer_info(i64 address, i64 length) {
    if (!ensure_window()) return ENOSYS_;
    if (!address || length < 48) return -22;
    u64 *out = (u64 *)(uintptr_t)address;
    out[0] = cur_width; out[1] = cur_height; out[2] = (u64)cur_width * 4;
    out[3] = 4; out[4] = 1; out[5] = 1;
    if (length >= 96) {
        out[6] = host_scale; out[7] = out[8] = out[9] = out[10] = 0;
        out[11] = host_scale_fixed; return 96;
    }
    if (length >= 56) { out[6] = host_scale; return 56; }
    return 48;
}
i64 hmje_posix_framebuffer_blit(i64 address, i64 w, i64 h, i64 pitch, i64 x, i64 y) {
    if (!ensure_window() || !pixels) return ENOSYS_;
    if (!address || w <= 0 || h <= 0 || pitch < w * 4 || x < 0 || y < 0) return 0;
    if ((u64)x >= cur_width || (u64)y >= cur_height) return 0;
    if (w > (i64)cur_width - x) w = cur_width - x;
    if (h > (i64)cur_height - y) h = cur_height - y;
    for (i64 row = 0; row < h; row++)
        memcpy((char *)pixels + ((size_t)y + row) * cur_width * 4 + (size_t)x * 4,
               (char *)(uintptr_t)address + row * pitch, (size_t)w * 4);
    return w * h * 4;
}
i64 hmje_posix_framebuffer_present(i64 rects, i64 count) {
    (void)rects; if (!ensure_window()) return ENOSYS_;
    /* A blit/present pair is one frame. Pumping here could replace the just
     * blitted surface with a resize before it is ever shown. Poll owns input. */
    if (count <= 0) return 0;
    present(); return 1;
}
i64 hmje_posix_input_poll(void) {
    active->close_reason = 0;
    if (!ensure_window()) return 0;
    pump(); if (resize_pending) { resize_pending = 0;
        return (i64)(KIND(5) | (u64)cur_width | ((u64)cur_height << 24) | (host_scale << 48)); }
    return (i64)pop();
}
i64 hmje_posix_input_poll2(i64 address, i64 length) {
    if (!ensure_window()) return 0;
    pump(); return hmje_pointer_ring_pop(&pointers, address, length);
}
i64 hmje_posix_gpu_command(i64 kind, i64 address, i64 length) {
    if (kind == 0 && address && length == 32) {
        u64 *out = (u64 *)(uintptr_t)address;
        out[0] = 2; out[1] = 4; out[2] = 0; out[3] = 1; return 32;
    }
    return ENOSYS_;
}
i64 hmje_posix_ui_window_config(i64 address, i64 length, i64 flags) {
    (void)flags;
    if (length < 0 || length > 4096 || (!address && length)) return -22;
    char *next = calloc((size_t)length + 1, 1); if (!next) return -12;
    if (length) memcpy(next, (void *)(uintptr_t)address, length);
    free(title); title = next; if (cur_window) set_window_title(cur_window, title);
    return 0;
}
i64 hmje_posix_text_input_control(i64 request) { (void)request; return 1; }
i64 hmje_posix_text_input_control2(i64 version, i64 client, i64 flags) {
    if (version == HMJE_TEXT_INPUT_CARET_RECT) return 1;
    int result = hmje_text_input_validate((u64)version, (u64)client, (u64)flags);
    if (result) return result;
    return ((u64)flags & HMJE_TEXT_INPUT_SECURE) ? ENOSYS_ : 1;
}
i64 hmje_posix_ui_clipboard(i64 operation, i64 address, i64 length) {
    if (operation == 2) return 3;
    if (operation == 0) {
        if (!ensure_display()) return ENOSYS_;
        unsigned char *text = NULL;
        size_t count = 0;
        Atom selections[] = {clipboard_atom, primary_atom};
        for (unsigned s = 0; s < 2 && !text; s++) {
            Window owner = XGetSelectionOwner(display, selections[s]);
            if (owner == None) continue;
            if (owner == selection_window && selections[s] == clipboard_atom) {
                text = clipboard; count = clipboard_length; break;
            }
            Atom formats[] = {utf8_atom, XA_STRING};
            for (unsigned f = 0; f < 2 && !text; f++) {
                free(selection_result); selection_result = NULL;
                selection_result_length = 0; selection_finished = 0;
                selection_wanted_selection = selections[s];
                selection_wanted_target = formats[f];
                selection_waiting = 1;
                XConvertSelection(display, selections[s], formats[f], selection_property,
                                  selection_window, CurrentTime);
                XFlush(display);
                uint64_t deadline = now_ms() + 1000;
                while (!selection_finished && now_ms() < deadline) {
                    pump();
                    if (!selection_finished) {
                        struct timespec delay = {0, 1000000}; nanosleep(&delay, NULL);
                    }
                }
                selection_waiting = 0;
                if (selection_result) {
                    text = selection_result; count = selection_result_length;
                }
            }
        }
        if (text && address && length >= 0 && (u64)length >= count && count)
            memcpy((void *)(uintptr_t)address, text, count);
        return (i64)count;
    }
    if (operation == 1 && length >= 0 && length < 10000000 && (address || !length)) {
        if (!ensure_display()) return ENOSYS_;
        unsigned char *next = calloc((size_t)length + 1, 1); if (!next) return -12;
        if (length) memcpy(next, (void *)(uintptr_t)address, length);
        free(clipboard); clipboard = next; clipboard_length = (size_t)length;
        XSetSelectionOwner(display, clipboard_atom, selection_window, CurrentTime);
        XFlush(display);
        return XGetSelectionOwner(display, clipboard_atom) == selection_window ? length : -5;
    }
    return -22;
}

i64 hmje_posix_ui_drag_drop(i64 operation, i64 address, i64 capacity) {
    if (operation == 2) return active->w_window ? 15 : 0;
    if (!ensure_window()) return ENOSYS_;
    DropRecord *head = active->w_drop_head;
    if (operation == 0) return head ? (i64)head->length : 0;
    if (operation != 1) return -22;
    if (!head) return 0;
    if (!address || capacity < (i64)head->length) return -34;
    memcpy((void *)(uintptr_t)address, head->bytes, head->length);
    i64 length = (i64)head->length;
    active->w_drop_head = head->next;
    if (!active->w_drop_head) active->w_drop_tail = NULL;
    active->w_drop_count--;
    free(head);
    return length;
}

/* Xlib·XIM과 창 자원은 UI 스레드에 남고 실행 순서는 HMJE 코어가 맡는다. */
static XWindowState *find_id(u64 id) {
    for (XWindowState *state = window_states; state; state = state->next)
        if (state->id == id) return state;
    return NULL;
}
static unsigned live_count(void) {
    unsigned count = 0;
    for (XWindowState *state = window_states; state; state = state->next)
        if (state->w_window && !state->closing) count++;
    return count;
}
static void destroy_active_window(void) {
    if (active->pointer_shape) { XFreeCursor(display, active->pointer_shape); active->pointer_shape = 0; }
    ax_bus_close(active);
    if (!cur_window) return;
    if (active->w_drag_source)
        xdnd_reply(active->w_drag_source, xdnd_finished, cur_window, 0);
    xdnd_clear_transfer(active);
    if (xic) { XDestroyIC(xic); xic = NULL; }
    if (active->w_backing) {
        XFreePixmap(display, active->w_backing); active->w_backing = 0;
        active->w_backing_width = active->w_backing_height = 0;
    }
    if (gc) { XFreeGC(display, gc); gc = 0; }
    Window xid = cur_window; cur_window = 0;
    XDestroyWindow(display, xid); XFlush(display);
    free(pixels); pixels = NULL;
    free(title); title = NULL;
    free(pointers.grown_records); pointers.grown_records = NULL;
    while (active->w_drop_head) {
        DropRecord *next = active->w_drop_head->next;
        free(active->w_drop_head); active->w_drop_head = next;
    }
    active->w_drop_tail = NULL;
    active->w_drop_count = 0;
    close_sent = 1;
}
static void release_window(u64 id) {
    XWindowState *target = find_id(id);
    if (!target) return;
    XWindowState *previous = active;
    active = target;
    destroy_active_window();
    XWindowState **link = &window_states;
    while (*link && *link != target) link = &(*link)->next;
    if (*link) *link = target->next;
    active = previous == target ? &main_state : previous;
    if (target == &main_state) memset(target, 0, sizeof(*target));
    else free(target);
}
static void sleep_ms(uint64_t milliseconds) {
    struct timespec delay = {(time_t)(milliseconds / 1000),
                             (long)(milliseconds % 1000) * 1000000L};
    nanosleep(&delay, NULL);
}
static i64 window_primitive_query(i64 a, i64 b) {
    window_core_ensure();
    if (b) {
        i64 result = hmje_window_core_configure((uintptr_t)g_window_core, (u64)b);
        if (result < 0) return result;
    }
    /* QUERY: MULTIPLE | QUITTING */
    if (((u64)a & 1) != 0) window_events_aware = 1;
    if (((u64)a & WINDOW_QUERY_CLOSE_REASON_EVENTS) != 0) close_reason_events = 1;
    return 1 | WINDOW_CAPABILITY_CLOSE_REASON | WINDOW_CAPABILITY_COROUTINES | (quit_requested ? 4 : 0);
}

static i64 window_primitive_contract_version(i64 a, i64 b) {
    (void)a;
    (void)b;
    return WINDOW_CONTRACT_VERSION;
}

static i64 window_primitive_close_reason(i64 a, i64 b) {
    (void)a;
    (void)b;
    return (i64)active->close_reason;
}

static i64 window_primitive_open(i64 a, i64 b) {
    window_core_ensure();
    i64 valid = hmje_window_core_validate_open((uintptr_t)g_window_core, (u64)a, (u64)b);
    if (valid < 0) return valid;
    if (!ensure_display()) return ENOSYS_;
    const u64 *descriptor = (const u64 *)(uintptr_t)a;
    if (points_to_pixels(descriptor[1]) > 16384 || points_to_pixels(descriptor[2]) > 16384 ||
        descriptor[6] > 4096 || (descriptor[6] && !descriptor[5])) return -22;
    XWindowState *opener = active;
    XWindowState *child = calloc(1, sizeof(*child));
    if (!child) return -12;
    child->id = next_window_id++;
    child->w_width = points_to_pixels(descriptor[1] ? descriptor[1] : 1180);
    child->w_height = points_to_pixels(descriptor[2] ? descriptor[2] : 860);
    child->w_title = calloc((size_t)descriptor[6] + 1, 1);
    if (!child->w_title) { free(child); return -12; }
    if (descriptor[6]) memcpy(child->w_title, (void *)(uintptr_t)descriptor[5], (size_t)descriptor[6]);
    active = child;
    if (!ensure_window()) { active = opener; free(child->w_title); free(child); return ENOSYS_; }
    if ((descriptor[9] & 1) != 0)
        XMoveWindow(display, cur_window, (int)(i64)descriptor[3], (int)(i64)descriptor[4]);
    else if (opener && opener->w_window && !child->had_saved_frame) {
        int x, y; Window ignored;
        child->center_unsaved = opener->closing;
        if (child->center_unsaved) {
            XTranslateCoordinates(display, opener->w_window, DefaultRootWindow(display),
                                  (int)opener->w_width / 2, (int)opener->w_height / 2,
                                  &child->opener_center_x, &child->opener_center_y, &ignored);
        } else if (XTranslateCoordinates(display, opener->w_window, DefaultRootWindow(display),
                                         32, 32, &x, &y, &ignored)) {
            XMoveWindow(display, cur_window, x, y);
        }
    }
    active = opener;
    return hmje_window_core_open((uintptr_t)g_window_core, child->id, (uintptr_t)descriptor);
}

static i64 window_primitive_close(i64 a, i64 b) {
    (void)b;
    /* CLOSE */
    XWindowState *target = a ? find_id((u64)a) : active;
    if (!target || !target->w_window) return -2;
    if (!target->closing) {
        XWindowAttributes frame;
        if (XGetWindowAttributes(display, target->w_window, &frame))
            hmje_persist_frame(target->id, frame.x, frame.y,
                               pixels_to_points(frame.width), pixels_to_points(frame.height));
        hmje_persist_close(target->id, quit_requested);
        target->closing = 1;
        XUnmapWindow(display, target->w_window);
        XWindowState *previous = active; active = target;
        push(KIND(9) | 4); active = previous;
    }
    return 0;
}

static i64 window_primitive_current(i64 a, i64 b) {
    (void)a;
    (void)b;
    return active->w_window ? (i64)active->id : 0; /* CURRENT */
}

static i64 window_primitive_policy(i64 a, i64 b) {
    (void)b;
    /* POLICY */
    u64 previous = last_window_policy;
    if (a == 1 || a == 2) last_window_policy = (u64)a;
    return (i64)previous;
}

static i64 window_primitive_count(i64 a, i64 b) {
    (void)a;
    (void)b;
    return (i64)live_count();
}

static i64 window_primitive_activate(i64 a, i64 b) {
    (void)b;
    /* ACTIVATE */
    XWindowState *target = find_id((u64)a);
    if (!target || !target->w_window || target->closing) return -2;
    pending_activation_id = target->id;
    XMapRaised(display, target->w_window);
    target->shown = 1;
    XFlush(display); return 0;
}

static i64 window_primitive_set_title(i64 a, i64 b) {
    /* SET_TITLE */
    XWindowState *target = find_id((u64)a);
    if (!target || !target->w_window || target->closing || !b) return -22;
    const u64 *value = (const u64 *)(uintptr_t)b;
    if (value[1] > 4096 || (value[1] && !value[0])) return -22;
    char *copy = calloc((size_t)value[1] + 1, 1);
    if (!copy) return -12;
    if (value[1]) memcpy(copy, (const void *)(uintptr_t)value[0], (size_t)value[1]);
    free(target->w_title);
    target->w_title = copy;
    set_window_title(target->w_window, copy);
    XFlush(display);
    return 0;
}

static i64 window_primitive_app_state(i64 a, i64 b) {
    (void)a;
    (void)b;
    /* APP_STATE */
    if (!display || !live_count()) return 3;
    Window focused = None;
    int revert = 0;
    XGetInputFocus(display, &focused, &revert);
    for (XWindowState *state = window_states; state; state = state->next) {
        if (!state->w_window || state->closing) continue;
        if (state->w_window == focused) return 1;
    }
    return 2;
}

static i64 window_primitive_is_open(i64 a, i64 b) {
    (void)b;
    /* IS_OPEN */
    XWindowState *target = find_id((u64)a);
    return target && target->w_window && !target->closing ? 1 : 0;
}

static i64 window_primitive_window_state(i64 a, i64 b) {
    (void)b;
    /* WINDOW_STATE */
    XWindowState *target = find_id((u64)a);
    if (!display || !target || !target->w_window || target->closing) return 2;
    return target->key_active ? 1 : 2;
}

/* RandR 1.5 monitor records; loaded optionally so old X11 hosts still run. */
typedef struct {
    Atom name; Bool primary, automatic; int noutput;
    int x, y, width, height, mwidth, mheight; XID *outputs;
} HmjeXRRMonitor;
static int main_has_fit;
static void window_monitor_bounds(long *left, long *top, unsigned *width, unsigned *height) {
    static void *library;
    static int loaded;
    if (!loaded) { loaded = 1; library = dlopen("libXrandr.so.2", RTLD_NOW | RTLD_LOCAL); }
    if (!library) return;
    HmjeXRRMonitor *(*get_monitors)(Display *, Window, Bool, int *) = dlsym(library, "XRRGetMonitors");
    void (*free_monitors)(HmjeXRRMonitor *) = dlsym(library, "XRRFreeMonitors");
    if (!get_monitors || !free_monitors) return;
    int count = 0;
    HmjeXRRMonitor *monitors = get_monitors(display, DefaultRootWindow(display), True, &count);
    if (!monitors || count <= 0) { if (monitors) free_monitors(monitors); return; }
    int selected = 0;
    for (int i = 0; i < count; i++) if (monitors[i].primary) selected = i;
    if (active && active->w_window && (active != &main_state || active->had_saved_frame || main_has_fit)) {
        XWindowAttributes attributes;
        int x = active->opener_center_x, y = active->opener_center_y;
        Window child;
        if ((active->center_unsaved && !active->had_saved_frame) ||
            (XGetWindowAttributes(display, active->w_window, &attributes) &&
             XTranslateCoordinates(display, active->w_window, DefaultRootWindow(display),
                                   attributes.width / 2, attributes.height / 2, &x, &y, &child))) {
            for (int i = 0; i < count; i++)
                if (x >= monitors[i].x && y >= monitors[i].y &&
                    x < monitors[i].x + monitors[i].width && y < monitors[i].y + monitors[i].height) selected = i;
        }
    }
    HmjeXRRMonitor m = monitors[selected];
    long right = *left + *width, bottom = *top + *height;
    if (*left < m.x) *left = m.x;
    if (*top < m.y) *top = m.y;
    if (right > m.x + m.width) right = m.x + m.width;
    if (bottom > m.y + m.height) bottom = m.y + m.height;
    if (right > *left && bottom > *top) { *width = (unsigned)(right - *left); *height = (unsigned)(bottom - *top); }
    else { *left = m.x; *top = m.y; *width = m.width; *height = m.height; }
    free_monitors(monitors);
}

static i64 window_primitive_visible_frame(i64 address, i64 length) {
    if (!display || !address || length < 32) return -22;
    int screen = DefaultScreen(display);
    long left = 0, top = 0;
    unsigned work_w = (unsigned)DisplayWidth(display, screen);
    unsigned work_h = (unsigned)DisplayHeight(display, screen);
    Atom work_atom = XInternAtom(display, "_NET_WORKAREA", True);
    if (work_atom != None) {
        Atom actual; int format; unsigned long count, after; unsigned char *data = NULL;
        if (XGetWindowProperty(display, RootWindow(display, screen), work_atom, 0, 4, False,
                               XA_CARDINAL, &actual, &format, &count, &after, &data) == Success &&
            format == 32 && count >= 4 && data != NULL) {
            unsigned long *v = (unsigned long *)data;
            left = (long)v[0]; top = (long)v[1];
            if (v[2] > 0 && v[2] <= 16384) work_w = (unsigned)v[2];
            if (v[3] > 0 && v[3] <= 16384) work_h = (unsigned)v[3];
        }
        if (data) XFree(data);
    }
    window_monitor_bounds(&left, &top, &work_w, &work_h);
    i64 *out = (i64 *)(uintptr_t)address;
    out[0] = (i64)((double)left * 65536.0 / host_scale_fixed); out[1] = (i64)((double)top * 65536.0 / host_scale_fixed);
    out[2] = pixels_to_points((int)work_w); out[3] = pixels_to_points((int)work_h);
    return 0;
}

static i64 window_primitive_fit_content(i64 a, i64 b) {
    (void)b;
    /* FIT_CONTENT: EWMH work area excludes panels/taskbars */
    if (!display || !active->w_window || !a) return -22;
    const u64 *size = (const u64 *)(uintptr_t)a;
    if (size[0] > 2 || size[1] > 2) return -22;

    i64 visible[4];
    if (window_primitive_visible_frame((i64)(uintptr_t)visible, sizeof(visible)) < 0) return -38;
    long left = (long)((double)visible[0] * host_scale_fixed / 65536.0), top = (long)((double)visible[1] * host_scale_fixed / 65536.0);
    unsigned work_w = points_to_pixels(visible[2]), work_h = points_to_pixels(visible[3]);
    unsigned width = cur_width, height = cur_height;
    if (!active->had_saved_frame && size[0] == 2) width = work_w;
    else if (size[0] != 2 && size[2] > 0) width = points_to_pixels(size[2]);
    if (!active->had_saved_frame && size[1] == 2) height = work_h;
    else if (size[1] != 2 && size[3] > 0) height = points_to_pixels(size[3]);
    unsigned min_w = points_to_pixels(b >= 64 && size[6] ? size[6] : 320);
    unsigned min_h = points_to_pixels(b >= 64 && size[7] ? size[7] : 240);
    if (size[0] == 2 || size[1] == 2) {
        if (!active->had_saved_frame && b >= 64) {
            if (size[0] == 2 && size[4]) width = points_to_pixels(size[4]) < work_w ? points_to_pixels(size[4]) : work_w;
            if (size[1] == 2 && size[5]) height = points_to_pixels(size[5]) < work_h ? points_to_pixels(size[5]) : work_h;
        }
        if (width < min_w) width = min_w;
        if (height < min_h) height = min_h;
    }
    if (width == 0 || height == 0 || width > 16384 || height > 16384) return -22;
    XWindowAttributes attributes;
    XGetWindowAttributes(display, cur_window, &attributes);
    int center = (active == &main_state || active->center_unsaved) && !active->had_saved_frame;
    active->center_unsaved = 0;
    int x = center ? (int)(left + ((long)work_w - width) / 2) : attributes.x;
    int y = center ? (int)(top + ((long)work_h - height) / 2) : attributes.y;
    XMoveResizeWindow(display, cur_window, x, y, width, height);
    if (active == &main_state) main_has_fit = 1;
    hmje_persist_frame(active->id, x, y, pixels_to_points((int)width), pixels_to_points((int)height));
    XSizeHints hints = {0};
    hints.flags = PMinSize; hints.min_width = min_w; hints.min_height = min_h;
    if (size[0] != 2 && size[1] != 2) {
        hints.flags = PMinSize | PMaxSize;
        hints.min_width = hints.max_width = (int)width;
        hints.min_height = hints.max_height = (int)height;
    }
    XSetWMNormalHints(display, cur_window, &hints);
    resize_surface(width, height);
    XFlush(display);
    return 0;
}

static i64 window_primitive_bind(i64 a, i64 b) {
    /* BIND */
    XWindowState *target = find_id((u64)a);
    if (!target || !target->w_window || !b) return -22;
    const u64 *data = (const u64 *)(uintptr_t)b;
    if (!hmje_policy_persist_bindvalid((uintptr_t)data)) return -22;
    hmje_persist_record *record = hmje_persist_bind(target->id, (const char *)(uintptr_t)data[0],
        (size_t)data[1], (const char *)(uintptr_t)data[2], (size_t)data[3], data[4] != 0);
    if (!record) return -12;
    if (record->has_frame && record->width > 0 && record->height > 0 &&
        points_to_pixels((u64)record->width) <= 16384 && points_to_pixels((u64)record->height) <= 16384) {
        target->had_saved_frame = 1;
        XMoveResizeWindow(display, target->w_window, record->x, record->y,
                          points_to_pixels((u64)record->width), points_to_pixels((u64)record->height));
        XWindowState *previous = active; active = target;
        resize_surface(points_to_pixels((u64)record->width), points_to_pixels((u64)record->height));
        active = previous;
    }
    if (getenv("HMJE_WINDOW_PERSIST_DEBUG"))
        fprintf(stderr, "x11-window: frame id=%llu restored=%d %d,%d %dx%d\n",
                (unsigned long long)target->id, target->had_saved_frame,
                record->x, record->y, record->width, record->height);
    return 0;
}

static i64 window_primitive_restore(i64 a, i64 b) {
    (void)b;
    /* RESTORE */
    if (!a) return -22;
    const u64 *data = (const u64 *)(uintptr_t)a;
    if (!hmje_policy_persist_restorevalid((uintptr_t)data)) return -22;
    return hmje_persist_restore((const char *)(uintptr_t)data[0], (size_t)data[1],
        (uint32_t)data[2], (char *)(uintptr_t)data[3], (size_t)data[4]);
}

static i64 window_primitive_finish(i64 a, i64 b) {
    (void)a; (void)b;
    window_core_ensure();
    return hmje_window_core_finish((uintptr_t)g_window_core);
}

static i64 window_primitive_run(i64 a, i64 b) {
    (void)a; (void)b;
    window_core_ensure();
    return hmje_window_core_run((uintptr_t)g_window_core);
}

static i64 window_primitive_quit_cancel(i64 a, i64 b) {
    (void)a;
    (void)b;
    quit_requested = 0; return 0; /* QUIT_CANCEL */
}

static i64 window_primitive_quit(i64 a, i64 b) {
    (void)a;
    (void)b;
    /* QUIT */
    quit_requested = 1;
    for (XWindowState *state = window_states; state; state = state->next) {
        if (!state->w_window) continue;
        XWindowState *previous = active; active = state;
        push(hmje_window_close_event(KIND(9) | 1 | 256, WINDOW_CLOSE_REASON_QUIT)); active = previous;
    }
    return 0;
}

static i64 window_primitive_started(i64 a, i64 b) {
    (void)a;
    window_core_ensure();
    return hmje_window_core_await((uintptr_t)g_window_core, 12, 0, (u64)b);
}

static i64 window_primitive_wait(i64 a, i64 b) {
    window_core_ensure();
    return hmje_window_core_await((uintptr_t)g_window_core, 11, (u64)a, (u64)b);
}

static i64 window_native_select(i64 a, i64 b) {
    (void)b; active = a ? find_id((u64)a) : &main_state;
    if (!active) active = &main_state;
    return 0;
}
static i64 window_native_pump(i64 a, i64 b) { (void)a; (void)b; pump(); return 0; }
static i64 window_native_clock(i64 a, i64 b) { (void)a; (void)b; return (i64)now_ms(); }
static i64 window_native_input(i64 a, i64 b) {
    (void)b; XWindowState *w = find_id((u64)a);
    return w && (w->ax_queue.read != w->ax_queue.write || w->w_event_head != w->w_event_tail ||
                 w->w_pointers.head != w->w_pointers.tail || w->w_resize_pending);
}
static i64 window_native_zero(i64 a, i64 b) { (void)a; (void)b; return 0; }
static i64 window_native_flags(i64 a, i64 b) {
    (void)a; (void)b; return (i64)((last_window_policy << 8) | (quit_requested ? 1 : 0));
}
static i64 window_native_block(i64 a, i64 b) { (void)b; sleep_ms((u64)a); return 0; }
static i64 window_native_release(i64 a, i64 b) { (void)b; release_window((u64)a); return 0; }

/* X11 cursorfont has no open/closed hand pair. Use the same native hand silhouettes as Win32. */
static Cursor window_hand_cursor(int closed) {
    static const unsigned char source[2][32] = {{0x60,0x0,0xa0,0x36,0xa0,0x2d,0xa0,0xad,0xa0,0x6d,0xa6,0x6d,0x29,0x0,0x32,0x0,0x4,0x80,0x8,0x80,0x8,0x40,0x10,0x40,0x10,0x20,0x20,0x20,0xe0,0x1f,0x0,0x0}, {0x0,0x0,0x0,0x0,0x0,0x0,0xe0,0x1f,0x90,0x24,0x88,0x44,0x4,0x80,0x4,0x80,0x8,0x80,0x8,0x80,0x10,0x40,0x10,0x40,0x20,0x20,0x20,0x20,0xe0,0x1f,0x0,0x0}};
    static const unsigned char mask[2][32] = {{0x60,0x0,0xe0,0x36,0xe0,0x3f,0xe0,0xbf,0xe0,0xff,0xe6,0xff,0xef,0xff,0xfe,0xff,0xfc,0xff,0xf8,0xff,0xf8,0x7f,0xf0,0x7f,0xf0,0x3f,0xe0,0x3f,0xe0,0x1f,0x0,0x0}, {0x0,0x0,0x0,0x0,0x0,0x0,0xe0,0x1f,0xf0,0x3f,0xf8,0x7f,0xfc,0xff,0xfc,0xff,0xf8,0xff,0xf8,0xff,0xf0,0x7f,0xf0,0x7f,0xe0,0x3f,0xe0,0x3f,0xe0,0x1f,0x0,0x0}};
    Pixmap image = XCreateBitmapFromData(display, DefaultRootWindow(display), (const char *)source[closed], 16, 16);
    Pixmap opaque = XCreateBitmapFromData(display, DefaultRootWindow(display), (const char *)mask[closed], 16, 16);
    if (!image || !opaque) {
        if (image) XFreePixmap(display, image);
        if (opaque) XFreePixmap(display, opaque);
        return 0;
    }
    XColor black = {0}, white = {0};
    white.red = white.green = white.blue = 65535;
    Cursor result = XCreatePixmapCursor(display, image, opaque, &black, &white, 7, 7);
    XFreePixmap(display, image); XFreePixmap(display, opaque);
    return result;
}

static i64 window_primitive_pointer_shape(i64 window_id, i64 shape) {
    XWindowState *window = window_id ? find_id((u64)window_id) : active;
    if (!display || !window || !window->w_window || shape < 1 || shape > 7) return -22;
    if (window->pointer_shape_kind == shape) return 0;
    unsigned names[] = {0, XC_left_ptr, XC_hand2, XC_xterm, XC_sb_h_double_arrow,
        XC_sb_v_double_arrow};
    Cursor cursor = shape >= 6 ? window_hand_cursor(shape == 7) : XCreateFontCursor(display, names[shape]);
    if (!cursor) return -38;
    if (window->key_active) XDefineCursor(display, window->w_window, cursor);
    if (window->pointer_shape) XFreeCursor(display, window->pointer_shape);
    window->pointer_shape = cursor;
    window->pointer_shape_kind = shape;
    XFlush(display);
    return 0;
}

static const hmje_window_primitive *window_primitives(void) {
    static const hmje_window_primitive primitives[HMJE_WINDOW_NATIVE_SLOTS] = {
        [0] = window_primitive_query,
        [1] = window_primitive_open,
        [2] = window_primitive_close,
        [3] = window_primitive_current,
        [4] = window_primitive_policy,
        [5] = window_primitive_count,
        [6] = window_primitive_activate,
        [7] = window_primitive_finish,
        [8] = window_primitive_run,
        [9] = window_primitive_quit_cancel,
        [10] = window_primitive_quit,
        [11] = window_primitive_wait,
        [12] = window_primitive_started,
        [13] = window_primitive_set_title,
        [14] = window_primitive_app_state,
        [15] = window_primitive_is_open,
        [16] = window_primitive_fit_content,
        [17] = window_primitive_bind,
        [18] = window_primitive_restore,
        [21] = window_primitive_window_state,
        [22] = window_primitive_contract_version,
        [23] = window_primitive_close_reason,
        [24] = hmje_window_frame_start,
        [25] = window_native_select,
        [26] = window_native_pump,
        [27] = window_native_clock,
        [28] = window_native_input,
        [29] = window_native_zero,
        [30] = window_native_zero,
        [31] = window_native_flags,
        [32] = window_native_block,
        [33] = window_native_release,
        [34] = window_native_zero,
        [35] = window_primitive_pointer_shape,
        [36] = window_primitive_visible_frame,
    };
    return primitives;
}
i64 hmje_posix_ui_window(i64 operation, i64 a, i64 b) {
    return hmje_window_dispatch(window_primitives(), HMJE_WINDOW_NATIVE_SLOTS, operation, a, b);
}

#include "posix_host_x11_url.inc"
