/* Private POD buffers, OS threads and completion lifetime only.
 * TLS record boundaries, sequence numbers and partition policy are HMJE. */
#include <stdatomic.h>
enum { HMJE_NETWORK_PART_SLOTS = 16, HMJE_NETWORK_MAX_PARTS = 8 };
typedef struct { uint64_t slots[HMJE_NETWORK_PART_SLOTS]; } hmje_network_decrypt_part;
typedef struct {
    uint64_t count;
    uint64_t parts_address;
    uint64_t stride;
    uint64_t token;
    uint64_t (*run)(void);
    _Atomic uint64_t remaining;
    hmje_network_decrypt_part parts[HMJE_NETWORK_MAX_PARTS];
} hmje_network_decrypt_job;

#ifdef _WIN32
static __declspec(thread) hmje_network_decrypt_part *hmje_network_job_context;
#else
static _Thread_local hmje_network_decrypt_part *hmje_network_job_context;
#endif

uint64_t hmje_network_job_current(void) {
    return (uint64_t)(uintptr_t)hmje_network_job_context;
}

static void hmje_network_decrypt_job_free(uint64_t value) {
    hmje_network_decrypt_job *job = (hmje_network_decrypt_job *)(uintptr_t)value;
    if (job == NULL) return;
    unsigned char *key = (unsigned char *)(uintptr_t)job->parts[0].slots[5];
    if (key != NULL) memset(key, 0, 32);
    free(job);
}

void hmje_network_decrypt_job_release(uint64_t value) {
    hmje_network_decrypt_job_free(value);
}

static void hmje_network_decrypt_part_run(hmje_network_decrypt_job *job, hmje_network_decrypt_part *part) {
    hmje_network_job_context = part;
    (void)job->run();
    hmje_network_job_context = NULL;
    if (atomic_fetch_sub(&job->remaining, 1) == 1) {
        hmje_async_complete_owned_u64(
            job->token, 0, (uint64_t)(uintptr_t)job, hmje_network_decrypt_job_free);
    }
}

typedef struct { hmje_network_decrypt_job *job; hmje_network_decrypt_part *part; } hmje_network_decrypt_task;

#ifdef _WIN32
static unsigned __stdcall hmje_network_decrypt_worker(void *opaque) {
#else
static void *hmje_network_decrypt_worker(void *opaque) {
#endif
    hmje_network_decrypt_task task = *(hmje_network_decrypt_task *)opaque;
    free(opaque);
    hmje_network_decrypt_part_run(task.job, task.part);
    return 0;
}

int64_t hmje_network_processor_count(void) {
#ifdef _WIN32
    SYSTEM_INFO info; GetSystemInfo(&info); return info.dwNumberOfProcessors;
#else
    return sysconf(_SC_NPROCESSORS_ONLN);
#endif
}
void hmje_network_decrypt_job_start(uint64_t run_address, uint64_t key_address,
    uint64_t iv_address, uint64_t input_address, uint64_t input_length,
    uint64_t plan_address, uint64_t parts, uint64_t token) {
    if (!run_address || !key_address || !iv_address || !input_address ||
        !input_length || input_length > (16u << 20) || !plan_address ||
        !parts || parts > HMJE_NETWORK_MAX_PARTS) {
        hmje_async_complete_u64(token, ERR_INVALID_ARGUMENT, 0); return;
    }
    const uint64_t *plan = (const uint64_t *)(uintptr_t)plan_address;
    /* Validate POD ranges before copying bytes at the FFI boundary. */
    for (unsigned i = 0; i < parts; ++i) {
        if (plan[3*i] > input_length || plan[3*i+1] > input_length - plan[3*i]) {
            hmje_async_complete_u64(token, ERR_INVALID_ARGUMENT, 0); return;
        }
    }
    size_t total = sizeof(hmje_network_decrypt_job) + 48 +
                   (size_t)parts * 1024 + 2 * (size_t)input_length;
    hmje_network_decrypt_job *job = calloc(1, total);
    if (!job) { hmje_async_complete_u64(token, ERR_NO_MEMORY, 0); return; }
    unsigned char *key = (unsigned char *)(job + 1), *iv = key + 32;
    unsigned char *work = key + 48, *input = work + parts * 1024;
    unsigned char *output = input + input_length;
    memcpy(key, (const void *)(uintptr_t)key_address, 16);
    memcpy(iv, (const void *)(uintptr_t)iv_address, 12);
    memcpy(input, (const void *)(uintptr_t)input_address, (size_t)input_length);
    job->count = parts; job->parts_address = (uint64_t)(uintptr_t)job->parts;
    job->stride = sizeof(hmje_network_decrypt_part); job->token = token;
    job->run = (uint64_t (*)(void))(uintptr_t)run_address;
    atomic_store(&job->remaining, (unsigned)parts);
    for (unsigned i = 0; i < parts; ++i) {
        hmje_network_decrypt_part *part = &job->parts[i];
        uint64_t start = plan[3*i], length = plan[3*i+1];
        part->slots[0] = (uint64_t)(uintptr_t)(input + start); part->slots[1] = length;
        part->slots[2] = (uint64_t)(uintptr_t)(output + start); part->slots[3] = length;
        part->slots[4] = (uint64_t)(uintptr_t)(work + (size_t)i * 1024);
        part->slots[5] = (uint64_t)(uintptr_t)key; part->slots[6] = (uint64_t)(uintptr_t)iv;
        part->slots[7] = plan[3*i+2];
    }
    for (unsigned i = 0; i < parts; ++i) {
        hmje_network_decrypt_task *task = malloc(sizeof(*task));
        if (task) {
            task->job = job; task->part = &job->parts[i];
#ifdef _WIN32
            uintptr_t worker = _beginthreadex(NULL, 0, hmje_network_decrypt_worker, task, 0, NULL);
            if (worker) { CloseHandle((HANDLE)worker); continue; }
#else
            pthread_t worker;
            if (pthread_create(&worker, NULL, hmje_network_decrypt_worker, task) == 0) {
                pthread_detach(worker); continue;
            }
#endif
            free(task);
        }
        hmje_network_decrypt_part_run(job, &job->parts[i]);
    }
}
