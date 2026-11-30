# Sourced by the native drivers after resolving their own symlinks.
# Installation payloads are immutable; all generated state lives outside them.
if [ -z "${HMJE_CACHE_HOME:-}" ]; then
    case "$(uname -s)" in
        Darwin) HMJE_CACHE_HOME=${HOME:?HOME is required}/Library/Caches/hmje ;;
        *) HMJE_CACHE_HOME=${XDG_CACHE_HOME:-${HOME:?HOME is required}/.cache}/hmje ;;
    esac
fi
case "$HMJE_CACHE_HOME" in
    /*) ;;
    *) HMJE_CACHE_HOME=$PWD/$HMJE_CACHE_HOME ;;
esac
export HMJE_CACHE_HOME
# Report the selected executable's provenance, never the launcher's checkout.
# Metadata is bound to the complete executable bytes; stale/copied metadata
# cannot make an overridden or modified tool claim another source revision.
hmje_tool_revision() (
    HMJE_VERSION_TOOL=$1
    HMJE_VERSION_LINKS=0
    while [ -L "$HMJE_VERSION_TOOL" ]; do
        HMJE_VERSION_LINKS=$((HMJE_VERSION_LINKS + 1))
        [ "$HMJE_VERSION_LINKS" -le 64 ] || { printf 'unknown (symlink loop)'; exit; }
        HMJE_VERSION_LINK=$(readlink "$HMJE_VERSION_TOOL")
        case "$HMJE_VERSION_LINK" in
            /*) HMJE_VERSION_TOOL=$HMJE_VERSION_LINK ;;
            *) HMJE_VERSION_TOOL=$(dirname -- "$HMJE_VERSION_TOOL")/$HMJE_VERSION_LINK ;;
        esac
    done
    [ -f "$HMJE_VERSION_TOOL" ] && [ -x "$HMJE_VERSION_TOOL" ] || {
        printf 'unknown (missing executable)'; exit;
    }
    if command -v shasum >/dev/null 2>&1; then
        HMJE_VERSION_DIGEST=$(shasum -a 256 < "$HMJE_VERSION_TOOL")
    elif command -v sha256sum >/dev/null 2>&1; then
        HMJE_VERSION_DIGEST=$(sha256sum < "$HMJE_VERSION_TOOL")
    else
        printf 'unknown (SHA-256 unavailable)'; exit;
    fi
    HMJE_VERSION_DIGEST=${HMJE_VERSION_DIGEST%% *}
    HMJE_VERSION_DIRECTORY=$(CDPATH= cd -- "$(dirname -- "$HMJE_VERSION_TOOL")" && pwd)
    if [ -f "$HMJE_VERSION_DIRECTORY/tool-revisions.tsv" ]; then
        while IFS="$(printf '\t')" read -r HMJE_VERSION_SOURCE HMJE_VERSION_HASH HMJE_VERSION_NAME; do
            case "$HMJE_VERSION_SOURCE" in ''|'#'*) continue ;; esac
            if [ "$HMJE_VERSION_HASH" = "$HMJE_VERSION_DIGEST" ] && [ -n "$HMJE_VERSION_NAME" ]; then
                printf '%s (sha256 %s)' "$HMJE_VERSION_SOURCE" "$HMJE_VERSION_DIGEST"
                exit
            fi
        done < "$HMJE_VERSION_DIRECTORY/tool-revisions.tsv"
    fi
    printf 'unknown (sha256 %s)' "$HMJE_VERSION_DIGEST"
)
# HMJE_TOOLCHAIN_ROOT는 library/·platforms/를 파생하는 툴체인 뿌리다. 뿌리가 아닌 값(오타·설치
# 꾸러미 바깥 폴더·다른 판의 일부)이면 네이티브 링크 입력(platforms/tools/targets)을 못 찾아
# 자식 컴파일이 죽고, 원인이 가려진 채 "네이티브 병렬 컴파일에 실패했습니다" ICE로만 보였다.
# 올바른 뿌리가 아니면 알리고 무시한다(런처가 정한 기본 뿌리를 쓴다). 값이 비어 있으면
# 미설정과 같다. 자식 런처가 같은 경고를 되풀이하지 않도록 무시한 값은 환경에서 지운다.
hmje_check_toolchain_root() {
    [ -n "${HMJE_TOOLCHAIN_ROOT:-}" ] || { unset HMJE_TOOLCHAIN_ROOT; return 0; }
    if [ -d "$HMJE_TOOLCHAIN_ROOT/platforms/tools/targets" ] && [ -f "$HMJE_TOOLCHAIN_ROOT/library/Project.hmjep" ]; then
        return 0
    fi
    printf 'hmjec: 경고: HMJE_TOOLCHAIN_ROOT=%s는 툴체인 뿌리가 아니어서 무시합니다 (library/Project.hmjep와 platforms/tools/targets가 있는 폴더여야 합니다)\n' \
        "$HMJE_TOOLCHAIN_ROOT" >&2
    unset HMJE_TOOLCHAIN_ROOT
}
# Recursive AST/HMIR processing needs more than the POSIX default 8 MiB on x86_64.
# Reserve address space in this launcher process before native tools/workers
# start; the caller's shell and the system hard limit remain unchanged.
hmje_reserve_compiler_stack() {
    hmje_stack_soft=$(ulimit -S -s) || return 0
    case "$hmje_stack_soft" in unlimited) return 0 ;; esac
    [ "$hmje_stack_soft" -lt 65536 ] || return 0
    hmje_stack_hard=$(ulimit -H -s) || return 0
    hmje_stack_target=65536
    case "$hmje_stack_hard" in
        unlimited) ;;
        *)
            if [ "$hmje_stack_hard" -lt "$hmje_stack_target" ]; then
                hmje_stack_target=$hmje_stack_hard
            fi ;;
    esac
    # macOS commonly caps the stack just below 64 MiB. A child launcher
    # already at that cap must accept the reservation rather than fail again.
    if [ "$hmje_stack_target" -ge 32768 ] && [ "$hmje_stack_soft" -ge "$hmje_stack_target" ]; then
        return 0
    fi
    if [ "$hmje_stack_target" -lt 32768 ] ||
       ! ulimit -S -s "$hmje_stack_target"; then
        hmje_error '시스템의 실행 자원 제한 때문에 컴파일러 스택을 자동 확보하지 못했습니다'
        exit 2
    fi
}
hmje_validate_jobs() {
    case "$HMJE_JOBS" in
        ''|*[!0-9]*) hmje_error '작업 수(--jobs)는 1부터 64까지의 정수여야 합니다'; exit 2 ;;
    esac
    HMJE_JOB_VALUE=$HMJE_JOBS
    if [ "${#HMJE_JOB_VALUE}" -gt 2 ] || [ "$HMJE_JOB_VALUE" -lt 1 ] || [ "$HMJE_JOB_VALUE" -gt 64 ]; then
        hmje_error '작업 수(--jobs)는 1부터 64까지의 정수여야 합니다'; exit 2
    fi
}
if [ -d "$ROOT/libexec/bin" ]; then
    HMJE_TOOL_BIN=${HMJE_TOOL_BIN:-$ROOT/libexec/bin}
fi
# Shared-cache pruner lookup. Every driver that writes the default shared cache
# runs the same automatic check, whichever compiler it drives: an installed
# payload (libexec), a build-native output (HMJE_BOOTSTRAP_BIN/HMJE_TOOL_BIN or
# the directory of HMJE_FRONTEND), or a checkout's stage0 seed, which ships no
# pruner. For the last case the checkout links the HMJE policy and native
# traversal once per source revision into the cache's .tools directory. Prints nothing when no
# tool can be found or built; callers then skip maintenance.
hmje_cache_tool() {
    for HMJE_CACHE_CANDIDATE in "${HMJE_CACHE_TOOL:-}" "$ROOT/libexec/bin/hmjec-cache" \
        "${1:+$1/hmjec-cache}" "${HMJE_FRONTEND:+$(dirname -- "$HMJE_FRONTEND")/hmjec-cache}"; do
        if [ -n "$HMJE_CACHE_CANDIDATE" ] && [ -f "$HMJE_CACHE_CANDIDATE" ] && [ -x "$HMJE_CACHE_CANDIDATE" ]; then
            printf '%s\n' "$HMJE_CACHE_CANDIDATE"
            return 0
        fi
    done
    [ -f "$ROOT/tools/cache-prune.c" ] && [ -f "$ROOT/tools/cache-policy.ll" ] && \
        [ -f "$ROOT/tools/cache-policy-symbols.h" ] || return 0
    HMJE_CACHE_SUM=$(cat "$ROOT/tools/cache-prune.c" "$ROOT/tools/cache-policy.ll" "$ROOT/tools/cache-policy-symbols.h" | cksum 2>/dev/null | tr ' ' '-') || return 0
    HMJE_CACHE_BUILT=$HMJE_CACHE_HOME/v1/.tools/hmjec-cache-$HMJE_CACHE_SUM-$(uname -m)
    if [ ! -x "$HMJE_CACHE_BUILT" ]; then
        mkdir -p "$HMJE_CACHE_HOME/v1/.tools" 2>/dev/null || return 0
        HMJE_CACHE_PARTIAL=$HMJE_CACHE_BUILT.tmp.$$
        if "${CC:-cc}" -std=c11 -O2 -Wno-override-module "$ROOT/tools/cache-prune.c" "$ROOT/tools/cache-policy.ll" -o "$HMJE_CACHE_PARTIAL" >/dev/null 2>&1; then
            mv -f "$HMJE_CACHE_PARTIAL" "$HMJE_CACHE_BUILT" 2>/dev/null || { rm -f "$HMJE_CACHE_PARTIAL"; return 0; }
        else
            rm -f "$HMJE_CACHE_PARTIAL"
            return 0
        fi
    fi
    printf '%s\n' "$HMJE_CACHE_BUILT"
}

# A failed invocation must not leave a previous product looking freshly built.
# Never unlink special devices (--dump-deps uses /dev/null) or arbitrary folders.
hmje_failed_output_remove() {
    # hmje_run_hinted가 모은 stderr 임시 파일(신호로 끊긴 경우 남는다).
    [ -z "${HMJE_H_ERR:-}" ] || rm -f "$HMJE_H_ERR"
    [ "${HMJE_CHECK_ONLY:-0}" != 1 ] || return 0
    [ "$1" -ne 0 ] || return 0
    [ -n "$2" ] || return 0
    if [ -f "$2" ] || [ -L "$2" ]; then
        rm -f -- "$2"
    else
        case "$2" in *.app) rm -rf -- "$2" ;; esac
    fi
}

# ── 사용자에게 보이는 오류, 사전 점검, 외부 도구 실패 요약 ─────────────────────────
# 런처 오류는 한 줄 "hmjec: 오류: …" 로 시작한다. 이 접두사는 IDE가 빌드 출력에서 런처
# 오류를 가려내는 표지다(semtle-ide native/Sources/App/workspace.hmje 빌드줄해석,
# check.hmje 저장검사오류줄인가). 문구를 바꿀 때는 IDE의 대조도 같이 바꾼다.
# 옵션 이름·환경변수·타깃 이름과 `hmjec native …`, `HMJE_KEEP_TEMP=1: …` 줄은
# 기계가 읽는 표지라 번역하지 않는다. 성공 출력은 `만들었습니다: …`이며 옛 `wrote …`도 한 릴리스 동안 인식한다.
hmje_error() { printf 'hmjec: 오류: %s\n' "$*" >&2; }
hmje_note() { printf '  %s\n' "$*" >&2; }

# 패키지 관리자에 맞는 설치 명령 한 줄. 인자: apt 이름, dnf 이름, pacman 이름.
hmje_pkg_cmd() {
    if command -v apt-get >/dev/null 2>&1; then printf 'sudo apt install %s' "$1"
    elif command -v dnf >/dev/null 2>&1; then printf 'sudo dnf install %s' "$2"
    elif command -v pacman >/dev/null 2>&1; then printf 'sudo pacman -S %s' "$3"
    else printf '배포판의 패키지 관리자로 %s 설치' "$1"
    fi
}

hmje_cc_path() { command -v "${HMJE_CLANG:-clang}" 2>/dev/null; }
# <헤더>를 clang 전처리로 찾는다(배포판마다 다른 include 경로를 clang이 알고 있다).
hmje_header_found() {
    printf '#include <%s>\n' "$1" | "${HMJE_CLANG:-clang}" -E -x c - >/dev/null 2>&1
}
# 링커가 쓰는 libX.so(개발 패키지의 심볼릭 링크)를 clang에게 묻는다. 없으면 이름만 돌려준다.
hmje_library_found() {
    HMJE_LIB_PATH=$("${HMJE_CLANG:-clang}" -print-file-name="$1" 2>/dev/null) || return 1
    case "$HMJE_LIB_PATH" in /*) [ -e "$HMJE_LIB_PATH" ] ;; *) return 1 ;; esac
}
# 쓸 수 있는 macOS 개발자 폴더(명령줄 도구 또는 Xcode)를 찍는다. 없으면 실패.
hmje_macos_developer_dir() {
    if [ -n "${DEVELOPER_DIR:-}" ]; then
        HMJE_DD=$DEVELOPER_DIR
    else
        HMJE_DD=$(/usr/bin/xcode-select -p 2>/dev/null) || return 1
    fi
    [ -d "$HMJE_DD" ] || return 1
    [ -x "$HMJE_DD/usr/bin/clang" ] || [ -x "$HMJE_DD/Toolchains/XcodeDefault.xctoolchain/usr/bin/clang" ] || return 1
    printf '%s' "$HMJE_DD"
}
# 링크까지 하는 타깃인가(IR·HMIR만 내는 타깃은 clang이 필요 없다).
hmje_target_links() {
    case "$1" in
        posix-host-exe|macos-app|macos-launch-agent-pkg|ios-sim-app|ios-app|user) return 0 ;;
    esac
    return 1
}

hmje_missing_add() { HMJE_MISSING="${HMJE_MISSING:-}${HMJE_MISSING:+
}$1|$2"; }

# macOS 쪽 사전 점검: 명령줄 도구 또는 Xcode가 있어야 clang·SDK가 나온다.
hmje_scan_macos() {
    if ! hmje_macos_developer_dir >/dev/null; then
        if [ -n "${DEVELOPER_DIR:-}" ]; then
            hmje_missing_add "DEVELOPER_DIR($DEVELOPER_DIR)에 clang이 없습니다" "DEVELOPER_DIR을 지우거나 올바른 Xcode의 Contents/Developer 폴더로 바꾸세요"
        else
            hmje_missing_add "macOS 명령줄 도구(Command Line Tools)" "터미널에서 'xcode-select --install' 을 실행하세요(설치 창이 끝난 뒤 다시 시도). Xcode가 이미 있다면 'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer'"
        fi
    fi
    return 0
}
# Linux 쪽 사전 점검. clang은 모든 링크에 필요하다. X11·OpenSSL은 프로젝트에 따라 달라서
# (창 없는 프로젝트는 X11이, 네트워크를 안 쓰면 OpenSSL이 필요 없다) 여기서 막지 않고
# 빌드가 실패했을 때 원인 후보로 짚는다(hmje_explain_failure).
hmje_scan_linux() {
    if ! hmje_cc_path >/dev/null; then
        hmje_missing_add "clang (C 컴파일러, 최종 링크에 쓰입니다)" "$(hmje_pkg_cmd clang clang clang)"
        return 0
    fi
    # 접근성을 필수로 선언한 실행 환경만 막는다. 콘솔 앱에는 데스크톱 버스가 필요 없다.
    if [ "${HMJE_REQUIRE_ACCESSIBILITY:-0}" = 1 ]; then
        hmje_library_found libgio-2.0.so.0 || hmje_missing_add "AT-SPI D-Bus 글루(libgio)" "$(hmje_pkg_cmd libglib2.0-0t64 glib2 glib2)"
        hmje_library_found libatspi.so.0 || hmje_missing_add "AT-SPI2(libatspi)" "$(hmje_pkg_cmd libatspi2.0-0t64 at-spi2-core at-spi2-core)"
        command -v dbus-daemon >/dev/null 2>&1 || hmje_missing_add "D-Bus" "$(hmje_pkg_cmd dbus dbus dbus)"
    fi
    HMJE_LD_NAME=$("${HMJE_CLANG:-clang}" -print-prog-name=ld 2>/dev/null) || HMJE_LD_NAME=ld
    case "$HMJE_LD_NAME" in
        /*) [ -x "$HMJE_LD_NAME" ] || hmje_missing_add "링커 ld (binutils)" "$(hmje_pkg_cmd binutils binutils binutils)" ;;
        *) command -v "$HMJE_LD_NAME" >/dev/null 2>&1 || hmje_missing_add "링커 ld (binutils)" "$(hmje_pkg_cmd binutils binutils binutils)" ;;
    esac
}
# hmje_preflight OS TARGET: 빌드를 시작하기 전에 꼭 필요한 도구를 본다. OS = macos|linux|ios.
# 없으면 한국어 안내를 찍고 종료 코드 2로 끝낸다(조정기가 ICE로 바꿔 삼키기 전에).
hmje_preflight() {
    [ "${HMJE_SKIP_PREFLIGHT:-0}" != 1 ] || return 0
    hmje_target_links "$2" || return 0
    HMJE_MISSING=
    case "$1" in
        macos|ios) hmje_scan_macos ;;
        linux) hmje_scan_linux ;;
        *) return 0 ;;
    esac
    [ -n "$HMJE_MISSING" ] || return 0
    hmje_error '빌드에 필요한 도구가 없습니다.'
    printf '%s\n' "$HMJE_MISSING" | while IFS='|' read -r HMJE_M_ITEM HMJE_M_FIX; do
        hmje_note "- $HMJE_M_ITEM"
        hmje_note "    해결: $HMJE_M_FIX"
    done
    hmje_note '설치 상태 전체는 `hmjec --환경점검` 으로 한 번에 볼 수 있습니다.'
    exit 2
}
# iOS 앱은 Xcode 전체의 SDK가 필요하다(명령줄 도구에는 iphonesimulator·iphoneos SDK가 없다).
# xcode-select가 명령줄 도구를 가리키고 Xcode.app이 설치돼 있으면 DEVELOPER_DIR을 Xcode로
# 돌려 그대로 이어 간다. 인자: SDK 이름(iphonesimulator|iphoneos).
hmje_ios_prepare() {
    [ "${HMJE_SKIP_PREFLIGHT:-0}" != 1 ] || return 0
    [ "$(uname -s)" = Darwin ] || return 0
    HMJE_XCRUN=${HMJE_XCRUN:-/usr/bin/xcrun}
    if "$HMJE_XCRUN" -sdk "$1" --show-sdk-path >/dev/null 2>&1; then return 0; fi
    if [ -z "${DEVELOPER_DIR:-}" ]; then
        # HMJE_XCODE_APPS: 찾아볼 Xcode.app 목록(공백으로 구분, 시험용으로 바꿀 수 있다).
        for HMJE_XCODE in ${HMJE_XCODE_APPS:-/Applications/Xcode.app /Applications/Xcode-beta.app /Applications/Xcode*.app}; do
            [ -d "$HMJE_XCODE/Contents/Developer" ] || continue
            if DEVELOPER_DIR=$HMJE_XCODE/Contents/Developer "$HMJE_XCRUN" -sdk "$1" --show-sdk-path >/dev/null 2>&1; then
                DEVELOPER_DIR=$HMJE_XCODE/Contents/Developer
                export DEVELOPER_DIR
                return 0
            fi
        done
    fi
    case "$1" in iphoneos) HMJE_SDK_LABEL='iOS 기기 SDK(iphoneos)' ;; *) HMJE_SDK_LABEL='iOS 시뮬레이터 SDK(iphonesimulator)' ;; esac
    hmje_error "$HMJE_SDK_LABEL를 찾지 못했습니다. iOS 앱은 명령줄 도구가 아니라 Xcode 전체가 필요합니다."
    if [ -n "${DEVELOPER_DIR:-}" ]; then
        hmje_note "해결: DEVELOPER_DIR이 $DEVELOPER_DIR 를 가리킵니다. Xcode.app/Contents/Developer 로 바꾸거나 DEVELOPER_DIR을 지우세요."
    elif [ -d /Applications/Xcode.app ]; then
        hmje_note "해결: Xcode가 설치돼 있지만 SDK가 보이지 않습니다. 'sudo xcodebuild -runFirstLaunch' 로 첫 실행 설정을 마치고,"
        hmje_note "      'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer' 로 Xcode를 선택하세요(또는 DEVELOPER_DIR 지정)."
    else
        hmje_note '해결: App Store에서 Xcode를 설치하고 한 번 실행해 라이선스를 동의한 뒤,'
        hmje_note "      'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer' 로 Xcode를 선택하세요."
    fi
    hmje_note '시뮬레이터 런타임은 Xcode > Settings > Components 에서 받습니다.'
    exit 2
}

hmje_sanitize_target() {
    case "$(uname -s):$1:$2" in
        Darwin:posix-host-exe:|Darwin:posix-host-exe:darwin|Darwin:posix-host-exe:Darwin|Darwin:posix-host-exe:macOS|Darwin:macos-app:|Darwin:macos-app:darwin|Darwin:macos-app:Darwin|Darwin:macos-app:macOS|Darwin:ios-sim-app:) ;;
        *) hmje_error "--sanitize=address는 이 대상에서 지원하지 않습니다: $1 (${2:-$(uname -s)}). 지원 대상: macOS posix-host-exe·macos-app, iOS 시뮬레이터 ios-sim-app"; exit 2 ;;
    esac
    if [ "${HMJE_CHECK_ONLY:-0}" = 1 ] || [ "$3" = 1 ]; then
        hmje_error '--sanitize=address에는 실행 파일 또는 앱을 만드는 빌드가 필요합니다'
        exit 2
    fi
}

hmje_resolve_link() {
    HMJE_RL=$1
    while [ -L "$HMJE_RL" ]; do
        HMJE_RL_TARGET=$(readlink "$HMJE_RL")
        case "$HMJE_RL_TARGET" in /*) HMJE_RL=$HMJE_RL_TARGET ;; *) HMJE_RL=$(dirname -- "$HMJE_RL")/$HMJE_RL_TARGET ;; esac
    done
    printf '%s/%s' "$(CDPATH= cd -- "$(dirname -- "$HMJE_RL")" 2>/dev/null && pwd -P)" "$(basename -- "$HMJE_RL")"
}

# hmjec --환경점검: 설치 상태를 한 번에 보여 준다. 필수가 빠졌으면 종료 코드 1.
hmje_doctor() {
    HMJE_D_FAIL=0
    case "$(uname -s)" in Darwin) HMJE_D_OS=macos; HMJE_D_NAME=macOS ;; Linux) HMJE_D_OS=linux; HMJE_D_NAME=Linux ;; *) HMJE_D_OS=other; HMJE_D_NAME=$(uname -s) ;; esac
    printf '훈민정음 빌드 환경 점검 (%s %s)\n' "$HMJE_D_NAME" "$(uname -m)"
    printf '  설치 위치: %s\n' "$ROOT"
    hmje_doctor_line() { printf '  [%s] %s\n' "$1" "$2"; }
    case "$HMJE_D_OS" in
    macos)
        if HMJE_D_DIR=$(hmje_macos_developer_dir); then
            hmje_doctor_line 통과 "명령줄 도구/Xcode: $HMJE_D_DIR"
        else
            hmje_doctor_line 없음 "macOS 명령줄 도구 — 'xcode-select --install' 을 실행하세요"
            HMJE_D_FAIL=1
        fi
        if /usr/bin/xcrun -sdk iphonesimulator --show-sdk-path >/dev/null 2>&1; then
            hmje_doctor_line 통과 'iOS 시뮬레이터 SDK (Xcode)'
        elif [ -d /Applications/Xcode.app ]; then
            hmje_doctor_line 안내 "iOS 시뮬레이터 SDK가 선택되지 않았습니다 — 'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer' (iOS 앱을 만들 때만 필요, hmjec는 DEVELOPER_DIR을 자동으로 Xcode로 돌려 줍니다)"
        else
            hmje_doctor_line 안내 'Xcode 없음 — iOS 앱을 만들 때만 필요합니다(App Store의 Xcode)'
        fi
        ;;
    linux)
        if HMJE_D_CC=$(hmje_cc_path); then
            hmje_doctor_line 통과 "clang: $HMJE_D_CC"
            hmje_library_found libX11.so && hmje_header_found X11/Xlib.h \
                && hmje_doctor_line 통과 'libx11-dev (창을 띄우는 앱)' \
                || hmje_doctor_line 없음 "libx11-dev — $(hmje_pkg_cmd libx11-dev libX11-devel libx11) (화면 앱에 필요)"
            hmje_header_found openssl/ssl.h && hmje_library_found libssl.so \
                && hmje_doctor_line 통과 'libssl-dev (HmjeUI·HmjeNetwork 앱)' \
                || hmje_doctor_line 없음 "libssl-dev — $(hmje_pkg_cmd libssl-dev openssl-devel openssl) (HmjeUI·HmjeNetwork 앱에 필요)"
            hmje_library_found libgio-2.0.so.0 && hmje_library_found libatspi.so.0 && command -v dbus-daemon >/dev/null 2>&1 \
                && hmje_doctor_line 통과 '접근성: libgio·libatspi·D-Bus (실행 세션에 at-spi2-core도 필요)' \
                || hmje_doctor_line 안내 "접근성 의존성 — $(hmje_pkg_cmd 'libglib2.0-0t64 libatspi2.0-0t64 at-spi2-core dbus' 'glib2 at-spi2-core dbus' 'glib2 at-spi2-core dbus')"
            HMJE_D_LD=$("$HMJE_D_CC" -print-prog-name=ld 2>/dev/null) || HMJE_D_LD=ld
            if case "$HMJE_D_LD" in /*) [ -x "$HMJE_D_LD" ] ;; *) command -v "$HMJE_D_LD" >/dev/null 2>&1 ;; esac; then
                hmje_doctor_line 통과 'ld (binutils)'
            else
                hmje_doctor_line 없음 "ld — $(hmje_pkg_cmd binutils binutils binutils)"
                HMJE_D_FAIL=1
            fi
        else
            hmje_doctor_line 없음 "clang — $(hmje_pkg_cmd clang clang clang)"
            HMJE_D_FAIL=1
        fi
        if command -v ldconfig >/dev/null 2>&1 || [ -x /sbin/ldconfig ]; then
            if { ldconfig -p 2>/dev/null || /sbin/ldconfig -p 2>/dev/null; } | grep -q 'libssl\.so\.3'; then
                hmje_doctor_line 통과 'libssl.so.3 (앱 실행 시 필요)'
            else
                hmje_doctor_line 안내 "libssl.so.3 없음 — $(hmje_pkg_cmd libssl3 openssl-libs openssl) (HmjeUI·HmjeNetwork 앱을 실행하려면)"
            fi
        fi
        ;;
    *)
        hmje_doctor_line 없음 '이 운영체제는 지원 대상이 아닙니다'
        HMJE_D_FAIL=1
        ;;
    esac
    # PATH: macOS에서는 hmjec가 .app 안쪽에 들어 있어 터미널에서 바로 부를 수 없다.
    HMJE_D_SELF=$(hmje_resolve_link "$ROOT/bin/hmjec")
    HMJE_D_ONPATH=$(command -v hmjec 2>/dev/null) || HMJE_D_ONPATH=
    if [ -n "$HMJE_D_ONPATH" ] && [ "$(hmje_resolve_link "$HMJE_D_ONPATH")" = "$HMJE_D_SELF" ]; then
        hmje_doctor_line 통과 "PATH의 hmjec: $HMJE_D_ONPATH"
    else
        if [ -n "$HMJE_D_ONPATH" ]; then
            hmje_doctor_line 안내 "PATH의 hmjec($HMJE_D_ONPATH)는 이 설치본이 아닙니다"
        else
            hmje_doctor_line 안내 '터미널에서 hmjec를 바로 부를 수 없습니다(PATH에 없음)'
        fi
        case "$(basename -- "${SHELL:-sh}")" in zsh) HMJE_D_RC='~/.zshrc' ;; bash) HMJE_D_RC='~/.bashrc' ;; *) HMJE_D_RC='셸 시작 파일' ;; esac
        printf '    이 터미널에서만: export PATH="%s/bin:$PATH"\n' "$ROOT"
        printf '    계속 쓰려면 위 줄을 %s에 추가하거나, PATH에 있는 폴더에 링크를 만드세요:\n' "$HMJE_D_RC"
        printf '      mkdir -p ~/.local/bin && ln -sf "%s/bin/hmjec" ~/.local/bin/hmjec\n' "$ROOT"
    fi
    if [ "$HMJE_D_FAIL" -eq 0 ]; then
        printf '필수 항목은 모두 갖춰져 있습니다.\n'
    else
        printf '필수 항목이 빠져 있습니다. 위 [없음] 줄의 해결 방법을 따른 뒤 다시 실행하세요.\n'
    fi
    return "$HMJE_D_FAIL"
}

# 실패 원인 짚기: 외부 도구(clang·ld) 원문은 그대로 두고 그 앞에 한국어 요약을 붙인다.
# 조정기가 clang 출력을 삼켜 ICE 한 줄만 남기는 경우도 있어, 환경을 다시 점검해 후보를 낸다.
hmje_err_has() { grep -q -i -E "$1" "$HMJE_X_ERR" 2>/dev/null; }
hmje_cause() {
    HMJE_X_FOUND=1
    hmje_error "$1"
    shift
    for HMJE_X_LINE do hmje_note "$HMJE_X_LINE"; done
}
hmje_explain_failure() {
    HMJE_X_OS=$1
    HMJE_X_ERR=$3
    HMJE_X_FOUND=0
    # 컴파일러가 clang/ld 실패를 ICE 한 줄로 삼킨 네이티브 단계 메시지만 '가려졌다'고 본다.
    # HMJE 컴파일러 자체의 ICE·진단(예: HMJE LLVM backend 실패)은 외부 도구 탓으로 돌리지 않는다.
    HMJE_X_HIDDEN=0
    hmje_err_has '네이티브 병렬 컴파일에 실패|전체 LLVM IR 오브젝트 컴파일 실패|POSIX 최종 링크 실패|window runtime 컴파일에 실패' && HMJE_X_HIDDEN=1
    case "$HMJE_X_OS" in
    linux)
        if ! hmje_cc_path >/dev/null || hmje_err_has 'clang: (command )?not found|clang: No such file|도구 내용을 읽을 수 없습니다: clang'; then
            hmje_cause 'C 컴파일러 clang을 찾지 못했습니다. 훈민정음은 clang으로 네이티브 코드를 만들고 링크합니다.' \
                "해결: $(hmje_pkg_cmd clang clang clang)" \
                '이미 설치했다면 PATH를 확인하거나 HMJE_CLANG=/경로/clang 으로 위치를 알려 주세요.'
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has 'unable to execute command.*"ld"|Executable "ld" doesn.t exist|(^|[ :])ld: (command )?not found'; then
            hmje_cause '링커 ld를 찾지 못했습니다.' "해결: $(hmje_pkg_cmd binutils binutils binutils)"
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has "openssl/[a-z0-9_]+\\.h.*(file not found|No such file)|cannot find -l(ssl|crypto)|library 'ssl' not found|library 'crypto' not found"; then
            hmje_cause 'OpenSSL 개발 파일(libssl-dev)이 없습니다. HmjeUI·HmjeNetwork를 쓰는 앱은 빌드할 때 OpenSSL 헤더가 필요합니다.' \
                "해결: $(hmje_pkg_cmd libssl-dev openssl-devel openssl)" \
                '(앱을 실행하는 컴퓨터에는 libssl.so.3 — Ubuntu의 libssl3t64 — 가 필요합니다.)'
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has "X11/[A-Za-z0-9_/]+\\.h.*(file not found|No such file)|cannot find -lX11|library 'X11' not found"; then
            hmje_cause 'X11 개발 파일(libx11-dev)이 없습니다. 창을 띄우는 앱은 빌드할 때 X11 헤더가 필요합니다.' \
                "해결: $(hmje_pkg_cmd libx11-dev libX11-devel libx11)"
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && [ "$HMJE_X_HIDDEN" -eq 1 ]; then
            # 컴파일러가 clang 출력을 보여 주지 않은 경우: 흔한 빠진 패키지를 후보로 짚는다.
            HMJE_X_MISS=
            hmje_library_found libX11.so && hmje_header_found X11/Xlib.h || HMJE_X_MISS="${HMJE_X_MISS}  - libx11-dev: $(hmje_pkg_cmd libx11-dev libX11-devel libx11)
"
            hmje_header_found openssl/ssl.h && hmje_library_found libssl.so || HMJE_X_MISS="${HMJE_X_MISS}  - libssl-dev: $(hmje_pkg_cmd libssl-dev openssl-devel openssl)
"
            if [ -n "$HMJE_X_MISS" ]; then
                hmje_cause '네이티브 컴파일 또는 링크가 실패했고, 다음 개발 패키지가 설치되어 있지 않습니다(원인 후보):'
                printf '%s' "$HMJE_X_MISS" >&2
                hmje_note '(창이 없는 프로젝트는 libx11-dev가, 네트워크를 쓰지 않으면 libssl-dev가 필요 없을 수 있습니다.)'
            fi
        fi
        ;;
    macos|ios)
        if hmje_err_has 'invalid active developer path|xcrun: error|xcode-select: error|no developer tools were found|Xcode.*license'; then
            if hmje_err_has 'license'; then
                hmje_cause 'Xcode 라이선스에 아직 동의하지 않았습니다.' "해결: 터미널에서 'sudo xcodebuild -license accept' 를 실행하세요."
            else
                hmje_cause 'macOS 명령줄 도구(Command Line Tools)가 없거나 선택이 깨졌습니다.' \
                    "해결: 터미널에서 'xcode-select --install' 을 실행하세요." \
                    "Xcode가 이미 있다면 'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer'"
            fi
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has 'unable to find sdk|SDK "(iphone[a-z]*|macosx)" cannot be located|iphonesimulator SDK|iphoneos SDK'; then
            hmje_cause 'Xcode SDK를 찾지 못했습니다. iOS 앱은 명령줄 도구가 아니라 Xcode 전체가 필요합니다.' \
                "해결: Xcode를 설치하고 'sudo xcode-select -s /Applications/Xcode.app/Contents/Developer' 로 선택하세요."
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has 'ld\.lld.*(not found|needs)|needs ld\.lld'; then
            hmje_cause 'lld 링커(ld.lld)가 없습니다.' '해결: brew install lld'
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && hmje_err_has 'ld: library (not found )?for -l'; then
            hmje_cause '링커가 필요한 라이브러리를 찾지 못했습니다(아래 원문의 -l 뒤 이름).' \
                "해결: 명령줄 도구/Xcode를 새로 설치하거나 'xcode-select --install' 로 SDK를 다시 받으세요."
        fi
        if [ "$HMJE_X_FOUND" -eq 0 ] && [ "$HMJE_X_HIDDEN" -eq 1 ] && ! hmje_macos_developer_dir >/dev/null; then
            hmje_cause 'macOS 명령줄 도구(Command Line Tools)가 설치되어 있지 않습니다.' "해결: 터미널에서 'xcode-select --install' 을 실행하세요."
        fi
        ;;
    esac
    return 0
}
# hmje_run_hinted OS TARGET 명령...: 명령이 실패하면 stderr 원문은 그대로 두고 한국어 원인 요약을 붙인다.
#  - 기본: stderr를 모았다가 요약을 원문보다 먼저 찍고 원문을 잇는다(성공이면 모은 stderr를 그대로 내보낸다).
#  - HMJE_LIVE_STDERR=1(--계측·--verbose 빌드, IDE 빌드): 계측 줄이 실시간으로 흘러야 하므로 stderr를
#    곧바로 내보내고(tee), 실패하면 끝에 요약을 덧붙인다.
#  - HMJE_RAW_ERRORS=1: 요약 없이 그대로 돌린다.
hmje_run_hinted() {
    HMJE_H_OS=$1
    HMJE_H_TARGET=$2
    shift 2
    if [ "${HMJE_RAW_ERRORS:-0}" = 1 ]; then "$@"; return $?; fi
    # 프로젝트 조정기가 hmjec-selfhost를 다시 부르므로(안쪽 실행) 요약은 가장 바깥 런처가 한 번만 붙인다.
    if [ "${HMJE_HINTED:-0}" = 1 ]; then "$@"; return $?; fi
    HMJE_HINTED=1
    export HMJE_HINTED
    HMJE_H_ERR=$(mktemp "${TMPDIR:-/tmp}/hmje-stderr.XXXXXXXX") || { "$@"; return $?; }
    if [ "${HMJE_LIVE_STDERR:-0}" = 1 ]; then
        HMJE_H_STATUSFILE=$HMJE_H_ERR.status
        { { if "$@"; then echo 0 >"$HMJE_H_STATUSFILE"; else echo $? >"$HMJE_H_STATUSFILE"; fi; } 2>&1 1>&3 3>&- | tee "$HMJE_H_ERR" >&2; } 3>&1
        HMJE_H_STATUS=$(cat "$HMJE_H_STATUSFILE" 2>/dev/null) || HMJE_H_STATUS=1
        rm -f "$HMJE_H_STATUSFILE"
        [ -n "$HMJE_H_STATUS" ] || HMJE_H_STATUS=1
        if [ "$HMJE_H_STATUS" -ne 0 ]; then
            HMJE_H_SUMMARY=$(hmje_explain_failure "$HMJE_H_OS" "$HMJE_H_TARGET" "$HMJE_H_ERR" 2>&1) || HMJE_H_SUMMARY=
            if [ -n "$HMJE_H_SUMMARY" ]; then
                printf '%s\n' '--- 위 출력에 대한 요약 ---' >&2
                printf '%s\n' "$HMJE_H_SUMMARY" >&2
            fi
        fi
    else
        if "$@" 2>"$HMJE_H_ERR"; then HMJE_H_STATUS=0; else HMJE_H_STATUS=$?; fi
        if [ "$HMJE_H_STATUS" -ne 0 ]; then
            HMJE_H_SUMMARY=$(hmje_explain_failure "$HMJE_H_OS" "$HMJE_H_TARGET" "$HMJE_H_ERR" 2>&1) || HMJE_H_SUMMARY=
            if [ -n "$HMJE_H_SUMMARY" ]; then
                printf '%s\n' "$HMJE_H_SUMMARY" >&2
                printf '%s\n' '--- 아래는 도구가 낸 원문입니다 ---' >&2
            fi
        fi
        cat "$HMJE_H_ERR" >&2
    fi
    rm -f "$HMJE_H_ERR"
    HMJE_H_ERR=
    HMJE_HINTED=0
    return "$HMJE_H_STATUS"
}
