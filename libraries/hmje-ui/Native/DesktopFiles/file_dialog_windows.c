#define COBJMACROS
#define WIN32_LEAN_AND_MEAN
#include <windows.h>
#include <objbase.h>
#include <shobjidl.h>
#include <string.h>
#include "file_dialog.h"
#include "file_dialog_pending.c"

int64_t hmje_ui_file_dialog_supported(void) { return 1; }

/* Appends the item's filesystem path as UTF-8 to *data (NUL between items).
 * Returns 1, or -2 if the item has no valid filesystem path or memory ran out. */
static int append_item_path(IShellItem *item, uint8_t **data, size_t *length) {
    PWSTR wide_path = NULL;
    if (FAILED(IShellItem_GetDisplayName(item, SIGDN_FILESYSPATH, &wide_path)) || !wide_path) return -2;
    int count = WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, wide_path, -1, NULL, 0, NULL, NULL);
    int status = -2;
    if (count > 1) {
        size_t bytes = (size_t)(count - 1);
        size_t separator = *length ? 1 : 0;
        uint8_t *grown = (uint8_t *)realloc(*data, *length + separator + bytes);
        if (grown) {
            *data = grown;
            if (separator) grown[(*length)++] = 0;
            if (WideCharToMultiByte(CP_UTF8, WC_ERR_INVALID_CHARS, wide_path, -1,
                                    (char *)grown + *length, count, NULL, NULL) == count) {
                *length += bytes;
                status = 1;
            }
        }
    }
    CoTaskMemFree(wide_path);
    return status;
}

int64_t hmje_ui_choose_file(int64_t action, uint8_t *output,
                            uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (action != 1 && action != 2 && action != 3)) return -1;
    hmje_ui_pending_clear();
    HRESULT init = CoInitializeEx(NULL, COINIT_APARTMENTTHREADED | COINIT_DISABLE_OLE1DDE);
    if (FAILED(init)) return -2;
    IFileDialog *dialog = NULL;
    IShellItem *selection = NULL;
    IShellItemArray *selections = NULL;
    uint8_t *joined = NULL;
    size_t joined_length = 0;
    int64_t status = -2;
    const CLSID *clsid = action == 2 ? &CLSID_FileSaveDialog : &CLSID_FileOpenDialog;
    HRESULT hr = CoCreateInstance(clsid, NULL, CLSCTX_INPROC_SERVER,
                                  &IID_IFileDialog, (void **)&dialog);
    if (FAILED(hr)) goto done;
    if (action == 3) {
        DWORD options = 0;
        if (FAILED(IFileDialog_GetOptions(dialog, &options)) ||
            FAILED(IFileDialog_SetOptions(dialog, options | FOS_ALLOWMULTISELECT | FOS_FORCEFILESYSTEM))) goto done;
    }
    hr = IFileDialog_Show(dialog, NULL);
    if (hr == HRESULT_FROM_WIN32(ERROR_CANCELLED)) {
        status = 0;
        goto done;
    }
    if (FAILED(hr)) goto done;
    if (action == 3) {
        IFileOpenDialog *open_dialog = NULL;
        DWORD count = 0;
        if (FAILED(IFileDialog_QueryInterface(dialog, &IID_IFileOpenDialog, (void **)&open_dialog))) goto done;
        hr = IFileOpenDialog_GetResults(open_dialog, &selections);
        IFileOpenDialog_Release(open_dialog);
        if (FAILED(hr) || FAILED(IShellItemArray_GetCount(selections, &count)) || !count) goto done;
        for (DWORD i = 0; i < count; ++i) {
            IShellItem *item = NULL;
            if (FAILED(IShellItemArray_GetItemAt(selections, i, &item))) goto done;
            int64_t appended = append_item_path(item, &joined, &joined_length);
            IShellItem_Release(item);
            if (appended != 1) goto done;
        }
    } else {
        hr = IFileDialog_GetResult(dialog, &selection);
        if (FAILED(hr)) goto done;
        if (append_item_path(selection, &joined, &joined_length) != 1) goto done;
    }
    status = hmje_ui_pending_deliver(joined, (uint64_t)joined_length, output, capacity, written);
