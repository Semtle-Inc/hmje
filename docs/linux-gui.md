# Linux desktop GUI host

Linux `posix-host-exe` products with a window entry use
`platforms/tools/targets/posix_host_x11.c`. An X11 server is required; Xwayland
provides the same connection on Wayland desktops through `DISPLAY`. The host
opens a resizable TrueColor 24-bit window, accepts canonical XRGB8888 CPU
framebuffer blits, and commits them with `XPutImage`. `SYS_GPU_COMMAND` reports
the CPU raster policy and leaves GPU commands unsupported, so HmjeUI's
existing command interpreter draws the pixels. This avoids a Vulkan/OpenGL
runtime dependency. Console products still link `posix_host_headless.c`.

On Ubuntu 24.04, building GUI products requires `clang`, `libx11-dev`, and the
normal HMJE toolchain prerequisites. Running them requires `libx11-6`, an X11
display or Xwayland, and the application fonts/assets. A headless test can use
`xvfb`. `tools/install-native.sh` copies the backend into a fresh prefix; see [source builds](building.md).
`tools/build-native.sh` vendors pinned HmjeUI and companion libraries.

The POSIX `hmjec` launchers reserve a 64 MiB soft stack for the native compiler
and its semantic workers before starting them. Recursive AST/HMIR processing in a
large UI project can exceed Linux's default 8 MiB on x86_64. The reservation is
local to the compiler process tree: the invoking shell and the system hard
limit stay unchanged, and an existing larger/unlimited stack is preserved.
A hard limit below 32 MiB produces a resource diagnostic before native startup;
a cap between 32 and 64 MiB bounds the reservation. The reservation does not add stack settings to emitted application binaries.

Apps that import HmjeNetwork, including HunminIDE, also need `libssl-dev` at
build time and `libssl3t64` at runtime on Ubuntu 24.04. The Linux installer
uses `sha256sum` when `shasum` is absent.

Beta 2 packages require glibc 2.38 or newer and were verified on Ubuntu 24.04.
Ubuntu 22.04 is not a supported or verified package target for this release.
`hmjec --환경점검` reports missing build packages. A failed clang/linker invocation
prints a Korean summary before the original tool output.

The legacy input stream receives mouse move/button/wheel, physical key events,
Unicode text commits and composition preedit through XIM/Xutf8LookupString,
surface resize, and app
close. `SYS_INPUT_POLL2` publishes the mouse samples as 128-byte pointer
records. `SYS_FRAMEBUFFER_INFO` reports the HiDPI surface scale (see below).
`SYS_UI_WINDOW` supports multiple windows with LLVM coroutine frames managed
by the common HMJE window core; Xlib, XIM and accessibility stay on one UI thread. Clipboard writes own the X11
`CLIPBOARD` selection; reads try `CLIPBOARD` then `PRIMARY` and request UTF-8
first, then XA_STRING. The owner must remain alive to serve selection requests.
Transfers are limited to 10 MB and wait up to one second; X11 INCR transfers
are not implemented.
XIM preedit callbacks publish the composition string and caret to the existing
text-input stream. An XIM-capable input method (such as IBus Hangul) must be
running for live Korean composition; the headless probe injects callbacks.

XDND accepts local file URIs, UTF-8 text, PNG and JPEG image selections. File paths are percent-decoded and
normalized to NFC with `libunistring` (`libunistring.so.5`, `.so.2`, or `.so.6`)
before they reach HmjeUI. The library is loaded at runtime; when unavailable,
the host rejects file drops rather than delivering paths outside the NFC contract.

For a GUI project that declares `URL 스킴`, the Linux build writes
`<executable>.url-schemes`. Install it with
`hmje-install-linux-app <executable> <prefix>`; this copies the binary, assets,
and metadata to `<prefix>/libexec/hmje-apps/`, writes a `.desktop` file into
`${XDG_DATA_HOME:-~/.local/share}/applications`, and registers each
`x-scheme-handler/<scheme>` with `xdg-mime` (Ubuntu `xdg-utils`) when available. Set
`HMJE_LINUX_URL_REGISTER=0` to leave the default handler unchanged. The desktop
entry uses `%u` and forwards subsequent URL launches to the first process over
an abstract Unix socket with same-user credential checks. `SYS_APP_OPEN_URL`
(120) reports and pops queued UTF-8 URLs. `SYS_SOCKET_LISTEN` and
`SYS_SOCKET_ACCEPT` (118/119) remain in the POSIX shim.

HmjeUI's Linux file picker uses the FileChooser desktop portal on the session
D-Bus. It loads `libgio-2.0.so.0` and `libglib-2.0.so.0` (Ubuntu
`libglib2.0-0t64`) at runtime, so their
development headers are not required. If the portal is unavailable, it invokes
`zenity --file-selection` (with `--save` for save). Install `zenity` to support
non-portal desktops. If neither service exists, the API returns unsupported
(`-2`); cancel returns `0`.

