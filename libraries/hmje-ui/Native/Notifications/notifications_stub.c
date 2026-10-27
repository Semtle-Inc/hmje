/* 알림 외부 구현이 없는 대상(semtleOS)과, 표준 L1이 대신 구현하는 Linux에서 링크만 채운다. 기능 비트는 0이고
 * 모든 연산은 정규 미지원 -38(ENOSYS)이다. Linux의 HMJE 래퍼는 이 함수를 부르지 않고 표준 L1(D-Bus)을 쓴다. */
#include <stdint.h>
void hmje_async_complete_u64(uint64_t token, int32_t status, uint64_t value);
uint64_t hmje_plat_notification_supported(void) { return 0; }
void hmje_ui_notification_request_async(uint64_t token) {
    hmje_async_complete_u64(token, 38, 0);
}
void hmje_ui_notification_click_wait_async(uint64_t token) {
    hmje_async_complete_u64(token, 38, 0);
}
void hmje_ui_notification_post_async(const uint8_t *title, uint64_t title_length,
    const uint8_t *body, uint64_t body_length, const uint8_t *identifier,
    uint64_t identifier_length, uint64_t token) {
    (void)title; (void)title_length; (void)body; (void)body_length;
    (void)identifier; (void)identifier_length;
    hmje_async_complete_u64(token, 38, 0);
}
int64_t hmje_ui_notification_click_next(uint8_t *output, uint64_t capacity, uint64_t *written) {
    (void)output; (void)capacity;
    if (written) *written = 0;
    return -38;
}
int64_t hmje_ui_notification_badge(int64_t number) { (void)number; return -38; }