done:
    free(joined);
    if (selections) IShellItemArray_Release(selections);
    if (selection) IShellItem_Release(selection);
    if (dialog) IFileDialog_Release(dialog);
    CoUninitialize();
    return status;
}

int64_t hmje_ui_choose_folder(const uint8_t *initial, uint64_t initial_length,
                              const uint8_t *prompt, uint64_t prompt_length,
                              uint8_t *output, uint64_t capacity, uint64_t *written) {
    if (written) *written = 0;
    if (!written || !output || !capacity || (initial_length && !initial) ||
        (prompt_length && !prompt) || initial_length > INT_MAX || prompt_length > INT_MAX) return -1;
    /* INT_MAX stays: MultiByteToWideChar takes the length as an int. The picked
     * path itself has no such limit. */
    hmje_ui_pending_clear();
    HRESULT init = CoInitializeEx(NULL, COINIT_APARTMENTTHREADED | COINIT_DISABLE_OLE1DDE);
    if (FAILED(init)) return -2;
    IFileOpenDialog *dialog = NULL;
    IShellItem *folder = NULL, *selection = NULL;
    uint8_t *joined = NULL;
    size_t joined_length = 0;
    WCHAR *initial_wide = NULL, *prompt_wide = NULL;
    int64_t status = -2;
    HRESULT hr = CoCreateInstance(&CLSID_FileOpenDialog, NULL, CLSCTX_INPROC_SERVER,
                                  &IID_IFileOpenDialog, (void **)&dialog);
    if (FAILED(hr)) goto done_folder;
    DWORD options = 0;
    hr = IFileOpenDialog_GetOptions(dialog, &options);
    if (FAILED(hr) || FAILED(IFileOpenDialog_SetOptions(dialog,
        options | FOS_PICKFOLDERS | FOS_FORCEFILESYSTEM))) goto done_folder;
    if (initial_length) {
        int count = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
                                        (const char *)initial, (int)initial_length, NULL, 0);
        if (count <= 0) { status = -1; goto done_folder; }
        initial_wide = (WCHAR *)CoTaskMemAlloc(((SIZE_T)count + 1) * sizeof(WCHAR));
        if (!initial_wide) goto done_folder;
        MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (const char *)initial,
                            (int)initial_length, initial_wide, count);
        initial_wide[count] = 0;
        if (FAILED(SHCreateItemFromParsingName(initial_wide, NULL, &IID_IShellItem,
                                               (void **)&folder))) { status = -1; goto done_folder; }
        if (FAILED(IFileOpenDialog_SetFolder(dialog, folder))) goto done_folder;
    }
    if (prompt_length) {
        int count = MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS,
                                        (const char *)prompt, (int)prompt_length, NULL, 0);
        if (count <= 0) { status = -1; goto done_folder; }
        prompt_wide = (WCHAR *)CoTaskMemAlloc(((SIZE_T)count + 1) * sizeof(WCHAR));
        if (!prompt_wide) goto done_folder;
        MultiByteToWideChar(CP_UTF8, MB_ERR_INVALID_CHARS, (const char *)prompt,
                            (int)prompt_length, prompt_wide, count);
        prompt_wide[count] = 0;
        if (FAILED(IFileOpenDialog_SetOkButtonLabel(dialog, prompt_wide))) goto done_folder;
    }
    hr = IFileOpenDialog_Show(dialog, NULL);
    if (hr == HRESULT_FROM_WIN32(ERROR_CANCELLED)) { status = 0; goto done_folder; }
    if (FAILED(hr) || FAILED(IFileOpenDialog_GetResult(dialog, &selection))) goto done_folder;
    if (append_item_path(selection, &joined, &joined_length) != 1) goto done_folder;
    status = hmje_ui_pending_deliver(joined, (uint64_t)joined_length, output, capacity, written);
done_folder:
    free(joined);
    if (initial_wide) CoTaskMemFree(initial_wide);
    if (prompt_wide) CoTaskMemFree(prompt_wide);
    if (folder) IShellItem_Release(folder);
    if (selection) IShellItem_Release(selection);
    if (dialog) IFileOpenDialog_Release(dialog);
    CoUninitialize();
    return status;
}

#include "file_dialog_async_stub.c"
