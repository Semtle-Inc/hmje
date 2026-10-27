#ifndef HMJE_WINDOW_CLOSE_REASON_H
#define HMJE_WINDOW_CLOSE_REASON_H
#include "hmje_platform_contract.h"
#include <stdint.h>
static uint64_t hmje_window_close_event(uint64_t event, uint64_t reason) {
    return event | (reason << INPUT_WINDOW_CLOSE_REASON_SHIFT);
}
static uint64_t hmje_window_close_decode(uint64_t event, uint64_t *reason, int extended) {
    *reason = 0;
    if ((event >> 56) == 9 && (event & INPUT_WINDOW_EVENT_MASK) == INPUT_WINDOW_EVENT_CLOSE_REQUEST) {
        *reason = (event >> INPUT_WINDOW_CLOSE_REASON_SHIFT) & INPUT_WINDOW_CLOSE_REASON_MASK;
        if (!extended) event &= ~((uint64_t)INPUT_WINDOW_CLOSE_REASON_MASK << INPUT_WINDOW_CLOSE_REASON_SHIFT);
    }
    return event;
}
#endif
