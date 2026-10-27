#ifndef HMJE_UI_FILE_DIALOG_MOBILE_H
#define HMJE_UI_FILE_DIALOG_MOBILE_H
#include <stdint.h>
/* Calls may come from a rendering thread; UIKit calls marshal to main,
 * Android UI launch is posted. One live request; start returns positive token,
 * -6 busy, -1 bad action, -2 unavailable. action 1=open, 2=create empty document.
 * Poll: 2=pending, 1=selected, 0=cancelled, negatives as desktop ABI.
 * Poll never consumes: short buffers can retry; non-success writes no bytes.
 * Locator is an exact URL (content:// on Android), NEVER a filesystem path.
 * The token owns iOS security scope and the open fd. Android receives a
 * transient URI grant (OS task lifetime; it can outlive release).
 * fd is borrowed, only valid after selection until release, never close it.
 * No persisted URI grant/bookmark; release invalidates the request and access.
 * iOS also dismisses pending UI. Android SAF UI is user controlled: after a
 * pending release, start stays busy until the user closes that UI; its late
 * result is discarded without opening a descriptor.
 * No API access after release, even if the OS grant still exists.
 * Release is mandatory even after cancellation/error; stale tokens fail -1.
 * Legacy synchronous API remains explicitly unsupported on mobile. */
int64_t hmje_ui_file_request_start(int64_t action);
int64_t hmje_ui_file_request_poll(int64_t token, uint8_t *out, uint64_t cap, uint64_t *written);
int64_t hmje_ui_file_request_fd(int64_t token);
int64_t hmje_ui_file_request_release(int64_t token);
#endif
