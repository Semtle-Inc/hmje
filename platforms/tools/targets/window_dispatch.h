/* HMJE 공통 디스패처와 네이티브 창 원시 함수 사이의 호출 접착. */
#ifndef HMJE_WINDOW_DISPATCH_H
#define HMJE_WINDOW_DISPATCH_H
#include <stdint.h>
#include "host_policy_symbols.h"
typedef int64_t (*hmje_window_primitive)(int64_t, int64_t);
_Static_assert(sizeof(hmje_window_primitive) == 8, "window primitive ABI");
static int64_t hmje_window_dispatch(const hmje_window_primitive *table, uint64_t count,
                                    int64_t operation, int64_t a, int64_t b) {
    hmje_window_primitive selected = 0;
    int64_t status = hmje_policy_window_resolve((uintptr_t)table, count, operation,
                                               a, b, (uintptr_t)&selected);
    if (status < 0) return status;
    return selected(a, b);
}
#endif
