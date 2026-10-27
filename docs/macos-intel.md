# 인텔 맥(macOS x86_64)

인텔 맥은 Apple Silicon과 같은 명령으로 설치하고 빌드한다. 드라이버가 `uname -m`으로
기본 대상 아키텍처(x86_64)를 고릅니다. 초기 컴파일러는 명시한 Release 도구를 사용합니다.

## 설치

초기 컴파일러와 설치 절차는 [소스 빌드](building.md)를 따릅니다. Release 툴체인은 x86_64용을 고릅니다.

```sh
sh tools/build-from-release.sh "$RELEASE_PREFIX/lib/hmje/libexec/bin" "$PWD/build/native-bin"
HMJE_INSTALL_WARM=0 sh tools/install-native.sh "$PWD/build/install" "$PWD/build/native-bin"
```

- 필요: macOS 14 이상, Xcode 또는 Command Line Tools(clang·SDK).
- 도구·일반 실행 파일·앱의 기본 minos는 두 아키텍처 모두 14.0이다.
  제품 조정기는 manifest의 최소 시스템 버전 → `HMJE_MACOS_DEPLOYMENT_TARGET` →
  14.0 순서로 고른다. 도구 자체를 씨앗으로 빌드할 때의 clang 환경은
  `MACOSX_DEPLOYMENT_TARGET`으로 바꿀 수 있다. 인텔 맥 지원은 macOS 26이 마지막이다.

## 아키텍처 선택

| 명령 | 결과 |
|---|---|
| `hmjec --target posix-host-exe …` (macos-app도 같다) | 이 맥의 아키텍처 |
| `… --target-arch x86_64` / `aarch64` | 그 아키텍처(맥에서는 교차 링크가 된다) |
| `… --target-arch universal2` | arm64와 x86_64를 따로 빌드해 Mach-O마다 `lipo`로 합친다. 두 조각은 각자 서명을 지니고, 앱 번들은 합친 뒤 다시 서명한다(`HMJE_MACOS_SIGNING_IDENTITY`, 기본 ad-hoc). 두 빌드의 나머지 파일(자원·metallib·Info.plist)은 바이트가 같아야 한다 |
| `HMJE_NATIVE_ARCH=universal2 sh tools/build-native.sh …` | 도구 자체를 universal2로 — 설치본 하나가 두 맥에서 돈다 |

`HMJE_NATIVE_ARCH`는 `host`(기본)·`aarch64`·`x86_64`·`universal2`. 교차 빌드는 먼저 이 맥용
백엔드를 만들어 나머지 도구의 번역에 쓴다.

### universal2 설치를 기본으로 하지 않은 이유

소스에서 설치하는 지금의 흐름은 받는 맥에서 그 맥의 슬롯으로 도구를 만들므로 thin 도구로
충분하고, 빌드 시간도 절반이다. universal2 도구는 설치본을 105MB→129MB(+23%, 도구 17MB→43MB)로
키우는 대신 **미리 만든 배포본 하나**가 두 종류 맥에서 돌게 한다 — IDE 번들이나 내려받기용
압축본처럼 받는 맥에서 빌드하지 않는 배포에 쓴다. stage0 슬롯은 git 기록에 매 갱신마다 쌓이므로
thin 슬롯 두 개(16MB·22MB)로 둔다.

## x86_64에서 달라지는 것

- **inode ABI**: macOS x86_64 libSystem의 맨 이름 `stat`·`fstat`·`lstat`·`readdir`·`fdopendir`·
  `opendir`·`statfs`·`fts_*` 등은 32비트 inode의 옛 구조체를 준다(C 헤더는 `$INODE64`판으로
  돌린다). HMJE 외부 함수는 맨 이름으로 링크되므로 제품조정기가 macOS x86_64 링크에
  `-Wl,-alias,_X$INODE64,_X`를 더한다. arm64·iOS에는 64비트 판 하나뿐이다.
- 파이버 문맥 교환(`posix_host_fiber.h`)과 SHA-256(`host_support.c`)은 x86_64 경로가 따로 있다.
  CPU 기준은 `x86-64`(`HMJE_X86_64_HOST_MARCH`로 v2~v4·native).
- 계산 작업자 수: Apple Silicon은 성능 코어 수, 인텔은 논리 CPU 수.

## Apple Silicon에서 인텔 판 시험하기 (Rosetta 2)

`arch -x86_64`로 시작한 프로세스 트리에서는 `uname -m`이 `x86_64`라 인텔 맥과 같은 슬롯·기본값을 쓴다.

```sh
arch -x86_64 /usr/bin/python3 tests/selfhost_regressions/run.py --with-examples
python3 tests/selfhost_darwin_x86_64/run.py      # 목록·fstat·minos·universal2
tools/stage0-darwin-x86_64.sh bootstrap/darwin-aarch64/bin /tmp/stage0-x86   # 슬롯 재생성
```

Xcode의 `/usr/bin/clang`·`cc` 심은 Rosetta 셸 안에서도 arm64로 뜬다. 드라이버는 늘
`-target`을 주므로 산출물은 맞지만, 직접 C를 빌드할 때는 `-arch x86_64`를 적는다.
