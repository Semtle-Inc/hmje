#include "file_dialog_mobile.h"
int64_t hmje_ui_file_request_start(int64_t action) { return action==1 || action==2 ? -2 : -1; }
int64_t hmje_ui_file_request_poll(int64_t token, uint8_t *out, uint64_t cap, uint64_t *written) {
    (void)token; if (written) *written=0; return out && cap && written ? -2 : -1;
}
int64_t hmje_ui_file_request_fd(int64_t token) { (void)token; return -2; }
int64_t hmje_ui_file_request_release(int64_t token) { (void)token; return -2; }
