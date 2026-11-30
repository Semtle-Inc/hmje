# Windows 네이티브 설치

Beta 3는 Windows 11 ARM64와 x64 패키지를 제공합니다. 이전 판에서 올릴 때는 실행 중인 훈민정음을 닫고 새 폴더에 압축을 풀어 `Install.cmd`를 실행하십시오. ZIP에는 툴체인이 함께 들어 있고, 설치기는 툴체인 묶음이 하나뿐인지와 필수 파일을 먼저 확인합니다. ZIP의 `app\HunminIDE.exe`를 바로 실행해도 동봉된 툴체인을 쓰지만, `Install.cmd`를 실행하기 전에는 명령 프롬프트의 `hmjec`가 이전 판일 수 있습니다. `HMJEC` 환경 변수가 있으면 그 값이 먼저 쓰이므로 새 경로로 바꾸거나 지우십시오.

## 준비물

빌드에는 LLVM의 `clang.exe`와 MSVC Build Tools의 C++ 개발 도구, Windows SDK가 필요합니다. 패키지에는 포함되지 않습니다. LLVM은 `winget install LLVM.LLVM`, MSVC Build Tools와 Windows SDK는 `winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"`로 설치할 수 있습니다. 설치한 뒤 `Install.cmd`를 다시 실행하거나 `HMJE_WINDOWS_CLANG`으로 `clang.exe`를 지정합니다. Visual Studio 없이 C 런타임과 Windows SDK 사본을 쓰려면 환경 변수 `INCLUDE`와 `LIB`가 둘(`vcruntime.h`·`libcmt.lib`, `windows.h`·`kernel32.lib`)을 함께 가리키게 합니다. 그러면 `vswhere`·`Windows Kits` 대신 그 경로를 씁니다. 사전 점검이 빠진 구성요소를 한국어로 안내합니다.

코드 서명이 없어 SmartScreen 경고가 나올 수 있습니다. 긴 ZIP 경로 때문에 압축 해제가 막히면 파일 이름과 위치를 짧게 줄입니다(예: `C:\hunmin`). 툴체인은 248자를 넘는 경로를 `\\?\` 접두로 열므로 깊은 체크아웃·캐시에도 시스템의 `LongPathsEnabled` 정책이 필요 없습니다. 다만 실행 파일 자체는 260자 아래에 두어야 합니다. Windows 설치본에는 미리 컴파일한 SDK가 아직 없어 첫 빌드가 macOS보다 오래 걸립니다.

## 소스에서 빌드

호스트와 같은 아키텍처의 Release 툴체인을 먼저 설치하고 [소스 빌드](building.md#Windows-11)의 PowerShell 절차를 따릅니다. `-TargetArch aarch64`는 ARM64, `-TargetArch x86_64`는 x64입니다. 공개 프로파일은 동봉 `libraries/`를 사용하며 고정 목록이 공개 lock과 맞아야 합니다.

`tools/install-windows-native.ps1`은 새 prefix에 툴체인을 설치합니다. `-NoActivate`는 기본 툴체인을 바꾸지 않으며 `-NoPath`는 PATH를 고치지 않습니다. 이미 다른 실행 파일이 있는 설치 위치는 거부합니다. 설치본에는 개발 시험 폴더를 제외해 경로 길이를 줄이고 공개 고지를 함께 싣습니다.

설치된 진입점은 네이티브 `hmjec.exe`이며 PowerShell이 네이티브 컴파일 단계를 조정합니다. 한글 오류는 콘솔에서는 유니코드로, IDE 파이프에서는 UTF-8로 출력합니다. 실행기와 `hmjec.ps1`, `hmje-prereq.ps1`은 같은 설치본을 사용해야 합니다.

사용자 설치 위치는 `%LOCALAPPDATA%\hmje\toolchains\<revision>`이며 활성 실행기는 `%LOCALAPPDATA%\hmje\bin\hmjec.exe`입니다. 인접 `hmjec.ini`가 활성 버전의 스크립트를 가리킵니다. `HMJE_INSTALL_WARM=0`으로 캐시 예열을 생략할 수 있습니다.

## 검증 범위와 알려진 문제

Windows 11 ARM64 가상 머신에서 확인했으며 x64는 그 위 에뮬레이션입니다. 실제 x64 하드웨어와 125%/150% 운영체제 배율, 탐색기 끌어다 놓기, 알림 토스트와 오디오 입력의 실제 수집은 확인하지 못했습니다. 디버거는 ARM64에서 실제 IDE로 확인했고 x64는 어댑터까지만 확인했습니다. Python 없는 깨끗한 환경의 디버거 확인도 남아 있습니다.

전체 알려진 문제는 [Beta 3 릴리스 노트](../RELEASE_NOTES-1.0.0-beta.3.md#8-알려진-문제와-아직-지원하지-않는-것)를 따릅니다.
