# Toolchain compatibility contracts

HMJE toolchain은 `compiler/`, `library/`, `platforms/`를 한 버전으로 릴리스하므로 세 구성 요소 사이의 내부 ABI는 별도 버전 협상을 하지 않습니다. 이 문서는 별도 저장소인 hmje-ui 및 semtleOS와 맞물리는 명시적 계약만 기록합니다.

## Compiler ↔ HmjeUI DSL

UI 색상 이름은 hmje-ui `Sources/HmjeGraphics/graphics/color_table.hmje`의 다음 선언이 기준입니다(`tools/generate_color_table.py`가 생성).

```text
자연수 시스템색상종류의 공개 종류는
    이름 = 숫자이다.
```

파일이 없거나, UTF-8로 읽을 수 없거나, 선언 블록 또는 숫자 enum case가 없으면 컴파일을 즉시 실패시킵니다. 알 수 없는 UI 버전을 빈 색상 집합으로 취급해 일반 변수처럼 조용히 해석하지 않습니다.

화면 진입 코드는 다음 HmjeUI 공개 심볼을 사용합니다.

- `앱루프훅`: 루트 생성, 클릭 전이, 호버 전이 함수값을 담는 구조체
- `앱루프실행(훅)`: 입력, rebuild, layout, damage/present와 frame pacing을 소유하는 실행 함수
- `UI상태세대시작`, `UI상태세대완료`: 루트 생성 훅의 상태 세대 bracket

훅은 앱 시작 시 한 번 생성하며 frame마다 closure 환경을 다시 할당하지 않습니다. hmje-ui에서 이 심볼이나 색상 enum 형식을 바꿀 때는 toolchain과 hmje-ui 통합 검사를 함께 갱신해야 합니다.

## Library ↔ semtleOS

`library/Sources/표준/시스템/커널ABI.hmje`(표준 내부)와 `library/Sources/운영체제/계약.hmje`(공개 계약 상수)가 syscall 번호와 공개 구조체 값의 기준입니다. semtleOS의 dispatcher와 드라이버는 이 ABI를 구현하고, 앱 쪽 wrapper는 표준의 시스템 호출 계층(`프로젝트 내부`)과 `운영체제` 모듈의 공개 API입니다. 자유 실행 커널 대상은 컴파일러가 두 파일을 직접 싣습니다. 어느 한쪽만 변경한 상태로 릴리스하지 않습니다.

2026-09-25부터 `library/kernel/api`와 `library/runtime/user`의 사용자 API는 상대 import namespace가 아닙니다. 예전 경로를 가져오면 컴파일러가 새 모듈을 알려 주는 오류를 냅니다([라이브러리 안내](../library/README.md)).

## 데스크톱 창 닫기 이유 (계약 2)

`SYS_UI_WINDOW`의 기존 연산 번호와 닫기 사건/종료 플래그는 유지한다. `QUERY`의
CLOSE_REASON 기능 비트와 `CONTRACT_VERSION`(22)을 둘 다 확인하고 `CLOSE_REASON`(23)을
닫기 훅에서 조회한다. 이유 미지원/UNKNOWN을 KEY로 처리하지 않는다. 새 이유 비트가
필요한 입력 소비자는 QUERY bit1로 opt-in한다. 옛 HmjeUI와 앱에는 기존 사건 값이 전달되고,
새 HmjeUI 없이도 조회를 이용할 수 있다. 상세 수명·값은 `library/Sources/운영체제/계약.hmje`의
데스크톱 창 절을 따른다. macOS의 ⌘W 메뉴는 문서 닫기, ⌘⇧W 메뉴와 빨간 버튼은 창 닫기다.
Windows Ctrl+W/Ctrl+Shift+W·WM_CLOSE, X11 Ctrl+W/Ctrl+Shift+W·WM_DELETE_WINDOW도 같은 값이다.

이 계약은 AppKit action과 입력 큐·다중 창 격리, 옛 앱 사건 값, 새 앱 이유 payload와 종료 취소에 적용합니다.

## 분수 장치 배율 (framebuffer v4)

`FRAMEBUFFER_INFO_SIZE_V4=96`을 요청하면 데스크톱 호스트는 기존 0..10번
워드 뒤의 `FRAMEBUFFER_INFO_SCALE_FIXED_OFFSET=88`에 픽셀/논리점의 16.16
배율을 쓴다. 1·1.25·1.5·1.75·2는 65536·81920·98304·114688·131072다.
48/56/88바이트 소비자는 기존 ABI를 유지한다. word 6과 resize 사건의 정수
배율은 호환용이며, 새 소비자는 resize 사건 뒤 framebuffer 정보를 다시 읽는다.
DPI만 변하고 픽셀 크기가 같아도 resize 사건을 전달한다. 미지원 호스트가
48/56/88을 반환하면 소비자는 기존 정수 배율(없으면 1)을 사용한다.

Windows는 PMv2 및 창별 DPI, macOS는 창의 backingScaleFactor, X11은
Xft.dpi/96을 사용한다. 창·프레임버퍼·입력 사건은 장치 픽셀이고 논리 좌표
반올림, 글리프 래스터와 스크롤 위상 정책은 HmjeUI가 소유한다.
