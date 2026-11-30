/* android_arena.inc — Android SYS_ALLOC/SYS_FREE용 낮은 주소 arena 할당기.
 *
 * Bionic malloc 주소(태그 포인터)를 HMJE의 부호 있는 syscall 반환값으로 쓸 수
 * 없어 낮은 주소 mmap arena 하나를 직접 나눠 준다. 예전 구현은 사용 중 블록까지
 * 든 단일 목록을 first-fit으로 훑고 해제도 머리부터 대상을 찾아 걸어, 살아 있는
 * 블록이 8만 개면 할당 한 번이 80µs였다. 지금은
 *   - 크기별 자유 목록(16바이트 단위 64칸 + 2배수 칸)과 비어 있지 않은 칸 비트맵,
 *   - 블록 머리의 앞 블록 크기(경계 표지)로 물리 이웃을 바로 찾아 합치기,
 * 로 할당·해제가 살아 있는 블록 수와 무관하다(작은 크기는 O(1), 큰 칸은 칸 안에서
 * 몇 개만 본 뒤 위 칸으로 넘어간다). 머리 크기(32바이트)와 16바이트 정렬은 그대로다.
 * 사용 중 블록의 자유 목록 칸에는 표식을 둬 잘못된 주소·이중 해제는 무시한다.
 *
 * 포함하는 쪽이 u64/i64, mmap_low_address(size_t), pthread를 준비한다. */

#define HMJE_ANDROID_ARENA_SIZE (256u * 1024u * 1024u)
#define HMJE_ARENA_SMALL_BINS 64u          /* 16..1024 바이트, 16 단위 */
#define HMJE_ARENA_LARGE_BINS 20u          /* 2^10 초과 .. 2^29 */
#define HMJE_ARENA_BINS (HMJE_ARENA_SMALL_BINS + HMJE_ARENA_LARGE_BINS)
#define HMJE_ARENA_FREE ((size_t)1)
#define HMJE_ARENA_USED_MARK ((struct android_heap_block *)(uintptr_t)0x48414c4c4f43454dULL)

struct android_heap_block {
    size_t size;                          /* 본문 크기 | 빈 블록 표시(비트 0) */
    size_t previous_size;                 /* 물리 앞 블록 본문 크기(첫 블록은 0) */
    struct android_heap_block *next_free; /* 빈 블록: 같은 칸 다음 / 사용 중: 표식 */
    struct android_heap_block *previous_free;
};

static unsigned char *g_arena_base = NULL;
static unsigned char *g_arena_end = NULL;
static struct android_heap_block *g_arena_bins[HMJE_ARENA_BINS];
static uint64_t g_arena_bin_bits[(HMJE_ARENA_BINS + 63u) / 64u];
static pthread_mutex_t g_arena_lock = PTHREAD_MUTEX_INITIALIZER;

static size_t android_heap_align(size_t size) {
    return (size + 15u) & ~(size_t)15u;
}

static size_t android_block_size(const struct android_heap_block *block) {
    return block->size & ~HMJE_ARENA_FREE;
}

static int android_block_is_free(const struct android_heap_block *block) {
    return (block->size & HMJE_ARENA_FREE) != 0;
}

static struct android_heap_block *android_block_next(struct android_heap_block *block) {
    unsigned char *next = (unsigned char *)(block + 1) + android_block_size(block);
    return next < g_arena_end ? (struct android_heap_block *)next : NULL;
}

static struct android_heap_block *android_block_previous(struct android_heap_block *block) {
    if ((unsigned char *)block == g_arena_base) return NULL;
    return (struct android_heap_block *)((unsigned char *)block - block->previous_size) - 1;
}

/* 본문 크기 → 칸. 작은 칸은 정확한 크기, 큰 칸 k는 (2^(9+k), 2^(10+k)]. */
static unsigned android_bin_index(size_t size) {
    if (size <= 16u * HMJE_ARENA_SMALL_BINS) return (unsigned)(size / 16u) - 1u;
    unsigned bits = 64u - (unsigned)__builtin_clzll((unsigned long long)(size - 1u));
    unsigned bin = HMJE_ARENA_SMALL_BINS + (bits - 11u);
    return bin < HMJE_ARENA_BINS ? bin : HMJE_ARENA_BINS - 1u;
}

static void android_bin_insert(struct android_heap_block *block) {
    unsigned bin = android_bin_index(android_block_size(block));
    block->previous_free = NULL;
    block->next_free = g_arena_bins[bin];
    if (block->next_free != NULL) block->next_free->previous_free = block;
    g_arena_bins[bin] = block;
    g_arena_bin_bits[bin / 64u] |= (uint64_t)1 << (bin % 64u);
}

static void android_bin_remove(struct android_heap_block *block) {
    unsigned bin = android_bin_index(android_block_size(block));
    if (block->previous_free != NULL) block->previous_free->next_free = block->next_free;
    else g_arena_bins[bin] = block->next_free;
    if (block->next_free != NULL) block->next_free->previous_free = block->previous_free;
    if (g_arena_bins[bin] == NULL) g_arena_bin_bits[bin / 64u] &= ~((uint64_t)1 << (bin % 64u));
}

