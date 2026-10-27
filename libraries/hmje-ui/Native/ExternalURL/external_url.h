#ifndef HMJE_EXTERNAL_URL_H
#define HMJE_EXTERNAL_URL_H
#include <stdint.h>
/* Hands one absolute http(s) URL (UTF-8, not NUL-terminated) to the platform
 * browser. Returns 1 when the request was dispatched, 0 when the URL was
 * rejected or the platform has no browser. Linux additionally returns negative errno on invalid input or failed hand-off.
 * Linux waits at most 5s for xdg-open; -110 means unconfirmed hand-off.
 * A detached worker collects the child even after timeout. */
int64_t hmje_ui_open_external_url(const uint8_t *bytes, uint64_t length);
#endif
