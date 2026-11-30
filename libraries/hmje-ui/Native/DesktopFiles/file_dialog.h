#ifndef HMJE_UI_FILE_DIALOG_H
#define HMJE_UI_FILE_DIALOG_H
#include <stdint.h>

/* Synchronous UI-thread picker. action: 1=open, 2=save, 3=open several.
 * Returns 1=selected, 0=cancelled, -1=bad arguments, -2=platform error or
 * unavailable, -3=result does not fit `capacity`, -4=no memory to keep it.
 * Selected path is absolute UTF-8 with no trailing NUL; for action 3 the paths
 * are joined by one NUL byte each (no trailing NUL), in selection order.
 * Caller owns its buffer. No pointer of the caller is retained by the picker.
 *
 * Capacity is not a limit: on -3 *written is the number of bytes the whole
 * result needs, output is not modified, and the picker keeps its own copy of
 * the result until hmje_ui_choose_take succeeds, hmje_ui_choose_discard is
 * called, or the next picker is opened. The dialog is not shown again.
 * On every other non-success *written=0 and output bytes are not modified. */
int64_t hmje_ui_choose_file(int64_t action, uint8_t *output,
                            uint64_t capacity, uint64_t *written);
/* Whether this target has a desktop picker, not a permission guarantee. */
int64_t hmje_ui_file_dialog_supported(void);
/* Optional UTF-8 initial absolute directory and prompt (length-delimited, no
 * length limit besides what the OS accepts). Result and status follow
 * hmje_ui_choose_file. */
int64_t hmje_ui_choose_folder(const uint8_t *initial, uint64_t initial_length,
                              const uint8_t *prompt, uint64_t prompt_length,
                              uint8_t *output, uint64_t capacity, uint64_t *written);
/* Second step after -3: copies the kept result (same bytes the dialog gave) and
 * clears it. Returns 1, or -3 with *written=needed bytes if capacity is still
 * too small (the kept result stays), or -1 for bad arguments or when nothing is
 * kept. Never opens a dialog. */
int64_t hmje_ui_choose_take(uint8_t *output, uint64_t capacity, uint64_t *written);
/* Drops a kept result without reading it (for callers that cannot allocate). */
int64_t hmje_ui_choose_discard(void);
#endif
