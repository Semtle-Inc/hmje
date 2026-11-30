/*
 * ios_surface_state.h — iOS CPU 표면(백버퍼·기하)의 스레드 소유권.
 *
 * 렌더 스레드(HMJE pthread)가 표면을 소유한다. g_backbuffer·g_width·g_height·
 * g_pitch·g_scale을 바꾸고 해제하는 것은 그 스레드뿐이다. UIKit 주 스레드는
 * layoutSubviews에서 "지금 뷰가 원하는 기하"를 g_layout_*에 게시만 하고,
 * 렌더 스레드가 다음 입력 poll에서 그것을 받아 새 백버퍼로 바꾼다(Apple
 * 관례: 렌더 자원 교체는 렌더 스레드가). 그래서 blit/present는 잠금 없이
 * 자기 소유 버퍼를 쓰고, 한 프레임 안의 blit들이 늘 같은 기하를 본다.
 *
 * g_surface_lock은 두 가지만 지킨다.
 *   1. g_layout_* 게시와 읽기.
 *   2. 교체·해제 대 주 스레드 판독(Metal이 없을 때의 drawRect): 주 스레드는
 *      잠금을 쥔 채 g_backbuffer를 읽고, 렌더 스레드는 잠금 안에서 바꾼 뒤
 *      잠금 밖에서 옛 버퍼를 푼다.
 * 렌더 스레드는 이 잠금을 쥔 채 주 스레드로 dispatch_sync하지 않는다(교착 방지).
 */
#ifndef HMJE_IOS_SURFACE_STATE_H
#define HMJE_IOS_SURFACE_STATE_H

#include <os/lock.h>
#include <stdint.h>
#include <stdlib.h>

/* 렌더 스레드 소유. 시작(scene 연결, 렌더 스레드가 g_launch_sem을 기다리는 동안)
 * 이후에는 렌더 스레드만 쓴다. 주 스레드는 잠금 안에서만 읽는다. */
static uint64_t g_width = 0;
static uint64_t g_height = 0;
static uint64_t g_pitch = 0;
static uint64_t g_scale = 1;
/* canonical 0x00RRGGBB, LE u32 per pixel. CPU가 계속 갱신하는 완전한 현재
 * 프레임이다. Metal 업로드 메모리와 분리해야 present가 반환된 직후 다음
 * dirty blit이 들어와도 이미 커밋된 GPU 읽기와 경합하지 않는다. */
static unsigned char *g_backbuffer = NULL;

/* 주 스레드가 게시하는 뷰 기하(물리 픽셀). 주 스레드가 유일한 기록자라
 * 주 스레드 자신은 잠금 없이 읽어도 된다(터치 좌표·안전 영역 배율). */
static uint64_t g_layout_width = 0;
static uint64_t g_layout_height = 0;
static uint64_t g_layout_scale = 1;

static os_unfair_lock g_surface_lock = OS_UNFAIR_LOCK_INIT;

/* scene 연결 때 한 번: 렌더 스레드가 시작을 기다리는 동안 주 스레드가 첫 표면을
 * 만든다. 성공하면 1. */
static int hmje_ios_surface_init(uint64_t width, uint64_t height, uint64_t scale) {
    if (scale < 1) scale = 1;
    unsigned char *pixels = calloc(1, (size_t)(width * 4 * height));
    os_unfair_lock_lock(&g_surface_lock);
    g_layout_width = width;
    g_layout_height = height;
    g_layout_scale = scale;
    g_scale = scale;
    g_width = width;
    g_height = height;
    g_pitch = width * 4;
    g_backbuffer = pixels;
    os_unfair_lock_unlock(&g_surface_lock);
    return pixels != NULL;
}

/* 주 스레드: 뷰가 원하는 기하를 게시한다. 바뀌었으면 1(호출자가 drawable 크기를 맞춘다). */
static int hmje_ios_surface_publish_layout(uint64_t width, uint64_t height, uint64_t scale) {
    if (scale < 1) scale = 1;
    if (width == 0 || height == 0) return 0;
    if (width == g_layout_width && height == g_layout_height && scale == g_layout_scale) return 0;
    os_unfair_lock_lock(&g_surface_lock);
    g_layout_width = width;
    g_layout_height = height;
    g_layout_scale = scale;
    os_unfair_lock_unlock(&g_surface_lock);
    return 1;
}

/* 렌더 스레드: 게시된 기하가 현재 표면과 다르면 새 백버퍼로 바꾼다. 바꿨으면 1.
 * 할당이 실패하면 이전 표면을 그대로 두고 다음 poll에 다시 시도한다. */
static int hmje_ios_surface_apply_pending(void) {
    os_unfair_lock_lock(&g_surface_lock);
    uint64_t width = g_layout_width, height = g_layout_height, scale = g_layout_scale;
    os_unfair_lock_unlock(&g_surface_lock);
    if (width == 0 || height == 0) return 0;
    if (width == g_width && height == g_height && scale == g_scale) return 0;
    /* The canonical CPU canvas must never alias an in-flight Metal upload.
     * SoftwarePresentPool owns per-frame staging buffers, so resize replaces
     * only this CPU allocation regardless of whether Metal is available. */
    unsigned char *pixels = calloc(1, (size_t)(width * 4 * height));
    if (pixels == NULL) return 0;
    os_unfair_lock_lock(&g_surface_lock);
    unsigned char *old = g_backbuffer;
    g_backbuffer = pixels;
    g_width = width;
    g_height = height;
    g_pitch = width * 4;
    g_scale = scale;
    os_unfair_lock_unlock(&g_surface_lock);
    free(old);
    return 1;
}

#endif
