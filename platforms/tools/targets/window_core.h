/* 창 공통 코어의 caller 소유 POD와 scalar factory 호출 ABI. */
#ifndef HMJE_WINDOW_CORE_H
#define HMJE_WINDOW_CORE_H
#include "window_dispatch.h"
enum { HMJE_WINDOW_CORE_WORDS = 13, HMJE_WINDOW_NATIVE_SLOTS = 35 };
_Static_assert(HMJE_WINDOW_CORE_WORDS * sizeof(uint64_t) == 104, "window core ABI");
static int64_t hmje_window_frame_start(int64_t entry, int64_t argument) {
    return (int64_t)(uintptr_t)((void *(*)(uint64_t))(uintptr_t)entry)((uint64_t)argument);
}
#endif
