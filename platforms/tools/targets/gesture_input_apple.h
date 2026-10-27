#ifndef HMJE_GESTURE_INPUT_APPLE_H
#define HMJE_GESTURE_INPUT_APPLE_H
#import <AppKit/AppKit.h>
#include "gesture_input.h"
#include <string.h>
static uint64_t hmje_gesture_phase(NSEventPhase phase) {
    uint64_t result = 0;
    if (phase & NSEventPhaseBegan) result |= HMJE_GESTURE_BEGAN;
    if (phase & NSEventPhaseChanged) result |= HMJE_GESTURE_CHANGED;
    if (phase & NSEventPhaseEnded) result |= HMJE_GESTURE_ENDED;
    if (phase & NSEventPhaseCancelled) result |= HMJE_GESTURE_CANCELLED;
    if (phase & NSEventPhaseMayBegin) result |= HMJE_GESTURE_MAY_BEGIN;
    if (phase & NSEventPhaseStationary) result |= HMJE_GESTURE_STATIONARY;
    return result;
}
/* Called both by the host monitor and the test's NSEvent subclass. Accessors
 * are selected by type: reading pressure/tablet payload on scroll can throw. */
static int hmje_gesture_from_event(NSEvent *event, NSView *view, hmje_gesture_record *r) {
    memset(r, 0, sizeof(*r));
    switch (event.type) {
        case NSEventTypeMagnify: r->kind = HMJE_GESTURE_MAGNIFY; r->value = event.magnification; break;
        case NSEventTypeRotate: r->kind = HMJE_GESTURE_ROTATE; r->value = -event.rotation; break;
        case NSEventTypeScrollWheel:
            r->kind = HMJE_GESTURE_PAN;
            r->value = event.scrollingDeltaX; r->value_y = event.scrollingDeltaY;
            r->momentum_phase = hmje_gesture_phase(event.momentumPhase);
            if (event.hasPreciseScrollingDeltas) r->flags |= HMJE_GESTURE_PRECISE;
            if (event.isDirectionInvertedFromDevice) r->flags |= HMJE_GESTURE_INVERTED;
            break;
        case NSEventTypeSmartMagnify: r->kind = HMJE_GESTURE_SMART_ZOOM; break;
        case NSEventTypeSwipe: r->kind = HMJE_GESTURE_SWIPE; r->value = -event.deltaX; r->value_y = -event.deltaY; break;
        case NSEventTypePressure: r->kind = HMJE_GESTURE_PRESSURE; r->pressure = event.pressure; r->stage = event.stage; break;
        default: return 0;
    }
    r->size = sizeof(*r); r->version = HMJE_GESTURE_RECORD_VERSION;
    if (r->kind != HMJE_GESTURE_SMART_ZOOM && r->kind != HMJE_GESTURE_SWIPE)
        r->phase = hmje_gesture_phase(event.phase);
    NSPoint p = [view convertPoint:event.locationInWindow fromView:nil];
    r->x = p.x; r->y = view.isFlipped ? p.y : view.bounds.size.height - p.y;
    r->time_us = (uint64_t)(event.timestamp * 1000000.0);
    return 1;
}
#endif
