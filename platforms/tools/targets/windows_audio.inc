/* WASAPI shared capture. COM objects and their packets stay on the opening thread.
 * No DSP/resampling/stateful audio policy lives here: Windows owns the stream. */
#include <mmdeviceapi.h>
#include <audioclient.h>

static const GUID hmje_mmdevice_class = {0xbcde0395,0xe52f,0x467c,{0x8e,0x3d,0xc4,0x57,0x92,0x91,0x69,0x2e}};
static const GUID hmje_mmdevice_iid = {0xa95664d2,0x9614,0x4f35,{0xa7,0x46,0xde,0x8d,0xb6,0x36,0x17,0xe6}};
static const GUID hmje_audio_iid = {0x1cb9ad4c,0xdbfa,0x4c32,{0xb1,0x78,0xc2,0xf5,0x68,0xa7,0x03,0xb2}};
static const GUID hmje_capture_iid = {0xc8adbd64,0xe71e,0x48a0,{0xa4,0xde,0x18,0x5c,0x39,0x5c,0xd3,0x17}};
typedef HRESULT (WINAPI *HmjeCoInit)(LPVOID, DWORD);
typedef void (WINAPI *HmjeCoUninit)(void);
typedef HRESULT (WINAPI *HmjeCoCreate)(REFCLSID, LPUNKNOWN, DWORD, REFIID, LPVOID *);
typedef void (WINAPI *HmjeCoFree)(LPVOID);
static HMODULE hmje_audio_ole;
static HmjeCoInit hmje_audio_coinit;
static HmjeCoUninit hmje_audio_couninit;
static HmjeCoCreate hmje_audio_cocreate;
static HmjeCoFree hmje_audio_cofree;
static SRWLOCK hmje_audio_lock = SRWLOCK_INIT;
static IAudioClient *hmje_audio_client;
static IAudioCaptureClient *hmje_audio_capture;
static DWORD hmje_audio_owner;
static int hmje_audio_com_owned;
static u64 hmje_audio_handle, hmje_audio_next_handle = 1;
static u64 hmje_audio_sequence, hmje_audio_next_position;
static WORD hmje_audio_channels;

