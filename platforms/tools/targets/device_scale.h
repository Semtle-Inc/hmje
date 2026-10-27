#ifndef HMJE_DEVICE_SCALE_H
#define HMJE_DEVICE_SCALE_H
#include <stdint.h>
/* Smallest logical extent whose snapped end covers all device pixels.
 * This matches HmjeGraphics' inverse viewport boundary, including odd sizes. */
static inline uint64_t hmje_device_point_extent(uint64_t pixels, uint64_t fixed) {
    if (!pixels || !fixed) return 0;
    uint64_t last = pixels - 1;
    return last / fixed * 65536 + (last % fixed * 65536 + 32767) / fixed + 1;
}
#endif