/* `from` 이상에서 비어 있지 않은 첫 칸, 없으면 HMJE_ARENA_BINS. */
static unsigned android_bin_first_from(unsigned from) {
    for (unsigned word = from / 64u; word < (HMJE_ARENA_BINS + 63u) / 64u; ++word) {
        uint64_t bits = g_arena_bin_bits[word];
        if (word == from / 64u) bits &= ~(uint64_t)0 << (from % 64u);
        if (bits != 0) return word * 64u + (unsigned)__builtin_ctzll(bits);
    }
    return HMJE_ARENA_BINS;
}

static void android_set_size(struct android_heap_block *block, size_t size, int free_flag) {
    block->size = size | (free_flag ? HMJE_ARENA_FREE : 0);
    struct android_heap_block *next = android_block_next(block);
    if (next != NULL) next->previous_size = size;
}

static int android_arena_ready_locked(void) {
    if (g_arena_base != NULL) return 1;
    g_arena_base = (unsigned char *)mmap_low_address(HMJE_ANDROID_ARENA_SIZE);
    if (g_arena_base == NULL) return 0;
    g_arena_end = g_arena_base + HMJE_ANDROID_ARENA_SIZE;
    struct android_heap_block *first = (struct android_heap_block *)g_arena_base;
    first->previous_size = 0;
    first->size = (HMJE_ANDROID_ARENA_SIZE - sizeof(*first)) | HMJE_ARENA_FREE;
    android_bin_insert(first);
    return 1;
}

static i64 android_alloc(u64 size) {
    if (size == 0 || (u64)(size_t)size != size || (size_t)size > HMJE_ANDROID_ARENA_SIZE) {
        return 0;
    }
    pthread_mutex_lock(&g_arena_lock);
    if (!android_arena_ready_locked()) {
        pthread_mutex_unlock(&g_arena_lock);
        return 0;
    }
    size_t aligned_size = android_heap_align((size_t)size);
    unsigned bin = android_bin_index(aligned_size);
    struct android_heap_block *block = NULL;
    if (bin >= HMJE_ARENA_SMALL_BINS) {
        /* 큰 칸은 크기가 섞여 있다. 앞의 몇 개만 맞춰 보고 위 칸(늘 충분)으로 넘어간다. */
        struct android_heap_block *candidate = g_arena_bins[bin];
        for (unsigned tries = 0; candidate != NULL && tries < 8u; ++tries, candidate = candidate->next_free) {
            if (android_block_size(candidate) >= aligned_size) { block = candidate; break; }
        }
        if (block == NULL && bin + 1u < HMJE_ARENA_BINS) bin += 1u;
    }
    if (block == NULL) {
        unsigned found = android_bin_first_from(bin);
        if (found >= HMJE_ARENA_BINS) {
            pthread_mutex_unlock(&g_arena_lock);
            return 0;
        }
        block = g_arena_bins[found];
        if (found == HMJE_ARENA_BINS - 1u) {
            /* 마지막 칸은 위 칸이 없다. 맞는 블록을 끝까지 찾는다. */
            while (block != NULL && android_block_size(block) < aligned_size) block = block->next_free;
            if (block == NULL) {
                pthread_mutex_unlock(&g_arena_lock);
                return 0;
            }
        }
    }
    android_bin_remove(block);
    size_t available = android_block_size(block);
    if (available >= aligned_size + sizeof(*block) + 16u) {
        struct android_heap_block *split = (struct android_heap_block *)
            ((unsigned char *)(block + 1) + aligned_size);
        split->previous_size = aligned_size;
        android_set_size(split, available - aligned_size - sizeof(*block), 1);
        android_bin_insert(split);
        block->size = aligned_size;
    } else {
        block->size = available;
    }
    block->next_free = HMJE_ARENA_USED_MARK;
    block->previous_free = NULL;
    void *result = (void *)(block + 1);
    pthread_mutex_unlock(&g_arena_lock);
    return (i64)(u64)(uintptr_t)result;
}

static void android_free(u64 address) {
    if (address == 0) return;
    pthread_mutex_lock(&g_arena_lock);
    unsigned char *pointer = (unsigned char *)(uintptr_t)address;
    if (g_arena_base == NULL || pointer <= g_arena_base || pointer >= g_arena_end ||
        ((uintptr_t)pointer & 15u) != 0) {
        pthread_mutex_unlock(&g_arena_lock);
        return;
    }
    struct android_heap_block *block = ((struct android_heap_block *)pointer) - 1;
    /* 사용 중 표식이 없으면 이 할당기가 준 주소가 아니거나 이미 해제됐다. */
    if (android_block_is_free(block) || block->next_free != HMJE_ARENA_USED_MARK) {
        pthread_mutex_unlock(&g_arena_lock);
        return;
    }
    size_t size = android_block_size(block);
    /* 앞 블록에 합쳐져도 이 머리에 표식이 남지 않게 먼저 지운다(곧바른 이중 해제를 막는다). */
    block->next_free = NULL;
    block->size |= HMJE_ARENA_FREE;
    struct android_heap_block *next = android_block_next(block);
    if (next != NULL && android_block_is_free(next)) {
        android_bin_remove(next);
        size += sizeof(*next) + android_block_size(next);
    }
    struct android_heap_block *previous = android_block_previous(block);
    if (previous != NULL && android_block_is_free(previous)) {
        android_bin_remove(previous);
        size += sizeof(*block) + android_block_size(previous);
        block = previous;
    }
    android_set_size(block, size, 1);
    android_bin_insert(block);
    pthread_mutex_unlock(&g_arena_lock);
}
