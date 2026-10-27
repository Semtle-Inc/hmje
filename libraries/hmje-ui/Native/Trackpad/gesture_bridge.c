#include <stdint.h>
#include <string.h>
#if defined(__APPLE__) && !defined(HMJE_GESTURE_STUB)
#include <dlfcn.h>
#endif
int64_t hmje_ui_gesture_supported(void) {
#if defined(__APPLE__) && !defined(HMJE_GESTURE_STUB)
    int64_t (*query)(void) = (int64_t (*)(void))dlsym(RTLD_DEFAULT, "hmje_plat_gesture_supported");
    if (query) return query();
#endif
    return 0;
}
int64_t hmje_ui_gesture_poll(void *out, uint64_t length) {
#if defined(__APPLE__) && !defined(HMJE_GESTURE_STUB)
    int64_t (*read)(void *, uint64_t) = (int64_t (*)(void *, uint64_t))dlsym(RTLD_DEFAULT, "hmje_plat_gesture_poll");
    if (read) return read(out, length);
#endif
    (void)out; (void)length;
    return -38;
}
/* POD load only; interpretation/state belongs to HMJE. */
double hmje_ui_gesture_real(const void *record, uint64_t slot) {
    double result = 0;
    if (slot == 6 || slot == 7 || slot == 9 || slot == 10 || slot == 11)
        memcpy(&result, (const unsigned char *)record + slot * 8, 8);
    return result;
}
