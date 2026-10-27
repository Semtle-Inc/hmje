#define _POSIX_C_SOURCE 200809L
#include "external_url.h"
#include <errno.h>
#include <spawn.h>
#include <pthread.h>
#include <stdlib.h>
#include <time.h>
#include <string.h>
#include <sys/wait.h>
extern char **environ;

/* A handler may keep xdg-open alive (notably terminal browsers). The worker
 * always reaps the child; callers wait at most five seconds for its exit status.
 * A timeout is unconfirmed hand-off, not proof that the browser failed to open. */
struct launch {
    pthread_mutex_t mutex;
    pthread_cond_t condition;
    int references, done;
    int64_t result;
    char url[4097];
};
static void release(struct launch *job) {
    if (--job->references) { pthread_mutex_unlock(&job->mutex); return; }
    pthread_mutex_unlock(&job->mutex);
    pthread_cond_destroy(&job->condition); pthread_mutex_destroy(&job->mutex); free(job);
}
static void *launch_browser(void *opaque) {
    struct launch *job=opaque;
    char *argv[]={"xdg-open",job->url,NULL}; pid_t child;
    int error=posix_spawnp(&child,argv[0],NULL,NULL,argv,environ);
    int64_t result=-error;
    if (!error) {
        int status; pid_t waited;
        do { waited=waitpid(child,&status,0); } while (waited<0 && errno==EINTR);
        if (waited<0) result=-errno;
        else if (!WIFEXITED(status)) result=-EIO;
        else switch (WEXITSTATUS(status)) {
            case 0: result=1; break;
            case 1: result=-EINVAL; break;
            case 2: result=-ENOENT; break;
            case 3: result=-ENOSYS; break;
            default: result=-EIO;
        }
    }
    pthread_mutex_lock(&job->mutex); job->result=result; job->done=1;
    pthread_cond_signal(&job->condition); release(job); return NULL;
}
int64_t hmje_ui_open_external_url(const uint8_t *bytes, uint64_t length) {
    if (!bytes || !length || length > 4096) return -EINVAL;
    size_t prefix = length >= 8 && !memcmp(bytes, "https://", 8) ? 8 :
                    length >= 7 && !memcmp(bytes, "http://", 7) ? 7 : 0;
    if (!prefix || length == prefix || bytes[prefix] == '/' || bytes[prefix] == '?' || bytes[prefix] == '#') return -EINVAL;
    for (uint64_t i = 0; i < length; ++i)
        if (bytes[i] <= 0x20 || bytes[i] == 0x7f || bytes[i] == '\\') return -EINVAL;
    struct launch *job=calloc(1,sizeof(*job)); if (!job) return -ENOMEM;
    int error=pthread_mutex_init(&job->mutex,NULL);
    if (error) { free(job); return -error; }
    error=pthread_cond_init(&job->condition,NULL);
    if (error) { pthread_mutex_destroy(&job->mutex); free(job); return -error; }
    memcpy(job->url,bytes,(size_t)length); job->references=2;
    pthread_attr_t attributes;
    error=pthread_attr_init(&attributes);
    if (!error) {
        error=pthread_attr_setdetachstate(&attributes,PTHREAD_CREATE_DETACHED);
        if (!error) { pthread_t thread; error=pthread_create(&thread,&attributes,launch_browser,job); }
        pthread_attr_destroy(&attributes);
    }
    if (error) {
        pthread_cond_destroy(&job->condition); pthread_mutex_destroy(&job->mutex); free(job); return -error;
    }
    struct timespec deadline;
    clock_gettime(CLOCK_REALTIME,&deadline); deadline.tv_sec+=5;
    pthread_mutex_lock(&job->mutex);
    error=0;
    while (!job->done && !error) error=pthread_cond_timedwait(&job->condition,&job->mutex,&deadline);
    int64_t result=job->done ? job->result : -error;
    release(job); return result;
}
