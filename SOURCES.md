# 소스 출처

구성요소별 원본 소스 버전은 다음과 같습니다. 소스는 각 커밋의 Git archive를 기준으로 하며, 원본 저장소의 Git 이력은 포함하지 않습니다.

| 구성 | 원본 프로젝트 | 정확한 커밋 |
| --- | --- | --- |
| compiler / library / platforms | hmje-toolchain | `05111dfd596cd24d9663b996a739e5b317fc6062` |
| libraries/hmje-llm | hmje-llm | `7dcdf68fd198dbc07951cbe03f7fba9ab049bdc3` |
| libraries/hmje-sem | hmje-sem | `177b02364863084685fa89c1cc54ef4e414accbe` |
| libraries/hmje-realtime | hmje-realtime | `26186e12f1e692cc207f2baef183f5892e69806e` |
| libraries/hmje-network | hmje-network | `8df7c69be62b9ba11ac740f1b68b818e1f850173` |
| libraries/hmje-ui | hmje-ui | `297d4f51f5bbc45e9394aa0cb6c16cd605f6295f` |
| libraries/hmje-crypto | hmje-crypto | `27d1a65b6ca30510c2b5135c4b57986c3db84129` |
| libraries/hmje-vault | hmje-vault | `75f33b36d79de129345ab3d3de4c0715e6a2c686` |
| libraries/hmje-jindo | hmje-jindo | `339c7a15e4f1962ee080d02b6b59596c27ebc59e` |
| libraries/hmje-host | semtle-ide/libs/hmje-host | `c5dd6844e2537998adb1488d0fc1910e11f22543` |
| libraries/hmje-syntax | semtle-ide/libs/hmje-syntax | `c5dd6844e2537998adb1488d0fc1910e11f22543` |

## 배포 소스 구성

이 저장소에는 컴파일러·런타임·플랫폼 연결과 공개 라이브러리 10개를 포함합니다. IDE 본체, 비공개 구성요소, 이전 빌드 도구와 실험 자료는 포함하지 않습니다. 의존성 경로와 문서 링크는 이 저장소의 디렉터리 구성을 사용하며, 컴파일러의 안내 진단은 공개 라이브러리 범위를 기준으로 합니다.

Beta 3 빌드 `2026112903`의 툴체인 출처는 `05111dfd596cd24d9663b996a739e5b317fc6062`입니다. 공개 디렉터리 배치·공개 진단·설치와 고지는 이 저장소에 맞춥니다. `compiler/global-state-registry.txt`는 컴파일러가 실행 중 읽는 등록부라 같은 커밋에서 함께 싣습니다.

패키지 IDE 버전은 `6c59200`, HmjeUI는 위 고정 커밋입니다. IDE 본체 소스는 포함하지 않습니다.

## 문서 및 검증

라이브러리의 모듈·플랫폼 지원과 API는 [라이브러리 안내](libraries/README.md), 소스 빌드의 입력과 결과는 [검증 결과](docs/publication-status.md)에서 확인할 수 있습니다. Swift에서 시작하는 컴파일러 구축 및 재현 검증은 [hmje-swift-seed](https://github.com/Semtle-Inc/hmje-swift-seed)에서 제공합니다. 두 저장소를 사용하는 절차는 [부트스트랩 안내](docs/bootstrap.md)에 있습니다.
