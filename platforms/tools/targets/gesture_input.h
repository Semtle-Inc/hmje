#ifndef HMJE_GESTURE_INPUT_H
#define HMJE_GESTURE_INPUT_H
#include <stdint.h>
#include <stddef.h>
/* L2 POD v1. Coordinates/deltas are logical points, rotation is clockwise degrees.
 * IEEE754 doubles preserve fractional scroll data. No recognizer state in L1. */
#include "hmje_platform_contract.h"

typedef struct hmje_gesture_record {
    uint64_t size, version, kind, phase, momentum_phase, flags;
    double x, y;
    uint64_t time_us;
    double value, value_y, pressure;
    uint64_t stage, reserved[3];
} hmje_gesture_record;
_Static_assert(sizeof(hmje_gesture_record) == HMJE_GESTURE_RECORD_SIZE, "gesture ABI");
_Static_assert(offsetof(hmje_gesture_record, x) == 48, "gesture coordinates");
_Static_assert(offsetof(hmje_gesture_record, value) == 72, "gesture value");
_Static_assert(offsetof(hmje_gesture_record, stage) == 96, "gesture pressure stage");
int64_t hmje_plat_gesture_supported(void);
int64_t hmje_plat_gesture_poll(void *out, uint64_t length);
#endif
