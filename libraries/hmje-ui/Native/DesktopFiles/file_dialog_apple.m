#import <AppKit/AppKit.h>
#import <Foundation/Foundation.h>
#include <string.h>
#include "file_dialog.h"
#include "file_dialog_pending.c"

#ifdef HMJE_UI_FILE_DIALOG_TEST_FAKE
/* Contract tests only: stands in for the panel so results of any size can be
 * delivered without a window. Compiled in solely by -DHMJE_UI_FILE_DIALOG_TEST_FAKE. */
static int fake_active;
static int64_t fake_status;
static NSData *fake_bytes;

/* status 1 delivers `count` paths of exactly `path_bytes` bytes each (joined by
 * NUL). The first one is "/tmp/한글.txt" in decomposed (NFD) form padded with
 * 'a' before the extension. Other statuses are returned as they are. */
int64_t hmje_ui_file_dialog_test_fake(int64_t status, int64_t count, uint64_t path_bytes) {
    fake_active = 1;
    fake_status = status;
    fake_bytes = nil;
    if (status != 1) return 0;
    NSMutableData *joined = [NSMutableData data];
    NSString *head = [@"/tmp/한글" decomposedStringWithCanonicalMapping];
    for (int64_t i = 0; i < count; ++i) {
        NSMutableData *one = [NSMutableData data];
        NSString *prefix = i == 0 ? head : [NSString stringWithFormat:@"/tmp/f%lld-", (long long)i];
        NSData *prefix_bytes = [prefix dataUsingEncoding:NSUTF8StringEncoding];
        [one appendData:prefix_bytes];
        const char *tail = ".txt";
        if (path_bytes < one.length + 4) return -1;
        NSUInteger fill = (NSUInteger)path_bytes - one.length - 4;
        NSMutableData *pad = [NSMutableData dataWithLength:fill];
        memset(pad.mutableBytes, 'a', fill);
        [one appendData:pad];
        [one appendBytes:tail length:4];
        if (i) { uint8_t zero = 0; [joined appendBytes:&zero length:1]; }
        [joined appendData:one];
    }
    fake_bytes = [joined copy];
    return 0;
}
#endif

int64_t hmje_ui_file_dialog_supported(void) { return 1; }

/* Joins the chosen URLs as absolute UTF-8 paths separated by NUL and delivers them. */
static int64_t deliver_urls(NSArray<NSURL *> *urls, uint8_t *output,
                            uint64_t capacity, uint64_t *written) {
    NSMutableData *joined = [NSMutableData data];
    for (NSURL *url in urls) {
        NSString *path = url.path;
        if (!path || !path.isAbsolutePath) return -2;
        NSData *bytes = [path dataUsingEncoding:NSUTF8StringEncoding];
        if (!bytes || !bytes.length) return -2;
        if (joined.length) { uint8_t zero = 0; [joined appendBytes:&zero length:1]; }
        [joined appendData:bytes];
    }
    if (!joined.length) return -2;
    return hmje_ui_pending_deliver(joined.bytes, joined.length, output, capacity, written);
}

#ifdef HMJE_UI_FILE_DIALOG_TEST_FAKE
static int64_t deliver_fake(uint8_t *output, uint64_t capacity, uint64_t *written) {
    fake_active = 0;
    if (fake_status != 1) return fake_status;
    if (!fake_bytes.length) return -2;
    return hmje_ui_pending_deliver(fake_bytes.bytes, fake_bytes.length, output, capacity, written);
}
#endif

int64_t hmje_ui_choose_file(int64_t action, uint8_t *output,
                            uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (action != 1 && action != 2 && action != 3)) return -1;
    hmje_ui_pending_clear();
#ifdef HMJE_UI_FILE_DIALOG_TEST_FAKE
    if (fake_active) return deliver_fake(output, capacity, written);
#endif
    if (![NSThread isMainThread]) return -2;
    @autoreleasepool {
        NSSavePanel *panel;
        if (action == 1 || action == 3) {
            NSOpenPanel *open = [NSOpenPanel openPanel];
            open.canChooseFiles = YES;
            open.canChooseDirectories = NO;
            open.allowsMultipleSelection = action == 3;
            panel = open;
        } else {
            panel = [NSSavePanel savePanel];
        }
        NSModalResponse result = [panel runModal];
        if (result != NSModalResponseOK) return 0;
        NSArray<NSURL *> *urls = action == 3 ? ((NSOpenPanel *)panel).URLs
                                             : (panel.URL ? @[panel.URL] : @[]);
        return deliver_urls(urls, output, capacity, written);
    }
}

int64_t hmje_ui_choose_folder(const uint8_t *initial, uint64_t initial_length,
                              const uint8_t *prompt, uint64_t prompt_length,
                              uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (initial_length && !initial) ||
        (prompt_length && !prompt)) return -1;
    hmje_ui_pending_clear();
#ifdef HMJE_UI_FILE_DIALOG_TEST_FAKE
    if (fake_active) return deliver_fake(output, capacity, written);
#endif
    if (![NSThread isMainThread]) return -2;
    @autoreleasepool {
        NSOpenPanel *panel = [NSOpenPanel openPanel];
        panel.canChooseDirectories = YES;
        panel.canChooseFiles = NO;
        panel.canCreateDirectories = YES;
        panel.allowsMultipleSelection = NO;
        if (initial_length) {
            NSString *path = [[NSString alloc] initWithBytes:initial length:(NSUInteger)initial_length encoding:NSUTF8StringEncoding];
            if (!path || !path.isAbsolutePath) return -1;
            panel.directoryURL = [NSURL fileURLWithPath:path isDirectory:YES];
        }
        if (prompt_length) {
            NSString *label = [[NSString alloc] initWithBytes:prompt length:(NSUInteger)prompt_length encoding:NSUTF8StringEncoding];
            if (!label) return -1;
            panel.prompt = label;
        }
        if ([panel runModal] != NSModalResponseOK) return 0;
        return deliver_urls(panel.URL ? @[panel.URL] : @[], output, capacity, written);
    }
}

#include "file_dialog_async_stub.c"