static i64 hmje_audio_error(HRESULT error) {
    if (error == E_ACCESSDENIED) return -13;
    if (error == E_OUTOFMEMORY) return -12;
    if (error == E_INVALIDARG || error == E_POINTER) return -22;
    if (error == AUDCLNT_E_UNSUPPORTED_FORMAT) return -38;
    if (error == AUDCLNT_E_DEVICE_IN_USE) return -16;
    if (error == AUDCLNT_E_DEVICE_INVALIDATED || error == HRESULT_FROM_WIN32(ERROR_NOT_FOUND)) return -19;
    if (error == AUDCLNT_E_SERVICE_NOT_RUNNING) return -19;
    return -5;
}
static int hmje_audio_load(void) {
    if (!hmje_audio_ole) hmje_audio_ole = LoadLibraryW(L"ole32.dll");
    if (!hmje_audio_ole) return 0;
    hmje_audio_coinit = (HmjeCoInit)GetProcAddress(hmje_audio_ole, "CoInitializeEx");
    hmje_audio_couninit = (HmjeCoUninit)GetProcAddress(hmje_audio_ole, "CoUninitialize");
    hmje_audio_cocreate = (HmjeCoCreate)GetProcAddress(hmje_audio_ole, "CoCreateInstance");
    hmje_audio_cofree = (HmjeCoFree)GetProcAddress(hmje_audio_ole, "CoTaskMemFree");
    return hmje_audio_coinit && hmje_audio_couninit && hmje_audio_cocreate && hmje_audio_cofree;
}
static void hmje_audio_release(void) {
    if (hmje_audio_capture) hmje_audio_capture->lpVtbl->Release(hmje_audio_capture);
    if (hmje_audio_client) hmje_audio_client->lpVtbl->Release(hmje_audio_client);
    hmje_audio_capture = NULL; hmje_audio_client = NULL;
    if (hmje_audio_com_owned) hmje_audio_couninit();
    hmje_audio_com_owned = 0; hmje_audio_handle = 0; hmje_audio_owner = 0;
}
static i64 windows_audio_open(i64 address, i64 length) {
    if (!address || length < AUDIO_CAPTURE_CONFIG_SIZE) return -22;
    u64 *config = (u64 *)(uintptr_t)address;
    if (config[0] != 1 || config[1] > 384000 || config[2] > 32 || config[3] > 1 || config[5] || config[6] || config[7]) return -22;
    AcquireSRWLockExclusive(&hmje_audio_lock);
    i64 result = -16;
    IMMDeviceEnumerator *enumerator = NULL;
    IMMDevice *device = NULL;
    WAVEFORMATEX *mix = NULL;
    if (hmje_audio_handle) goto done;
    if (!hmje_audio_load()) { result = -38; goto done; }
    HRESULT hr = hmje_audio_coinit(NULL, COINIT_MULTITHREADED);
    if (FAILED(hr) && hr != RPC_E_CHANGED_MODE) { result = hmje_audio_error(hr); goto done; }
    hmje_audio_com_owned = SUCCEEDED(hr);
    hr = hmje_audio_cocreate(&hmje_mmdevice_class, NULL, CLSCTX_ALL, &hmje_mmdevice_iid, (void **)&enumerator);
    if (FAILED(hr)) goto failed;
    hr = enumerator->lpVtbl->GetDefaultAudioEndpoint(enumerator, eCapture, eCommunications, &device);
    if (FAILED(hr)) goto failed;
    hr = device->lpVtbl->Activate(device, &hmje_audio_iid, CLSCTX_ALL, NULL, (void **)&hmje_audio_client);
    if (FAILED(hr)) goto failed;
    hr = hmje_audio_client->lpVtbl->GetMixFormat(hmje_audio_client, &mix);
    if (FAILED(hr)) goto failed;
    WAVEFORMATEX format = {0};
    format.wFormatTag = WAVE_FORMAT_IEEE_FLOAT;
    format.nChannels = config[2] ? (WORD)config[2] : mix->nChannels;
    format.nSamplesPerSec = config[1] ? (DWORD)config[1] : mix->nSamplesPerSec;
    format.wBitsPerSample = 32;
    format.nBlockAlign = format.nChannels * sizeof(float);
    format.nAvgBytesPerSec = format.nSamplesPerSec * format.nBlockAlign;
    hr = hmje_audio_client->lpVtbl->Initialize(hmje_audio_client, AUDCLNT_SHAREMODE_SHARED,
        AUDCLNT_STREAMFLAGS_AUTOCONVERTPCM | AUDCLNT_STREAMFLAGS_SRC_DEFAULT_QUALITY,
        1000000, 0, &format, NULL);
    if (FAILED(hr)) goto failed;
    hr = hmje_audio_client->lpVtbl->GetService(hmje_audio_client, &hmje_capture_iid, (void **)&hmje_audio_capture);
    if (FAILED(hr)) goto failed;
    UINT32 frames = 0;
    hr = hmje_audio_client->lpVtbl->GetBufferSize(hmje_audio_client, &frames);
    if (FAILED(hr)) goto failed;
    hmje_audio_handle = hmje_audio_next_handle++;
    hmje_audio_owner = GetCurrentThreadId(); hmje_audio_channels = format.nChannels;
    hmje_audio_sequence = hmje_audio_next_position = 0;
    config[1] = format.nSamplesPerSec; config[2] = format.nChannels;
    config[3] = AUDIO_SAMPLE_FORMAT_F32_INTERLEAVED; config[4] = frames;
    result = (i64)hmje_audio_handle;
    goto done;
failed:
    result = hmje_audio_error(hr);
done:
    if (mix) hmje_audio_cofree(mix);
    if (device) device->lpVtbl->Release(device);
    if (enumerator) enumerator->lpVtbl->Release(enumerator);
    if (result < 0 && !hmje_audio_handle) hmje_audio_release();
    ReleaseSRWLockExclusive(&hmje_audio_lock);
    return result;
}
static i64 windows_audio_control(i64 handle, i64 command) {
    AcquireSRWLockExclusive(&hmje_audio_lock);
    i64 result = -9;
    if (handle <= 0 || (u64)handle != hmje_audio_handle) goto done;
    if (GetCurrentThreadId() != hmje_audio_owner) { result = -16; goto done; }
    HRESULT hr;
    if (command == AUDIO_CAPTURE_CONTROL_START) hr = hmje_audio_client->lpVtbl->Start(hmje_audio_client);
    else if (command == AUDIO_CAPTURE_CONTROL_STOP) hr = hmje_audio_client->lpVtbl->Stop(hmje_audio_client);
    else if (command == AUDIO_CAPTURE_CONTROL_CLOSE) {
        hmje_audio_client->lpVtbl->Stop(hmje_audio_client); hmje_audio_release(); result = 0; goto done;
    } else { result = -22; goto done; }
    result = SUCCEEDED(hr) ? 0 : hmje_audio_error(hr);
done:
    ReleaseSRWLockExclusive(&hmje_audio_lock);
    return result;
}
static i64 windows_audio_read(i64 handle, i64 address, i64 capacity, i64 metadata_address, i64 metadata_length) {
    AcquireSRWLockExclusive(&hmje_audio_lock);
    i64 result = -9;
    if (handle <= 0 || (u64)handle != hmje_audio_handle) goto done;
    if (GetCurrentThreadId() != hmje_audio_owner) { result = -16; goto done; }
    if (!address || capacity < 0 || !metadata_address || metadata_length < AUDIO_CAPTURE_FRAME_METADATA_SIZE) { result = -22; goto done; }
    UINT32 frames = 0;
    HRESULT hr = hmje_audio_capture->lpVtbl->GetNextPacketSize(hmje_audio_capture, &frames);
    if (FAILED(hr)) { result = hmje_audio_error(hr); goto done; }
    if (!frames) { result = 0; goto done; }
    if ((u64)capacity < (u64)frames * hmje_audio_channels * sizeof(float)) { result = -22; goto done; }
    BYTE *data = NULL; DWORD flags = 0; UINT64 position = 0, timestamp = 0;
    hr = hmje_audio_capture->lpVtbl->GetBuffer(hmje_audio_capture, &data, &frames, &flags, &position, &timestamp);
    if (FAILED(hr)) { result = hmje_audio_error(hr); goto done; }
    u64 bytes = (u64)frames * hmje_audio_channels * sizeof(float);
    if (bytes > (u64)capacity) {
        hmje_audio_capture->lpVtbl->ReleaseBuffer(hmje_audio_capture, 0); result = -22; goto done;
    }
    if (flags & AUDCLNT_BUFFERFLAGS_SILENT) memset((void *)(uintptr_t)address, 0, (size_t)bytes);
    else memcpy((void *)(uintptr_t)address, data, (size_t)bytes);
    hr = hmje_audio_capture->lpVtbl->ReleaseBuffer(hmje_audio_capture, frames);
    if (FAILED(hr)) { result = hmje_audio_error(hr); goto done; }
    u64 *metadata = (u64 *)(uintptr_t)metadata_address;
    metadata[0] = timestamp / 10; metadata[1] = hmje_audio_sequence++;
    metadata[2] = position > hmje_audio_next_position ? position - hmje_audio_next_position : 0;
    metadata[3] = frames; metadata[4] = flags;
    hmje_audio_next_position = position + frames;
    result = (i64)bytes;
done:
    ReleaseSRWLockExclusive(&hmje_audio_lock);
    return result;
}
/* Desktop Windows has no permission query/prompt API. Opening the stream is
 * authoritative: access denial is returned as -13. Do not claim granted. */
static i64 windows_audio_permission(i64 action) {
    return action == 0 || action == 1 ? AUDIO_PERMISSION_UNDETERMINED : -22;
}
