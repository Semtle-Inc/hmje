/* Shared by every file_dialog_<platform> source (included once per target; the
 * two helpers are internal, not part of the HMJE ABI).
 * Holds the native-owned copy of the last selection that did not fit the
 * caller's buffer, so hmje_ui_choose_take can hand it over without reopening
 * the dialog. It never holds HMJE memory. UI thread only (like the pickers). */
#include <stdlib.h>
#include <string.h>
#include "file_dialog.h"

static uint8_t *hmje_ui_pending_data;
static uint64_t hmje_ui_pending_length;

void hmje_ui_pending_clear(void) {
    free(hmje_ui_pending_data);
    hmje_ui_pending_data = NULL;
    hmje_ui_pending_length = 0;
}

/* Delivers a finished selection (length > 0). Fits: copy, 1. Too long: keep a
 * native copy for hmje_ui_choose_take, report the needed bytes, -3. No memory
 * to keep it: -4. *written is 0 on every status except 1 and -3. */
int64_t hmje_ui_pending_deliver(const uint8_t *data, uint64_t length,
                                uint8_t *output, uint64_t capacity,
                                uint64_t *written) {
    hmje_ui_pending_clear();
    *written = 0;
    if (length <= capacity) {
        memcpy(output, data, (size_t)length);
        *written = length;
        return 1;
    }
    if (length > (uint64_t)SIZE_MAX) return -4;
    hmje_ui_pending_data = (uint8_t *)malloc((size_t)length);
    if (!hmje_ui_pending_data) return -4;
    memcpy(hmje_ui_pending_data, data, (size_t)length);
    hmje_ui_pending_length = length;
    *written = length;
    return -3;
}

int64_t hmje_ui_choose_take(uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || !hmje_ui_pending_data) return -1;
    if (hmje_ui_pending_length > capacity) {
        *written = hmje_ui_pending_length;
        return -3;
    }
    memcpy(output, hmje_ui_pending_data, (size_t)hmje_ui_pending_length);
    *written = hmje_ui_pending_length;
    hmje_ui_pending_clear();
    return 1;
}

int64_t hmje_ui_choose_discard(void) {
    hmje_ui_pending_clear();
    return 0;
}