## HiDPI scale

The v4 framebuffer query (96 bytes) returns exact 16.16 pixels per logical
point in word 11. Legacy word 6 and resize event bits 48..55 remain rounded
integers. Framebuffer, pointer and drop coordinates are X pixels. Window open,
fit-content and saved sizes use logical points, converted with nearest rounding.
HmjeUI reads v4 after each resize and rasterizes text at the physical EM size.

The first valid value wins:

1. `HMJE_LINUX_SCALE`, a decimal scale from 1 to 4;
2. `GDK_SCALE`, an integer from 1 to 4 (including 1);
3. `Xft.dpi` from the root `RESOURCE_MANAGER` property, divided by 96 and
   clamped to 1..4;
4. 1.

Invalid environment values are reported and skipped. `Xvfb -dpi` and physical
monitor millimetres do not override Xft.dpi. The host watches RESOURCE_MANAGER
changes, resizes every open window to preserve its point size and sends resize
notifications even if pixel dimensions stay equal. Environment overrides apply
at launch. X11 exposes this session-wide density; moving between monitors without
an Xft resource change does not supply per-monitor DPI. Under Xwayland a compositor
may still resample the final X surface; native Wayland fractional-scale support
requires a separate backend.

The host keeps the last completed frame in a server pixmap and installs it as
the window background before requesting a DPI resize. The server can therefore
fill exposed pixels while the application is drawing its next frame, even if
ConfigureNotify/Expose arrive after the current event poll. Presentation does
not consume input events.

`platforms/tests/linux_x11_host/run.sh` covers integer compatibility, decimal
selection, native fractional window dimensions, dynamic Xft changes, framebuffer
versions, pixel readback before the next application present or Expose poll,
queued short clicks and pointer units under Xvfb.

AT-SPI accessibility is still absent: the Linux host does not publish HmjeUI
roles, labels, values, focus, actions or text ranges on the session accessibility
bus. The common HmjeUI tree remains in process, but Linux screen readers
cannot inspect or activate it. Secure text accessibility is likewise unavailable.
Implementing it requires a per-window AT-SPI object tree and action bridge.

The repeatable backend probe uses an Ubuntu 24.04 container with `libx11-dev`
and `xvfb` and must run in a disposable container:

```sh
docker build -t hmje-linux-gui-test:arm64 \
  -f platforms/tests/linux_x11_host/Dockerfile .
docker run --rm -v "$PWD:/src:ro" -w /src hmje-linux-gui-test:arm64 \
  sh platforms/tests/linux_x11_host/run.sh
```

The probe compares pixels read back from Xvfb after a framebuffer blit, then
checks resize, a mouse press, ASCII and Korean Unicode text commits, preedit
updates, cross-process clipboard selections, URL forwarding, close and the
HiDPI scale cases.

The HmjeUI Input Gallery integration test builds a Linux executable with the
selected `hmjec`, launches it under Xvfb, clicks its text field, enters `a한`,
resizes to 900×700, sends `WM_DELETE_WINDOW`, and compares all three captured
frames to the golden pixel hashes from Ubuntu 24.04 ARM64. The captured PNGs are
in `platforms/tests/linux_x11_host/evidence`.
The HunminIDE Linux startup screenshot from the same Xvfb setup is
`platforms/tests/linux_x11_host/evidence/hunmin-ide-linux-arm64-followup.png`.

XDND v5 receives local `text/uri-list` file paths, UTF-8 text and `image/png`
or `image/jpeg` bytes from other
applications. The X11 host exposes enter, move, leave and drop records through
`SYS_UI_DRAG_DROP` (140), scoped to the receiving window. It does not start OS
drag sessions. File URIs are percent decoded to
absolute paths and normalized to NFC with `libunistring` (see above). Transfers over
8 MiB are rejected; XDND incremental (`INCR`) selections are assembled with
the same limit for images, text and URI lists.
`HMJE_TEST_OUTPUT` is a disposable directory containing a candidate installed
at `install/` by `tools/install-native.sh`; `HMJE_UI_ROOT` names the pinned
hmje-ui checkout.

```sh
docker run --rm -v "$PWD:/src:ro" -v "$HMJE_UI_ROOT:/ui:ro" \
  -v "$HMJE_TEST_OUTPUT:/out" -w /src \
  -e HMJEC=/out/install/bin/hmjec -e HMJE_UI_ROOT=/ui \
  -e HMJE_X11_OUTPUT_PREFIX=/out/gallery \
  hmje-linux-gui-test:arm64 sh platforms/tests/linux_x11_host/run_gallery.sh
```
