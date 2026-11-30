#ifndef HMJE_HOST_STDOUT_H
#define HMJE_HOST_STDOUT_H

/* Flush HMJE stdout before host work that crosses a process or stream boundary. */
void hmje_host_stdout_flush(void);

#endif
