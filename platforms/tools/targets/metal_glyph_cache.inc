#define HMJE_GLYPH_CACHE_HMJE
#include "gpu_glyph_cache.h"
#undef HMJE_GLYPH_CACHE_HMJE
static hmje_glyph_cache g_metal_glyph_cache;
static id<MTLTexture> g_metal_glyph_textures[HMJE_GLYPH_CACHE_SLOTS];
static id<MTLDevice> g_metal_glyph_device;
static uint64_t g_metal_glyph_uploads, g_metal_glyph_hits;
/* Address front cache. The content cache hashes every glyph bitmap on every
 * draw (a multiply chain over each 8-byte word) before the full compare; a
 * frame draws the same few hundred glyphs thousands of times from the same
 * atlas addresses. This table remembers which slot an address last resolved
 * to, and a hit still compares the full bitmap against the slot's owned copy,
 * so a moved or reused atlas address can only miss, never draw a wrong glyph.
 * A slot's serial changes whenever its content is dropped. */
#define HMJE_METAL_GLYPH_FRONT_SLOTS 4096u
typedef struct {
    const unsigned char *source;
    uint64_t width, height, pitch, serial;
    int slot;
} hmje_metal_glyph_front_entry;
static hmje_metal_glyph_front_entry g_metal_glyph_front[HMJE_METAL_GLYPH_FRONT_SLOTS];
static uint64_t g_metal_glyph_slot_serial[HMJE_GLYPH_CACHE_SLOTS];
static uint64_t g_metal_glyph_front_hits;
static void hmje_metal_glyph_release(unsigned slot) {
    /* Command buffers/transaction resources retain immutable textures while
     * they are in flight. Eviction only removes the cache's reference. */
    g_metal_glyph_textures[slot] = nil;
    ++g_metal_glyph_slot_serial[slot];
}
_Static_assert(sizeof(hmje_metal_glyph_front_entry) == 48, "HMJE glyph front ABI");
static void hmje_metal_glyph_front_store(const unsigned char *source, uint64_t width,
                                         uint64_t height, uint64_t pitch, int slot) {
    hmje_policy_gpu_frontstore((uint64_t)(uintptr_t)g_metal_glyph_front,
        (uint64_t)(uintptr_t)g_metal_glyph_slot_serial, (uint64_t)(uintptr_t)source,
        width, height, pitch, slot);
}
static id<MTLTexture> hmje_metal_glyph_texture(id<MTLDevice> device,
    const unsigned char *source, uint64_t width, uint64_t height, uint64_t pitch) {
    if (!device || !source || !width || !height || pitch < width ||
        width > NSUIntegerMax / height || pitch > NSUIntegerMax / height) return nil;
    if (g_metal_glyph_device != device) {
        hmje_glyph_cache_clear(&g_metal_glyph_cache, hmje_metal_glyph_release);
        g_metal_glyph_device = device;
    }
    int front_slot = hmje_policy_gpu_frontlookup((uint64_t)(uintptr_t)g_metal_glyph_front,
        (uint64_t)(uintptr_t)g_metal_glyph_slot_serial,
        (uint64_t)(uintptr_t)&g_metal_glyph_cache, (uint64_t)(uintptr_t)source,
        width, height, pitch);
    id<MTLTexture> front = front_slot >= 0 ? g_metal_glyph_textures[front_slot] : nil;
    if (front != nil) {
        ++g_metal_glyph_front_hits;
        return front;
    }
    int slot = hmje_glyph_cache_get(&g_metal_glyph_cache, source, width, height, pitch,
                                   hmje_metal_glyph_release);
    if (slot >= 0 && g_metal_glyph_textures[slot] != nil) {
        ++g_metal_glyph_hits;
        hmje_metal_glyph_front_store(source, width, height, pitch, slot);
        return g_metal_glyph_textures[slot];
    }
    MTLTextureDescriptor *description = [MTLTextureDescriptor
        texture2DDescriptorWithPixelFormat:MTLPixelFormatR8Unorm
        width:(NSUInteger)width height:(NSUInteger)height mipmapped:NO];
    description.usage = MTLTextureUsageShaderRead;
    description.storageMode = MTLStorageModeShared;
    id<MTLTexture> texture = [device newTextureWithDescriptor:description];
    if (texture == nil) {
        if (slot >= 0) hmje_glyph_cache_drop(&g_metal_glyph_cache, (unsigned)slot,
                                            hmje_metal_glyph_release);
        return nil;
    }
    const void *bytes = slot >= 0 ? g_metal_glyph_cache.entries[slot].bytes : source;
    [texture replaceRegion:MTLRegionMake2D(0, 0, (NSUInteger)width, (NSUInteger)height)
               mipmapLevel:0 withBytes:bytes bytesPerRow:(NSUInteger)(slot >= 0 ? width : pitch)];
    if (slot >= 0) {
        g_metal_glyph_textures[slot] = texture;
        hmje_metal_glyph_front_store(source, width, height, pitch, slot);
    }
    ++g_metal_glyph_uploads;
    return texture;
}
