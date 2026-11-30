#import <UIKit/UIKit.h>
#import <UniformTypeIdentifiers/UniformTypeIdentifiers.h>
#include "file_dialog.h"
#include "file_dialog_mobile.h"
#include "file_dialog_pending.c"
#include <fcntl.h>
#include <unistd.h>

@interface HmjeFileRequest : NSObject <UIDocumentPickerDelegate>
@property(nonatomic) int64_t token;
@property(nonatomic) int64_t status;
@property(nonatomic) int fd;
@property(nonatomic) int action;
@property(nonatomic) BOOL scoped;
@property(nonatomic,strong) NSURL *url;
@property(nonatomic,strong) NSURL *temporary;
@property(nonatomic,strong) UIDocumentPickerViewController *picker;
@end
static HmjeFileRequest *request;
static int64_t sequence;
@implementation HmjeFileRequest
- (void)documentPickerWasCancelled:(UIDocumentPickerViewController *)controller {
    (void)controller; if (request == self) self.status = 0;
}
- (void)documentPicker:(UIDocumentPickerViewController *)controller didPickDocumentsAtURLs:(NSArray<NSURL *> *)urls {
    (void)controller;
    if (request != self || self.status != 2) return;
    self.url = urls.firstObject;
    if (!self.url) { self.status = -2; return; }
    self.scoped = [self.url startAccessingSecurityScopedResource];
    /* Local sandbox URLs may not require scope. open() remains authoritative. */
    self.fd = open(self.url.fileSystemRepresentation, O_RDWR | O_CLOEXEC);
    if (self.fd < 0 && self.action == 1) self.fd = open(self.url.fileSystemRepresentation, O_RDONLY | O_CLOEXEC);
    self.status = self.fd >= 0 ? 1 : -2;
}
@end
static UIViewController *presenter(void) {
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (scene.activationState != UISceneActivationStateForegroundActive || ![scene isKindOfClass:UIWindowScene.class]) continue;
        for (UIWindow *window in ((UIWindowScene *)scene).windows) {
            if (!window.isKeyWindow) continue;
            UIViewController *vc = window.rootViewController;
            while (vc.presentedViewController) vc = vc.presentedViewController;
            return vc;
        }
    }
    return nil;
}
int64_t hmje_ui_file_request_start(int64_t action) {
    if (!NSThread.isMainThread) {
        __block int64_t result;
        dispatch_sync(dispatch_get_main_queue(), ^{ result = hmje_ui_file_request_start(action); });
        return result;
    }
    if (!NSThread.isMainThread || (action != 1 && action != 2)) return -1;
    if (request) return -6;
    UIViewController *vc = presenter(); if (!vc || vc.isBeingDismissed) return -2;
    HmjeFileRequest *r = [HmjeFileRequest new]; r.fd = -1; r.status = 2; r.action = (int)action;
    if (sequence == INT64_MAX) return -2;
    r.token = ++sequence;
    if (action == 1) r.picker = [[UIDocumentPickerViewController alloc] initForOpeningContentTypes:@[UTTypeItem] asCopy:NO];
    else {
        r.temporary = [NSURL fileURLWithPath:[NSTemporaryDirectory() stringByAppendingPathComponent:[NSUUID.UUID.UUIDString stringByAppendingString:@".txt"]]];
        if (![[NSData data] writeToURL:r.temporary options:NSDataWritingAtomic error:nil]) return -2;
        r.picker = [[UIDocumentPickerViewController alloc] initForExportingURLs:@[r.temporary] asCopy:YES];
    }
    r.picker.delegate = r; r.picker.allowsMultipleSelection = NO;
    request = r; [vc presentViewController:r.picker animated:YES completion:nil];
    return r.token;
}
int64_t hmje_ui_file_request_poll(int64_t token, uint8_t *out, uint64_t cap, uint64_t *written) {
    if (!NSThread.isMainThread) {
        __block int64_t result;
        dispatch_sync(dispatch_get_main_queue(), ^{ result = hmje_ui_file_request_poll(token, out, cap, written); });
        return result;
    }
    if (written) *written = 0;
    if (!NSThread.isMainThread || !request || token != request.token || !written || !out || !cap) return -1;
    if (request.status != 1) return request.status;
    NSData *data = [request.url.absoluteString dataUsingEncoding:NSUTF8StringEncoding];
    if (!data || !data.length) return -2;
    if (data.length > cap) return -3;
    memcpy(out, data.bytes, data.length); *written = data.length; return 1;
}
int64_t hmje_ui_file_request_fd(int64_t token) {
    if (!NSThread.isMainThread) {
        __block int64_t result;
        dispatch_sync(dispatch_get_main_queue(), ^{ result = hmje_ui_file_request_fd(token); });
        return result;
    }
    if (!NSThread.isMainThread || !request || token != request.token) return -1;
    return request.status == 1 ? request.fd : -2;
}
int64_t hmje_ui_file_request_release(int64_t token) {
    if (!NSThread.isMainThread) {
        __block int64_t result;
        dispatch_sync(dispatch_get_main_queue(), ^{ result = hmje_ui_file_request_release(token); });
        return result;
    }
    if (!NSThread.isMainThread || !request || token != request.token) return -1;
    HmjeFileRequest *r = request; request = nil;
    r.picker.delegate = nil;
    [r.picker dismissViewControllerAnimated:YES completion:nil];
    if (r.fd >= 0) close(r.fd);
    if (r.scoped) [r.url stopAccessingSecurityScopedResource];
    if (r.temporary) [NSFileManager.defaultManager removeItemAtURL:r.temporary error:nil];
    return 0;
}
int64_t hmje_ui_file_dialog_supported(void) { return 0; }
int64_t hmje_ui_choose_file(int64_t action, uint8_t *out, uint64_t cap, uint64_t *written) {
    if (written) *written=0;
    return !written || !out || !cap || (action != 1 && action != 2 && action != 3) ? -1 : -2;
}
int64_t hmje_ui_choose_folder(const uint8_t *initial, uint64_t il, const uint8_t *prompt, uint64_t pl, uint8_t *out, uint64_t cap, uint64_t *written) {
    if (written) *written=0;
    return !written || !out || !cap || (il && !initial) || (pl && !prompt) ? -1 : -2;
}
