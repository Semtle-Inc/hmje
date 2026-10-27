# 문장·선언 문법과 파서 우선순위

이 문서는 `프론트엔드/문장파서.hmje`의 `파싱한문장본문`과
`문장갈래_선언.hmje`, `문장갈래_제어.hmje`, `문장갈래_동작.hmje`에서
추출한 현재 파서의 문장·선언 계약이다. 문법 추가 제안이 아니다.
타입과 표면 DSL(UI·DB·라우트·채널 문장)의 내부 문법은 해당 파서에 위임하고,
표현식과 조건은 아래 「표현식과 조건」 절이 정의한다.

이 문서의 예제는 문법 형태를 설명하며 타입 검사 가능한 독립 프로그램일 필요는 없습니다. 실행 가능한 예제는 `examples/`를 참고하십시오.

## 들여쓰기

블록은 공백 또는 탭 들여쓰기로 표현합니다. 탭 하나는 네 칸입니다. 한 파일 안에서 두 스타일을 섞는 것은 오류이며 같은 줄의 탭·공백 혼용도 포함합니다. 빈 줄·주석·여러 줄 문자열의 내용은 스타일 판정에서 제외합니다. 진단에는 파일:줄과 탭·공백을 처음 사용한 줄이 포함됩니다.

## 표기와 파싱 계약

`=`는 정의, `,`는 이어쓰기, `|`는 대안, `[]`는 선택, `{}`는 반복,
`()`는 묶음, 따옴표는 터미널, `? … ?`는 다른 파서 또는 의미 술어입니다.
문자열 안의 공백은 낱말 경계를 표시합니다. 조사 터미널은 붙은 토큰과 별도
토큰을 기존 토큰화·범위 복사 규칙대로 읽습니다. `stop`은 줄 끝의 구두 토큰
자리이며, 각 함수의 정확한 토큰 개수 검사도 함께 적용합니다.

EBNF의 대안은 **아래 표의 순서대로 시도하는 대안**입니다. EBNF만으로
오류 선점이나 환경 의존 확장을 표현할 수 없으므로 다음 절차도 문법의 일부입니다.

1. `파싱줄끝`이 괄호 깊이를 세며 논리 줄 범위를 정합니다.
2. 각 갈래는 미인식이면 다음 갈래로 넘깁니다. 머리말 검사만 통과했다고
   인식한 것은 아닙니다. 내부 검사 뒤에 미인식으로 끝나는 갈래도 있습니다.
3. 인식한 성공 **또는 실패**는 즉시 확정합니다. 오류를 다음 갈래로 넘기지 않습니다.
4. `파싱한문장`이 기존 마침표·출력 조사 경고를 첫 AST 노드에 덧붙입니다.
5. `파싱블록`과 `소스문장파싱줄부터환경`이 기존 오류 동기화 규칙으로
   다음 문장까지 진행하며 최대 20개 진단을 모읍니다. 닫히지 않은 그룹은
   기존 복구 토큰화 경로를 사용합니다.

`name`, `phrase`, `type`은 별도 언어를 새로 정의하지 않는다. 실제 파서의 토큰 종류,
조사 제거, 범위 소비 검사를 뜻하는 외부 생산 규칙이다. `expression`과 `condition`은
「표현식과 조건」 절에서 정의한다. 타입 적합성·이름 해소·코드 생성 검사는 이 문서의 범위 밖이다.

## 디스패처

같은 동사를 공유하는 문장도 앞선 갈래가 선점할 수 있습니다. 예를 들어 객체 정의는
일반 정의보다 앞서고, 메서드·모듈 실행은 대입과 일반 실행보다 앞섭니다.
기다림의 잘못된 조사는 괄호 표현식 폴백보다 먼저 진단합니다.

| 순서 | 파서 | 생산 규칙 |
| --- | --- | --- |
| 1 | `파싱문장기다림조사오류` | `wait-particle-error` |
| 2 | `파싱문장현재창닫기` | `close-window` |
| 3 | `파싱문장현재창앞으로` | `front-window` |
| 4 | `파싱문장새창열기` | `open-window` |
| 5 | `파싱문장앱사건위치오류` | `app-event-error` |
| 6 | `파싱문장열린주소오류` | `open-address-error` |
| 7 | `UI표면문장파싱` | `ui-statement` |
| 8 | `DB표면문장파싱` | `db-statement` |
| 9 | `라우트표면문장파싱` | `route-statement` |
| 10 | `채널표면문장파싱` | `channel-statement` |
| 11 | `배열파이프라인표면문장파싱` | `pipeline-statement` |
| 12 | `파싱문장클래스` | `class-declaration` |
| 13 | `파싱문장확장` | `extension-declaration` |
| 14 | `파싱문장타입필드수식어` | `type-field-modifier` |
| 15 | `파싱문장옛수식어오류` | `old-modifier-error` |
| 16 | `파싱문장제네릭` | `generic-declaration` |
| 17 | `파싱문장반복계속` | `continue-statement` |
| 18 | `파싱문장다음반복` | `next-statement` |
| 19 | `파싱문장반복종료` | `break-statement` |
| 20 | `파싱문장빈반환` | `empty-return` |
| 21 | `파싱문장블록수식어` | `block-modifier` |
| 22 | `파싱문장함수수식어` | `function-modifier` |
| 23 | `파싱문장저장수식어` | `storage-modifier` |
| 24 | `파싱문장반복수식어` | `iteration-modifier` |
| 25 | `파싱문장파일가져오기` | `file-import` |
| 26 | `파싱문장모듈가져오기` | `module-import` |
| 27 | `파싱문장모듈전체내보내기` | `module-export` |
| 28 | `파싱문장모듈선택내보내기` | `selective-export` |
| 29 | `파싱문장접근상수` | `visible-constant` |
| 30 | `파싱문장외부전역` | `external-global` |
| 31 | `파싱문장전역정의` | `global-definition` |
| 32 | `파싱문장위험블록` | `unsafe-block` |
| 33 | `파싱문장선점금지블록` | `preempt-block` |
| 34 | `파싱문장동시블록` | `concurrent-block` |
| 35 | `파싱문장비동기블록` | `async-block` |
| 36 | `파싱문장제한시간블록` | `deadline-block` |
| 37 | `파싱문장시도블록` | `try-block` |
| 38 | `파싱문장특성` | `trait-declaration` |
| 39 | `파싱문장열거` | `enum-declaration` |
| 40 | `파싱문장실패` | `throw-statement` |
| 41 | `파싱문장외부함수` | `external-function` |
| 42 | `파싱문장함수` | `function-declaration` |
| 43 | `파싱문장구조체` | `struct-declaration` |
| 44 | `파싱문장각반복` | `each-statement` |
| 45 | `파싱문장함수값` | `function-value` |
| 46 | `파싱문장조건` | `if-statement` |
| 47 | `파싱문장경우` | `case-statement` |
| 48 | `파싱문장동안` | `while-statement` |
| 49 | `파싱문장반환` | `return-statement` |
| 50 | `파싱문장한항목빌림` | `simple-borrow` |
| 51 | `파싱문장범위빌림` | `expression-borrow` |
| 52 | `파싱문장참조` | `reference-definition` |
| 53 | `파싱문장정의옮김` | `move-definition` |
| 54 | `파싱문장대상옮김` | `move-target` |
| 55 | `파싱문장주소고정` | `pin-address` |
| 56 | `파싱문장해제` | `release-statement` |
| 57 | `파싱문장메모리해제` | `free-memory` |
| 58 | `파싱문장메모리복사` | `copy-memory` |
| 59 | `파싱문장잊기` | `forget-statement` |
| 60 | `파싱문장입력` | `input-statement` |
| 61 | `파싱문장메모리할당` | `allocate-memory` |
| 62 | `파싱문장객체정의` | `object-definition` |
| 63 | `파싱문장객체사용종료` | `finish-object` |
| 64 | `파싱문장객체쓰기` | `write-object` |
| 65 | `파싱문장객체연결` | `link-object` |
| 66 | `파싱문장객체짝연결` | `link-pair` |
| 67 | `파싱문장객체임시해제` | `release-temporary` |
| 68 | `파싱문장객체저장` | `save-object` |
| 69 | `파싱문장소유권넘김` | `transfer-ownership` |
| 70 | `파싱문장정의` | `local-definition` |
| 71 | `파싱문장문자열붙이기` | `append-string` |
| 72 | `파싱문장모음추가` | `append-collection` |
| 73 | `파싱문장번째제거` | `remove-ordinal` |
| 74 | `파싱문장색인제거` | `remove-index` |
| 75 | `파싱문장번째삽입` | `insert-ordinal` |
| 76 | `파싱문장색인삽입` | `insert-index` |
| 77 | `파싱문장모음확보` | `reserve-collection` |
| 78 | `파싱문장모음비우기` | `clear-collection` |
| 79 | `파싱문장사전대입` | `dictionary-assignment` |
| 80 | `파싱문장사전지우기` | `delete-dictionary` |
| 81 | `파싱문장관계등록` | `register-relation` |
| 82 | `파싱문장빈실행` | `empty-execute` |
| 83 | `파싱문장점실행` | `dot-execute` |
| 84 | `파싱문장모듈실행` | `module-execute` |
| 85 | `파싱문장메서드실행` | `method-execute` |
| 86 | `파싱문장대입` | `assignment` |
| 87 | `파싱문장기다림` | `wait-statement` |
| 88 | `파싱문장코드종료` | `exit-statement` |
| 89 | `파싱문장인자실행` | `argument-execute` |
| 90 | `파싱문장출력` | `print-statement` |
| 91 | `파싱문장표현식` | `expression-statement` |

## EBNF

블록 머리에는 마침표를 덧붙이지 않습니다. `newline`, `indent`, `dedent`는
토큰화기가 만든 줄바꿈·들여쓰기·내어쓰기 토큰입니다. 빈 줄은 블록과 파일 루프가 건너뜁니다.

```ebnf
source = { newline | statement } ;
statement = declaration | control | operation | surface-statement | expression-statement ;
declaration = class-declaration | extension-declaration | type-field-modifier
            | generic-declaration | block-modifier | function-modifier | storage-modifier
            | iteration-modifier | file-import | module-import | module-export
            | selective-export | visible-constant | external-global | global-definition
            | trait-declaration | enum-declaration | external-function | function-declaration
            | struct-declaration | function-value | local-definition ;
control = continue-statement | next-statement | break-statement | empty-return
        | unsafe-block | preempt-block | concurrent-block | async-block | deadline-block
        | try-block | each-statement | if-statement | case-statement | while-statement
        | return-statement | throw-statement ;
operation = close-window | front-window | open-window | simple-borrow | expression-borrow
          | reference-definition | move-definition | move-target | pin-address
          | release-statement | free-memory | copy-memory | forget-statement | input-statement
          | allocate-memory | object-definition | finish-object | write-object | link-object
          | link-pair | release-temporary | save-object | transfer-ownership | append-string
          | append-collection | remove-ordinal | remove-index | insert-ordinal | insert-index
          | reserve-collection | clear-collection | dictionary-assignment | delete-dictionary
          | register-relation | empty-execute | dot-execute | module-execute | method-execute
          | assignment | wait-statement | exit-statement | argument-execute | print-statement ;
surface-statement = ui-statement | db-statement | route-statement | channel-statement | pipeline-statement ;
block = newline, indent, { newline | statement }, dedent ;
stop = punctuation, newline ;
punctuation = "." | "," ;
newline = ? 줄바꿈 토큰 또는 소스 끝 ? ;
indent = ? 들여쓰기 토큰 ? ;
dedent = ? 내어쓰기 토큰 ? ;
name = ? 이름 토큰; 각 선언의 조사 제거 규칙 적용 ? ;
phrase = ? 파싱토큰범위본문으로 합치는 하나 이상의 토큰 ? ;
string = ? 문자열 토큰 ? ;
integer = ? 정수 토큰 ? ;
conjugation = ? 활용 낱말(`되다이다`처럼 용언 기본형 뒤 `이다`): 꾸밈꼴(`-는`)과 이음꼴(`-고`)을 만드는 어간 ? ;
type = ? 기존 타입 표기; 파싱AST노드의 숫자 타입 정규화 적용 ? | generic-type | function-value-type ;
function-value-type = function-type-input, [ function-type-error, "실패할 수 있고 " ], type, object-particle, "반환하는 함수"
                    | function-type-input, function-type-error, "실패할 수 있는 함수" ;
function-type-input = type, object-particle, " 받아 " | "아무것도 받지 않고 " ;
function-type-error = [ type, ("로 " | "으로 ") ] ;
generic-type = type-argument-list, "의", name ;
type-argument-list = type, { ("와" | "과"), type } ;
pattern = ? 기존 값 패턴; payload 패턴은 타입 검사에서 검증 ? ;
assignment-target = ? 파싱대상변환; 이름·필드·색인·오프셋 메모리 대상 ? ;
subject-particle = "이" | "가" ;
object-particle = "을" | "를" ;
topic-particle = "은" | "는" ;
visibility = "공개" | ("프로젝트" | "모듈" | "파일"), "내부" ;
access-word = "공개" | "프로젝트" | "모듈" | "파일" | "내부" ;
visibility-prefix = access-word, { access-word } ;
mutability = "변수" | "상수" ;
function-value-return = "반환하지 않음" | "비동기로 반환하지 않음"
                      | type, object-particle, [ "비동기로" ], "반환"
                      | ? 반환으로 끝나지 않는 기존 타입 표기 ? ;
function-modifier-word = ? 파싱함수수식자인가 및 일반 함수 머리 검사 ? ;
class-modifiers = ? 파싱클래스머리점 앞의 기존 클래스 수식어 ? ;
return-prefix = type, object-particle, "반환하는" ;
error-prefix = type, "로 실패할 수 있는" | type, "로 실패할 수 있고" ;
parameters = "(", [ parameter, { ",", parameter } ], ")" ;
parameter = name, ":", type, [ "=", expression ] ;
arguments = "(", (named-arguments | positional-arguments | mixed-arguments), ")" ;
named-arguments = name, ":", expression, { ",", name, ":", expression } ;
positional-arguments = expression, { ",", expression } ;
mixed-arguments = expression, { ",", expression }, ",", named-arguments ;
execute-verb = "실행한다" | "시도한다" ;
quantity = integer | "(", expression, ")" ;
unit = "밀리초" | "초" | "분" | "시간" ;
definition-tail = (expression, "이고", ",", type, "이다" | type, "이다" | expression), stop ;
section = "섹션", string, "에" ;
alignment = integer, "로 정렬한" ;
export-name = name, [ "와" | "과" ] ;
class-body = ? 파싱클래스선언의 필드·초기화·함수 블록 ? ;
modifier-properties = ? 파싱수식어선언의 속성 블록 ? ;
modifier-hooks = ? 파싱함수수식어선언의 기존 훅 블록 ? ;
storage-hooks = ? 파싱저장수식어선언의 시작·읽기·쓰기·끝 훅 블록 ? ;
iteration-hooks = newline, indent, [ "시작할 때", block ], [ "매 반복에", block ], [ "끝날 때", block ], dedent ;
trait-body = newline, indent, trait-item, { newline | trait-item }, dedent ;
trait-item = phrase, "만족해야 하고", [ punctuation ], newline
           | [ phrase, object-particle, "만족하는" ], "임의의 타입", name, [ punctuation ], newline
           | parameters, object-particle, "받아", type, object-particle, "반환하는 함수", name, [ "이다" ], stop ;
struct-body = newline, indent, { struct-field-line }, { initializer }, { function-declaration }, dedent ;
struct-field-line = struct-field, { ",", struct-field }, punctuation, newline ;
struct-field = [ field-visibility ], [ phrase ], [ mutability ], name, topic-particle, type, ("이고" | "이다") ;
field-visibility = visibility | "타입 내부" ;
initializer = ? 기존 파싱초기화선언의 초기화 머리와 본문; 초기화파서.hmje ? ;
each-tail = ? 파싱각반복머리종류; 마다·에 대해·수식어 반복, 둘째 이름(`항목과 둘째에 대해`), 환경 의존 전개 ? ;
enum-body = newline, indent, (sentence-cases | legacy-cases), dedent ;
sentence-cases = enum-case, { ("와" | "과"), ",", newline, enum-case }, "이다", ".", newline ;
legacy-cases = enum-case, newline, { enum-case, newline } ;
enum-case = phrase, [ "=", expression ] | name, parameters ;
```

문장형 열거는 중간 항목을 `와/과,`, 마지막을 `이다.`로 닫습니다. 블록형 열거와
섞지 않습니다. payload 항목은 원시값을 갖지 않습니다. 이 검사는 `파싱문장열거`에 있습니다.
경우·함수 표기는 Beta 1 파서의 인식 규칙을 따릅니다.

### 1. `wait-particle-error`

```ebnf
wait-particle-error = quantity, unit, object-particle, "기다린다", stop ;
```

이 생산 규칙은 성공 문법이 아닌 기존 선행 오류 검사입니다.

```hmje
3초를 기다린다.
```

### 2. `close-window`

```ebnf
close-window = "이 창을 닫는다", stop ;
```

```hmje
이 창을 닫는다.
```

### 3. `front-window`

```ebnf
front-window = "이 창을 앞으로 가져온다", stop ;
```

```hmje
이 창을 앞으로 가져온다.
```

### 4. `open-window`

```ebnf
open-window = expression, object-particle, "새 창으로 연다", stop ;
```

```hmje
화면값을 새 창으로 연다.
```

### 5. `app-event-error`

```ebnf
app-event-error = ("URL이 열리면" | "앱이 시작되면" | "앱이 다시 열리면" | "마지막 창이 닫히면"), block ;
```

이 생산 규칙은 성공 문법이 아닌 기존 선행 오류 검사입니다.

```hmje
URL이 열리면
    반환한다.
```

### 6. `open-address-error`

```ebnf
open-address-error = ? 파싱열린주소점: 열린 주소 뒤의 폐기 구문 ? ;
```

이 생산 규칙은 성공 문법이 아닌 기존 선행 오류 검사입니다.

```hmje
주소를 열린 주소로 변환한다.
```

### 7. `ui-statement`

```ebnf
ui-statement = ? UI표면문장파싱; docs/language.md ? ;
```

```hmje
화면 예시화면의
    추적 대상 숫자는 0이고, 자연수이다.
    그리는 내용은
        수직배치의
            간격은 8이고,
            내용은
                텍스트의
                    내용은 "안녕"이다.
```

### 8. `db-statement`

```ebnf
db-statement = ? DB표면문장파싱; docs/language.md ? ;
```

```hmje
SQLiteAsync를 가져온다.
저장되는 클래스 사용자의
    저장 이름은 "users"이다.

    상수 필드 식별자의
        타입은 자연수이고,
        저장 이름은 "id"이고,
        기본키이다.
    변수 필드 이름의
        타입은 문자열이고,
        저장 이름은 "name"이다.

직접 질의 사용자찾기의
    사용자에서 사용자를 선택한다.
    사용자.식별자 == 식별자를 걸러낸다.

비동기인 함수 앱시작은
    상수 열기는 SQLite비동기열기(":memory:")을 기다린 결과이고, SQLite비동기열기결과이다.
    상수 데이터베이스는 열기.연결이고, SQLite비동기연결이다.
    상수 생성은 SQLite비동기실행(데이터베이스, "CREATE TABLE users (id INTEGER PRIMARY KEY, name TEXT NOT NULL)")을 기다린 결과이고, 정수32이다.
    사용자들에 추가할 행의
        식별자는 자연수(3)이고,
        이름은 "홍길동"이다.
    상수 사람들은 사용자찾기(식별자: 3)을 기다린 결과이다.
    만약 사람들이 없으면
        출력을 (문구: "질의 실패")로 실행한다.
        반환한다.
    출력을 (값: 사람들!.길이)로 실행한다.
    출력을 (문구: 사람들![0].이름)로 실행한다.
    상수 닫기는 SQLite비동기닫기(데이터베이스)을 기다린 결과이고, 정수32이다.
```

### 9. `route-statement`

```ebnf
route-statement = ? 라우트표면문장파싱; docs/language.md ? ;
```

```hmje
라우트 묶음 API는
    GET 요청 "/사용자/{식별자}"는 (식별자: 자연수)를 받아
        식별자를 자연수로 반환한다.

서버의 라우트들은
    GET 요청 "/상태"는
        200을 자연수로 반환한다.
```

### 10. `channel-statement`

```ebnf
channel-statement = ? 채널표면문장파싱; docs/language.md ? ;
```

```hmje
1을 통로로 보낸다.
```

### 11. `pipeline-statement`

```ebnf
pipeline-statement = pipeline-definition ;
```

```hmje
상수 결과는 목록들의 각 값을 값 + 1로 바꾼 것이다.
```

### 12. `class-declaration`

```ebnf
class-declaration = class-modifiers, "클래스", name, "의", class-body ;
```

```hmje
클래스 예시의
    값은 자연수이다.
```

### 13. `extension-declaration`

```ebnf
extension-declaration = "확장된", name, "의", newline, indent, function-declaration, { function-declaration }, dedent ;
```

```hmje
확장된 예시의
    함수 동작은
        반환한다.
```

### 14. `type-field-modifier`

```ebnf
type-field-modifier = [ "공개" ], ("타입" | "필드"), "수식어", phrase, "의", modifier-properties ;
function-noun-modifier = [ "공개" ], "함수", "수식어", phrase, "의", function-modifier-properties ;
function-modifier-properties = "활용은", conjugation, stop, { function-modifier-hook } ;
function-modifier-hook = ("시작할" | "끝날" | "실패할"), "때", block ;
```

오류 타입이 없는 동기 실패 가능 함수도 `끝날 때`·`실패할 때` 훅을 쓴다. 정수 코드 시도와 중첩 호출의 실패를 보호 영역으로 전파한다. 함수값 타입에는 실패 가능성을 적어야 하며, 함수값·주소는 직접 호출과 같은 실패 슬롯 ABI를 쓴다.
실패 경로에서 훅을 생략한 프로그램으로 낮추지 않는다. 표기와 모든 나가는 길이라는 계약은 그대로다.

<!-- grammar-example: {"priority": 14, "production": "type-field-modifier", "success": true, "kinds": ["ModifierDef"]} -->
```hmje
타입 수식어 예시의
    활용은 하다이고,
    붙는 곳은 화면이다.
```

<!-- grammar-example: {"production": "function-noun-modifier", "success": true, "kinds": ["FunctionModifierDef"]} -->
```hmje
함수 수식어 측정의
    활용은 되다이다.
    시작할 때
        반환한다.
    끝날 때
        반환한다.
```

### 15. `old-modifier-error`

```ebnf
old-modifier-error = [ "공개" ], ("타입" | "필드"), "수식어", phrase, topic-particle, block ;
```

이 생산 규칙은 성공 문법이 아닌 기존 선행 오류 검사입니다.

```hmje
타입 수식어 예시는
    반환한다.
```

### 16. `generic-declaration`

```ebnf
generic-declaration = [ phrase, object-particle, "만족하는" ], "임의의 타입", name, "에 대해", [ "," ], newline, declaration ;
```

타입 인자는 `T의 X`, 둘 이상은 `A와 B의 X`로 적고 오른쪽부터 묶는다. 집합·사전·함수값 타입도 인자가 된다.
사전은 `K로 V를 찾는 사전` 표기를 유지하며, 함수 타입 안의 나열과 바깥 인자는 제네릭의 선언한 인자 개수에 맞추어 나눈다.
동명 구체 함수의 인자 타입에 정확히 맞는 호출은 구체 함수를 우선한다.

<!-- grammar-example: {"priority": 16, "production": "generic-declaration", "success": true, "kinds": ["FunctionDef"]} -->
```hmje
임의의 타입 T에 대해
함수 동작은
    반환한다.
```

### 17. `continue-statement`

```ebnf
continue-statement = "반복을 계속한다", stop ;
```

```hmje
반복을 계속한다.
```

### 18. `next-statement`

```ebnf
next-statement = "다음 반복으로 넘어간다", stop ;
```

```hmje
다음 반복으로 넘어간다.
```

### 19. `break-statement`

```ebnf
break-statement = "반복을 종료한다", stop ;
```

```hmje
반복을 종료한다.
```

### 20. `empty-return`

```ebnf
empty-return = "반환한다", stop ;
```

```hmje
반환한다.
```

### 21. `block-modifier`

```ebnf
block-modifier = "블록 수식어", phrase, topic-particle, [ block-parameters, object-particle, "받아" ], block ;
block-parameters = "(", [ block-parameter, { ",", block-parameter } ], ")" ;
block-parameter = [ renamed-prefix ], name, ":", type, [ "=", expression ] ;
renamed-prefix = [ version, "에" ], old-name, { ("와" | "과"), old-name }, "에서", "바뀐" ;
version = ? 점으로 이은 숫자 낱말, 예: 0.2.0 ? ;
old-name = ? 이전 속성 이름; 새 이름으로 읽고 경고한다 ? ;
```

```hmje
블록 수식어 예시는 (내용: 자연수의 배열)를 받아
    내용을 자연수의 배열로 반환한다.
```

<!-- grammar-example: {"production": "block-parameter", "success": true, "kinds": ["BlockModifierDef"]} -->
```hmje
블록 수식어 예시는 (내용: 자연수의 배열, 0.2.0에 옛내용과 이전내용에서 바뀐 새내용: 자연수 = 0)를 받아
    새내용을 자연수로 반환한다.
```

### 22. `function-modifier`

```ebnf
function-modifier = "함수 수식어", phrase, topic-particle, [ parameters, object-particle, "받아" ], modifier-hooks ;
```

타입 없는 동기 실패의 무반환 호출도 실패를 전파하며, 처리기가 없으면 실패 가능한 함수여야 한다. 끝 훅에서 처음 실패해도 실패 훅은 한 번 실행한다.

<!-- grammar-example: {"priority": 22, "production": "function-modifier", "success": true, "kinds": ["FunctionModifierDef"]} -->
```hmje
함수 수식어 예시는
    시작할 때
        반환한다.
```

### 23. `storage-modifier`

```ebnf
storage-modifier = "저장 수식어", phrase, topic-particle, [ parameters, object-particle, "받아" ], storage-hooks ;
```

구조체·클래스 필드에는 저장소를 만드는 저장 수식어와 `상수`·`변수` 표지를 함께 쓴다.
약한 참조 역할의 필드에는 저장 수식어를 붙일 수 없으며, 수식어 역할 해석 뒤 필드 위치에서 진단한다.
`변수` 필드의 저장 수식어에는 `쓸 때`가 있어야 한다.
저장 수식어 구절은 사용 모듈과 가져오기 목록에서 결속한다. 서로 다른 모듈의 동명 선언은 구별하며, 같은 수준에서 둘이 보이면 모호하다는 오류다.

<!-- grammar-example: {"priority": 23, "production": "storage-modifier", "success": true, "kinds": ["StorageModifierDef"]} -->
```hmje
저장 수식어 예시는 (값: 자연수)를 받아
    읽을 때
        값을 자연수로 반환한다.
```

### 24. `iteration-modifier`

```ebnf
iteration-modifier = "반복 수식어", phrase, topic-particle, [ parameters, object-particle, "받아" ], iteration-hooks ;
```

```hmje
반복 수식어 예시는
    시작할 때
        반환한다.
```

### 25. `file-import`

```ebnf
file-import = string, object-particle, "가져온다", stop ;
```

```hmje
"동작.hmje"를 가져온다.
```

### 26. `module-import`

```ebnf
module-import = phrase, object-particle, "가져온다", stop ;
```

```hmje
기반을 가져온다.
```

### 27. `module-export`

```ebnf
module-export = phrase, object-particle, "가져와 내보낸다", stop ;
```

```hmje
기반을 가져와 내보낸다.
```

### 28. `selective-export`

```ebnf
selective-export = name, "의", export-name, { ",", export-name }, object-particle, "내보낸다", stop ;
```

```hmje
기반의 하나와, 둘을 내보낸다.
```

### 29. `visible-constant`

```ebnf
visible-constant = visibility-prefix, "상수", name, topic-particle, definition-tail ;
```

```hmje
공개 상수 값은 1이고, 자연수이다.
```

### 30. `external-global`

```ebnf
external-global = "외부 전역 심볼", name, topic-particle, type, "이다", stop ;
```

```hmje
외부 전역 심볼 값은 자연수이다.
```

### 31. `global-definition`

```ebnf
global-definition = { access-word }, "전역", mutability, name, topic-particle, [ section ], [ alignment ], definition-tail ;
```

```hmje
공개 전역 변수 값은 1이고, 자연수이다.
```

### 32. `unsafe-block`

```ebnf
unsafe-block = "위험 작업은", block ;
```

```hmje
위험 작업은
    반환한다.
```

### 33. `preempt-block`

```ebnf
preempt-block = "선점금지 작업은", block ;
```

```hmje
선점금지 작업은
    반환한다.
```

### 34. `concurrent-block`

```ebnf
concurrent-block = "동시 작업은", block ;
```

```hmje
동시 작업은
    반환한다.
```

### 35. `async-block`

```ebnf
async-block = "비동기 작업은", block ;
```

```hmje
비동기 작업은
    반환한다.
```

### 36. `deadline-block`

```ebnf
deadline-block = "제한 시간이", expression, "밀리초인 작업은", block ;
```

```hmje
제한 시간이 3밀리초인 작업은
    반환한다.
```

### 37. `try-block`

```ebnf
try-block = "시도할 작업은", block, { typed-failure }, [ "실패하면", block ], [ "끝으로", block ] ;
typed-failure = name, ("로" | "으로"), "실패하면", block ;
```

`typed-failure`는 오류 타입별 처리(`파일오류로 실패하면`)다. 순서는 타입별 처리들, 맨 `실패하면`, `끝으로`이고
같은 타입을 두 번 쓰거나 순서를 어기면 오류다. 파서는 타입별 처리가 있으면 `failure_body`를 `__실패종류`
번호를 비교하는 분기(`If`) 하나로 묶고, 각 분기의 첫 문장을 그 처리의 `실패값` 선언(`Define`)으로 둔다.
맨 `실패하면`은 이 분기의 `else_body`다. 타입별 처리가 없는 시도 블록의 AST는 그대로다.

<!-- grammar-example: {"priority": 37, "production": "try-block", "success": true, "kinds": ["TryBlock"]} -->
```hmje
시도할 작업은
    반환한다.
실패하면
    반환한다.
끝으로
    반환한다.
```

<!-- grammar-example: {"production": "try-block", "success": true, "kinds": ["TryBlock", "If", "Define"]} -->
```hmje
시도할 작업은
    반환한다.
파일오류로 실패하면
    반환한다.
망오류로 실패하면
    반환한다.
실패하면
    반환한다.
끝으로
    반환한다.
```

### 38. `trait-declaration`

```ebnf
trait-declaration = { access-word }, "특성", phrase, object-particle, "만족하는", name, topic-particle, trait-body ;
```

```hmje
특성 예시를 만족하는 T는
    (값: 자연수)를 받아 자연수를 반환하는 함수 동작이다.
```

### 39. `enum-declaration`

```ebnf
enum-declaration = [ type ], name, "의", [ visibility ], "종류는", enum-body ;
```

```hmje
문자열 예시의 공개 종류는
    하나 = "one"와,
    둘 = "two"이다.
```

### 40. `throw-statement`

```ebnf
throw-statement = expression, ("로" | "으로"), "실패한다", stop ;
```

```hmje
오류값으로 실패한다.
```

### 41. `external-function`

```ebnf
external-function = { function-modifier-word | "외부" }, [ return-prefix ], "함수", name, topic-particle, [ parameters, object-particle, "받아" ], [ type, ("반환" | "반환하고" | "반환한다") ], "외부에서", [ string ], ? 나머지 구현 문구 ? , stop ;
```

```hmje
외부 함수 동작은 (값: 자연수)를 받아 자연수를 반환하고 외부에서 "action"으로 구현된다.
```

### 42. `function-declaration`

```ebnf
function-declaration = { library-function-modifier }, [ error-prefix ], { function-modifier-word }, [ exported-head ], [ return-prefix ], "함수", name, topic-particle, [ parameters, object-particle, "받아" ], block ;
library-function-modifier = ? 가져온 `함수 수식어 X의` 선언의 활용형: 앞 수식어는 이음꼴(-고), 바로 뒤가 함수·가시성이면 꾸밈꼴 ? ;
exported-head = ( "외부에서" | "UI", "스레드에서" ), string, ( "라는" | "이라는" ), "이름으로", ( "불리는" | "불리고" ) ;
```

`exported-head`는 C가 고정 이름으로 부르는 진입점이다(외부 진입점). `불리고`로 이으면 반환 타입
(`return-prefix`)이 뒤따른다. `UI 스레드에서`는 UI 스레드에서만 불린다는 약속이다.
두 진입점 모두 비동기 사용을 금지한다. 외부 진입점이 있는 프로그램은 시작 전에 메모리 관리자를
영구 멀티스레드 모드로 바꾼다. 초기화와 외부 진입은 원자적 1회 상태를 공유하며,
동기 진입은 스케줄러 TLS를 사용하지 않는다. UI 진입은 기록된 UI 스레드에서만 실행할 수 있다.
기본값은 초기화 스레드이며, iOS·Android는 OS 접착 코드가 실제 HMJE UI 루프의 시작 스레드를 기록한다.
다른 스레드에서 호출하면 진단 후 멈춘다. HMJE 직접 호출에도 같은 검사를 적용한다.
현재 구현 범위는 [언어 명세의 외부 진입점과 스레드](language.md#외부-진입점과-스레드)를 따른다.
함수 수식어를 함께 쓰더라도 외부 진입점의 할당기 준비는 모든 시작 훅보다 먼저 실행한다.

<!-- grammar-example: {"priority": 42, "production": "function-declaration", "success": true, "kinds": ["FunctionDef"]} -->
```hmje
예시오류로 실패할 수 있는 함수 동작은 (값: 자연수)를 받아
    값을 자연수로 반환한다.
```

<!-- grammar-example: {"production": "function-declaration", "success": true, "kinds": ["FunctionModifierDef", "FunctionDef"]} -->
```hmje
함수 수식어 측정의
    활용은 되다이다.
    시작할 때
        반환한다.

측정되는 함수 동작은 (값: 자연수)를 받아
    값을 자연수로 반환한다.
```

<!-- grammar-example: {"productions": ["function-declaration", "exported-head"], "success": true, "kinds": ["FunctionDef"]} -->
```hmje
외부에서 "hmje_wndproc"라는 이름으로 불리고 정수를 반환하는 함수 창처리는 (창: 주소, 가: 자연수)를 받아
    가를 정수로 반환한다.
```

<!-- grammar-example: {"productions": ["function-declaration", "exported-head"], "success": true, "kinds": ["FunctionDef"]} -->
```hmje
UI 스레드에서 "hmje_ui_tick"이라는 이름으로 불리는 함수 틱은 (시각: 자연수)를 받아
    시각을 출력한다.
```

### 43. `struct-declaration`

```ebnf
struct-declaration = { access-word }, [ "리틀엔디안" | "빅엔디안" ], [ "밀착된" ], { type-modifier-word }, "구조체", name, struct-particle, struct-body ;
type-modifier-word = ? 가져온 `타입 수식어 X의` 선언의 활용형(`C와 호환되는`): 앞 수식어는 이음꼴(-고), 구조체 바로 앞은 꾸밈꼴 ? ;
struct-particle = "의" | topic-particle | object-particle | "에서" | "에" | "로" | "으로" ;
```

```hmje
공개 구조체 예시의
    공개 값은 자연수이고,
    이름은 문자열이다.
```

<!-- grammar-example: {"production": "struct-declaration", "success": true, "kinds": ["ModifierDef", "StructDef"]} -->
```hmje
타입 수식어 C와 호환의
    활용은 되다이고,
    붙는 곳은 구조체이고,
    역할은 C 배치이다.

C와 호환되는 구조체 예시의
    값은 자연수이다.
```

### 44. `each-statement`

```ebnf
each-statement = expression, ("에서" | "의"), "각", name, each-tail, block ;
```

```hmje
목록에서 각 값마다
    값을 출력한다.
```

### 45. `function-value`

```ebnf
function-value = ("상수" | "변수"), name, topic-particle, parameters, object-particle, "받아", [ function-value-return ], block ;
```

```hmje
상수 동작은 (값: 자연수)를 받아 자연수를 반환
    값을 자연수로 반환한다.
```

### 46. `if-statement`

```ebnf
if-statement = "만약", condition, block, { "그렇지 않고", condition, block }, [ "아니면", block ] ;
```

```hmje
만약 값 == 1이면
    반환한다.
그렇지 않고 값 == 2이면
    반환한다.
아니면
    반환한다.
```

### 47. `case-statement`

```ebnf
case-statement = expression, subject-particle, pattern, "인 경우", block, { pattern, "인 경우", block }, [ "그 밖의 경우", block ] ;
```

```hmje
값이 하나인 경우
    반환한다.
둘인 경우
    반환한다.
그 밖의 경우
    반환한다.
```

### 48. `while-statement`

```ebnf
while-statement = loop-condition, "동안", block ;
```

```hmje
값 < 3일 동안
    반복을 종료한다.
```

### 49. `return-statement`

```ebnf
return-statement = return-value, [ return-type ], "반환한다", stop ;
return-value = expression, object-particle ;
return-type = type, ("로" | "으로") ;
```

```hmje
값을 자연수로 반환한다.
```

목적격 `을/를`은 필수다. 타입은 생략할 수 있으며, 적으면 `로/으로`로
닫는다. 조사와 앞 값은 붙이거나 토큰 경계에서 띄어 쓸 수 있다.
타입에는 배열·선택값·사전·집합처럼 여러 낱말로 된 표기도 쓴다.
사전 타입 안의 `을/를`은 값과 타입의 경계가 아니다.

<!-- grammar-example: {"productions": ["return-statement", "return-value"], "compile": true, "stdout": "6\n"} -->
```hmje
자연수를 반환하는 함수 두배는 (값: 자연수)를 받아
    값 * 2를 반환한다.
함수 앱시작은
    두배(3)을 출력한다.
```

<!-- grammar-example: {"productions": ["return-statement", "return-value", "return-type"], "compile": true, "stdout": "6\n"} -->
```hmje
함수 두배는 (값: 자연수)를 받아
    값 * 2를 자연수로 반환한다.
함수 앱시작은
    두배(3)을 출력한다.
```

<!-- grammar-example: {"productions": ["return-statement", "return-value", "return-type"], "compile": false, "kinds": ["Return"]} -->
```hmje
값 을 자연수 로 반환한다.
값을 자연수의 배열로 반환한다.
값을 자연수?로 반환한다.
값을 문자열로 자연수를 찾는 사전으로 반환한다.
값을 자연수의 집합으로 반환한다.
```

`값 * 2 자연수 반환한다.`는 두 조사를 모두 빠뜨린 문장이다.
기존 폴백의 무경고 수용은 명세의 반환문과 맞지 않아 제거했다.
목적격 또는 타입 조사가 없으면 구문 오류 `HMJE-E0001`을 낸다.
값이 없는 `반환한다.`는 별도 `empty-return` 문법이다.

### 50. `simple-borrow`

```ebnf
simple-borrow = "변수", name, topic-particle, name, ("에서" | object-particle), type, object-particle, ("빌려온다" | "가져온다"), stop ;
```

```hmje
변수 값은 주소에서 자연수를 빌려온다.
```

### 51. `expression-borrow`

```ebnf
expression-borrow = "변수", name, topic-particle, expression, ("에서" | object-particle), type, object-particle, ("빌려온다" | "가져온다"), stop ;
```

```hmje
변수 값은 주소들[0]에서 자연수를 빌려온다.
```

### 52. `reference-definition`

```ebnf
reference-definition = "상수", name, topic-particle, expression, object-particle, "참조한다", { punctuation } ;
```

```hmje
상수 값은 원본.필드를 참조한다.
```

### 53. `move-definition`

```ebnf
move-definition = "변수", name, topic-particle, name, object-particle, "옮긴다", { punctuation } ;
```

```hmje
변수 값은 원본을 옮긴다.
```

### 54. `move-target`

```ebnf
move-target = name, object-particle, name, ("로" | "으로"), "옮긴다", { punctuation } ;
```

```hmje
원본을 값으로 옮긴다.
```

### 55. `pin-address`

```ebnf
pin-address = name, "의 주소를 고정한다", { punctuation } ;
```

```hmje
값의 주소를 고정한다.
```

### 56. `release-statement`

```ebnf
release-statement = name, object-particle, "해제한다", stop ;
```

```hmje
값을 해제한다.
```

### 57. `free-memory`

```ebnf
free-memory = expression, "의 메모리를 해제한다", stop ;
```

```hmje
주소의 메모리를 해제한다.
```

### 58. `copy-memory`

```ebnf
copy-memory = expression, "에서", expression, "로", expression, "바이트 메모리를 복사한다", stop ;
```

```hmje
원본에서 대상로 8바이트 메모리를 복사한다.
```

### 59. `forget-statement`

```ebnf
forget-statement = name, object-particle, "잊는다", stop ;
```

```hmje
값을 잊는다.
```

### 60. `input-statement`

```ebnf
input-statement = [ "상수" | "변수" ], name, object-particle, type, ("로" | "으로"), "입력받는다", stop ;
```

```hmje
변수 값을 문자열로 입력받는다.
```

### 61. `allocate-memory`

```ebnf
allocate-memory = ("상수" | "변수"), name, topic-particle, expression, "바이트 메모리를 할당한다", stop ;
```

```hmje
변수 주소는 8바이트 메모리를 할당한다.
```

### 62. `object-definition`

```ebnf
object-definition = [ "상수" | "변수" ], name, topic-particle, (expression, "의 객체이다" | expression, object-particle, ("문자열로" | "문자열으로"), "읽는다"), stop ;
```

```hmje
상수 문서는 "/예시"의 객체이다.
```

### 63. `finish-object`

```ebnf
finish-object = expression, ("사용을" | "사용를"), "끝낸다", stop ;
```

```hmje
문서 사용을 끝낸다.
```

### 64. `write-object`

```ebnf
write-object = (expression, "에", ("문자열로" | "문자열으로"), expression, object-particle | expression, object-particle, expression, "에"), "쓴다", stop ;
```

```hmje
문서에 문자열로 "내용"을 쓴다.
```

### 65. `link-object`

```ebnf
link-object = expression, object-particle, expression, "에", expression, ("로" | "으로"), [ "강하게" ], "연결한다", stop ;
```

```hmje
문서를 원본에 관계로 강하게 연결한다.
```

### 66. `link-pair`

```ebnf
link-pair = expression, ("와" | "과"), expression, object-particle, expression, ("로" | "으로"), [ "강하게" ], "연결한다", stop ;
```

```hmje
왼쪽과 오른쪽을 관계로 연결한다.
```

### 67. `release-temporary`

```ebnf
release-temporary = expression, "의 임시 상태를 해제한다", stop ;
```

```hmje
문서의 임시 상태를 해제한다.
```

### 68. `save-object`

```ebnf
save-object = expression, [ object-particle ], "저장한다", stop ;
```

```hmje
문서를 저장한다.
```

### 69. `transfer-ownership`

```ebnf
transfer-ownership = name, "의 소유권을", phrase, ("에" | "에게"), "넘긴다", stop ;
```

```hmje
원본의 소유권을 대상에 넘긴다.
```

### 70. `local-definition`

```ebnf
local-definition = ("단" | "자" | "상수" | "변수"), name, topic-particle, definition-tail ;
```

```hmje
변수 값은 1이고, 자연수이다.
```

### 71. `append-string`

```ebnf
append-string = name, "에", expression, object-particle, "붙인다", stop ;
```

```hmje
글에 "내용"을 붙인다.
```

### 72. `append-collection`

```ebnf
append-collection = name, { ".", name }, "에", expression, object-particle, ("추가한다" | "넣는다"), stop ;
```

```hmje
목록에 값을 추가한다.
```

### 73. `remove-ordinal`

```ebnf
remove-ordinal = name, "에서", expression, "번째 값을 제거한다", stop ;
```

```hmje
목록에서 1번째 값을 제거한다.
```

### 74. `remove-index`

```ebnf
remove-index = expression, "[", expression, "]", object-particle, "제거한다", stop ;
```

```hmje
목록[0]을 제거한다.
```

### 75. `insert-ordinal`

```ebnf
insert-ordinal = name, "에서", expression, "번째 위치에", expression, object-particle, "삽입한다", stop ;
```

```hmje
목록에서 1번째 위치에 값을 삽입한다.
```

### 76. `insert-index`

```ebnf
insert-index = expression, "[", expression, "]", "에", expression, object-particle, "삽입한다", stop ;
```

```hmje
목록[0]에 값을 삽입한다.
```

### 77. `reserve-collection`

```ebnf
reserve-collection = expression, subject-particle, expression, "개를 담을 메모리를 확보한다", stop ;
```

```hmje
목록이 8개를 담을 메모리를 확보한다.
```

### 78. `clear-collection`

```ebnf
clear-collection = expression, object-particle, "비운다", stop ;
```

```hmje
목록을 비운다.
```

### 79. `dictionary-assignment`

```ebnf
dictionary-assignment = name, "에서", expression, "의 값은", expression, [ "이다" ], stop ;
```

```hmje
사전에서 "열쇠"의 값은 1이다.
```

### 80. `delete-dictionary`

```ebnf
delete-dictionary = name, "에서", expression, object-particle, "지운다", stop ;
```

```hmje
사전에서 "열쇠"를 지운다.
```

### 81. `register-relation`

```ebnf
register-relation = expression, "관계를", expression, ("설명으로" | "설명로"), "등록한다", stop ;
```

```hmje
"관계" 관계를 "설명" 설명으로 등록한다.
```

### 82. `empty-execute`

```ebnf
empty-execute = name, object-particle, execute-verb, stop ;
```

```hmje
동작을 실행한다.
```

### 83. `dot-execute`

```ebnf
dot-execute = expression, ".", name, [ arguments, ("로" | "으로") ], execute-verb, stop ;
```

```hmje
대상.동작을 실행한다.
```

### 84. `module-execute`

```ebnf
module-execute = name, "의", name, object-particle, [ arguments, ("로" | "으로") ], execute-verb, stop ;
```

```hmje
기반의 동작을 실행한다.
```

### 85. `method-execute`

```ebnf
method-execute = expression, "의", name, object-particle, [ arguments, ("로" | "으로") ], execute-verb, stop ;
```

```hmje
묶음.프로젝트의 동작을 실행한다.
```

### 86. `assignment`

```ebnf
assignment = assignment-target, topic-particle, expression, [ "이다" ], stop ;
```

```hmje
목록[0]은 1이다.
```

### 87. `wait-statement`

```ebnf
wait-statement = quantity, unit, "기다린다", stop ;
```

```hmje
(간격)밀리초 기다린다.
```

### 88. `exit-statement`

```ebnf
exit-statement = "코드", expression, "로 종료한다", stop ;
```

```hmje
코드 0로 종료한다.
```

### 89. `argument-execute`

```ebnf
argument-execute = name, object-particle, arguments, ("로" | "으로"), execute-verb, stop ;
```

```hmje
동작을 (값: 1)로 실행한다.
```

<!-- grammar-example: {"production": "argument-execute", "success": true, "kinds": ["Execute"]} -->
```hmje
동작을 (1, 순서: 2)로 실행한다.
```

### 90. `print-statement`

```ebnf
print-statement = expression, [ object-particle ], [ "오류로" | "이어" | "줄바꿈 없이" ], "출력한다", stop ;
```

```hmje
"값은 \(값)"을 오류로 출력한다.
```

### 91. `expression-statement`

```ebnf
expression-statement = expression, [ punctuation ] ;
```

```hmje
동작(1).
```

## 표현식과 조건

이 절은 앞 절의 `expression`과 `condition`을 현재 파서에서 추출한 계약이다.
`프론트엔드/표현식파서.hmje`(연산자 층), `프론트엔드/문장파서.hmje`의 `파싱표현식범위`·
`파싱자연조건`·`파싱동안조건`(구절 층과 조건), `표면/배열파이프라인/파서.hmje`를 읽어 적었다.
새 문법의 제안이 아니며, 파서가 받는 꼴만 적는다.

### 읽는 층

표현식은 두 층으로 읽힌다.

- **연산자 층**(`operator-expression`)은 토큰을 연산자 우선순위로 읽는다. 괄호 속,
  호출 인자, 배열 원소, 비교의 양쪽, 조건의 주어·목적어 같은 하위 식은 모두 이 층이다.
- **구절 층**(`phrase-expression`)은 문장이 값 자리에 둔 토큰 범위 **전체**를 먼저
  자연어 구절(`목록의 2번째 요소`, `…을 기다린 결과`)로 읽어 본다. 서는 구절이 없으면
  범위를 연산자 층에 넘긴다. 구절은 범위 전체일 때만 서므로 괄호·호출 인자·배열 원소·
  연산자의 피연산자 안에는 둘 수 없다. 문자열 보간 `\(…)`의 속은 연산자 층으로 읽어 보고
  서지 않으면 구절 층으로 다시 읽으므로 예외다.

`expression`은 두 층을 합친 것이고, `operator-expression`은 연산자 층만이다. 구절 층은
범위 끝의 `.`·`,`와 문법 조사(`을`·`를`·`이면`·`이다`), 마지막 토큰의 조사 접미를 먼저
떼고 읽는다. 구절 층의 대안은 겹칠 수 있으므로 파서가 정해 둔 순서대로 앞선 구절부터
시도하고 서는 첫 구절을 쓴다. 모두 서지 않을 때만 연산자 층으로 간다.

이 절의 예제는 문장 예제와 달리 독립 프로그램이다. `run.py --compile`이 각 예제를
이 작업 트리의 컴파일러로 빌드하고 실행해 출력까지 확인한다.

### 표현식 1. `literal`

```ebnf
literal = number | string-literal | "참" | "거짓" | "없음" ;
number = integer | hex-integer | float ;
hex-integer = ? 0x 또는 0X로 시작하는 16진수 토큰 ? ;
float = ? 소수점 뒤 숫자 또는 지수부(e·E)가 있는 실수 토큰 ? ;
string-literal = ? 여는 큰따옴표 ?, { string-char | interpolation }, ? 닫는 큰따옴표 ? ;
string-char = ? JSON 문자열 규칙의 글자와 이스케이프(\n, \t, \", \\ 등) ? ;
```

`참`·`거짓`·`없음`은 예약된 이름 토큰이 리터럴로 읽힌 것이다. 문자열은 JSON 문자열
규칙을 따르고, 여는 따옴표부터 닫는 따옴표까지가 토큰 하나다.

<!-- grammar-example: {"productions": ["literal", "number", "hex-integer", "float", "string-literal", "string-char"], "success": true, "kinds": ["IntLiteral", "FloatLiteral", "StringLiteral", "BoolLiteral", "OptionalNoneExpr"], "compile": true, "stdout": "42\n255\n1500.0\n한 줄\t탭\n참\n거짓\n없음\n"} -->
```hmje
함수 앱시작은
    상수 정수값은 42이다.
    상수 십육진수는 0xFF이다.
    상수 실수값은 1.5e3이다.
    상수 문자열값은 "한 줄\t탭"이다.
    상수 참값은 참이다.
    상수 거짓값은 거짓이다.
    상수 없는값은 없음이고, 자연수?이다.
    정수값을 출력한다.
    십육진수를 출력한다.
    실수값을 출력한다.
    문자열값을 출력한다.
    참값을 출력한다.
    거짓값을 출력한다.
    만약 없는값이 없으면
        "없음"을 출력한다.
```

### 표현식 2. `interpolation`

```ebnf
interpolation = "\\(", expression, ")" ;
```

`\(`부터 짝이 맞는 `)`까지가 보간이다. 속은 먼저 연산자 층 한 식으로 읽고, 서지 않으면
구절 층으로 다시 읽는다. 그래서 보간 속에서는 `목록의 2번째 요소`나 `목록의 마지막 값`
같은 구절을 쓸 수 있다. 속에 문자열 리터럴이 있어도 된다. 보간은 `문자열로만들기`와
`문자열붙인값` 호출로 이어 붙인다.

<!-- grammar-example: {"productions": ["interpolation"], "success": true, "kinds": ["CallExpr", "BinaryExpr", "IndexAccessExpr"], "compile": true, "stdout": "값은 2, 합은 3\n둘째는 20, 길이는 3\n안쪽 문자열 가나\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [10, 20, 30]이다.
    상수 값은 2이다.
    "값은 \(값), 합은 \(값 + 1)"을 출력한다.
    "둘째는 \(목록의 2번째 요소), 길이는 \(목록의 길이)"를 출력한다.
    "안쪽 문자열 \("가" + "나")"를 출력한다.
```

속이 읽히지 않으면 `문자열 보간 안의 오류: …`로 거절하고 원본 줄·열을 붙인다. 문자열의 이스케이프 자체가 틀리면 `문자열 이스케이프가 올바르지 않습니다`로 거절한다.

<!-- grammar-example: {"production": "interpolation", "success": false, "kinds": [], "error": "문자열 보간 안의 오류"} -->
```hmje
함수 앱시작은
    상수 문구는 "\(값 ? 1)"이다.
```

### 표현식 3. `array-literal`

```ebnf
array-literal = "[", [ operator-expression, { ",", operator-expression }, [ "," ] ], "]" ;
```

원소는 연산자 층 식이다. 사전 리터럴처럼 마지막 원소 뒤의 쉼표도 받는다. 배열의 종류와 원소
타입은 문맥에서 정해진다(`language.md`의 「배열」).

<!-- grammar-example: {"productions": ["array-literal"], "success": true, "kinds": ["ArrayLiteral"], "compile": true, "stdout": "1\n0\n3\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [1, 2, 3]이다.
    상수 빈목록은 []이고, 정수의 배열이다.
    상수 두줄은 [[1], [2, 3]]이고, 정수의 배열의 배열이다.
    목록[0]을 출력한다.
    빈목록.길이를 출력한다.
    두줄[1][1]을 출력한다.
```

<!-- grammar-example: {"production": "array-literal", "success": false, "kinds": [], "error": "닫는 대괄호가 필요합니다"} -->
```hmje
함수 앱시작은
    상수 목록은 [1, 2이다.
```

### 표현식 4. `dictionary-literal`

```ebnf
dictionary-literal = "[", ":", "]"
                   | "[", dictionary-entry, { ",", dictionary-entry }, [ "," ], "]" ;
dictionary-entry = operator-expression, ":", operator-expression ;
collection-type = ? "…를 찾는 사전" 또는 "…의 집합"으로 끝나는 타입 표기 ? ;
dictionary-definition = mutability, name, topic-particle, dictionary-literal, "이고", ",", collection-type, "이다" ;
collection-declaration = mutability, name, topic-particle, collection-type, "이다" ;
```

사전 리터럴은 정의의 `이고, …사전이다` 타입 표기가 있을 때만 선다. 파서가 이 정의를
빈 사전 선언과 항목마다의 `넣은것` 대입으로 펼친다. 타입 표기가 없는 `["가": 1]`은
배열 리터럴로 읽혀 거절된다. 항목은 최상위 쉼표로 가르고, 항목마다 최상위 콜론이 정확히
하나여야 한다. `collection-declaration`은 사전·집합 타입만 적은 정의로, 빈 컨테이너를
만든다. 집합은 리터럴 없이 선언하고 `넣는다`로 채운다.

<!-- grammar-example: {"productions": ["dictionary-literal", "dictionary-entry", "collection-type", "dictionary-definition"], "success": true, "kinds": ["Define", "Assign", "CallExpr"], "compile": true, "stdout": "1\n3\n0\n"} -->
```hmje
함수 앱시작은
    변수 표는 ["가": 1, "나": 2]이고, 문자열로 정수를 찾는 사전이다.
    변수 빈표는 [:]이고, 문자열로 정수를 찾는 사전이다.
    표에서 "다"의 값은 3이다.
    상수 찾은값은 표에서 "가"의 값이고, 정수?이다.
    찾은값!을 출력한다.
    표.길이를 출력한다.
    빈표.길이를 출력한다.
```

<!-- grammar-example: {"productions": ["collection-declaration"], "success": true, "kinds": ["Define", "DeferredDefaultExpr"], "compile": true, "stdout": "1\n있음\n"} -->
```hmje
함수 앱시작은
    변수 무리는 문자열의 집합이다.
    무리에 "다"를 넣는다.
    무리.길이를 출력한다.
    만약 무리에 "다"가 있으면
        "있음"을 출력한다.
```

<!-- grammar-example: {"production": "dictionary-definition", "success": false, "kinds": [], "error": "닫는 대괄호가 필요합니다"} -->
```hmje
함수 앱시작은
    변수 표는 ["가": 1]이다.
```

### 표현식 5. `operator-expression`

```ebnf
operator-expression = or-expression ;
or-expression = and-expression, { ("또는" | "||"), and-expression } ;
and-expression = comparison-expression, { ("그리고" | "&&"), comparison-expression } ;
comparison-expression = bit-or-expression, [ comparison-operator, bit-or-expression ] ;
comparison-operator = "==" | "!=" | "<" | "<=" | ">" | ">=" ;
bit-or-expression = bit-xor-expression, { "|", bit-xor-expression } ;
bit-xor-expression = bit-and-expression, { "^", bit-and-expression } ;
bit-and-expression = shift-expression, { "&", shift-expression } ;
shift-expression = additive-expression, { ("<<" | ">>"), additive-expression } ;
additive-expression = multiplicative-expression, { ("+" | "-"), multiplicative-expression } ;
multiplicative-expression = unary-expression, { ("*" | "/" | "%"), unary-expression } ;
unary-expression = ( "-" | "~" | "!" ), unary-expression | postfix-expression ;
```

위쪽 줄일수록 느슨하게 묶는다. 모든 이항 연산은 왼쪽 결합이다. 비교가 `|`·`^`·`&`·
시프트·덧셈보다 **느슨하다**(C와 다르다). `그리고`/`&&`는 `또는`/`||`보다 먼저 묶인다.
`그리고`·`또는`은 `&&`·`||`와 같은 이항 기호로 보존된다. 값 자리의 `!`는 참거짓을
부정하는 단항 연산이다. 조건 자리의 앞 `!`는 조건 조각의 부정이다(「조건 3」).
비교 연산자를 연속해서 쓰면 진단한다. `a == b 그리고 b == c`처럼 각각 비교한다.

<!-- grammar-example: {"productions": ["operator-expression", "or-expression", "and-expression", "comparison-expression", "comparison-operator", "bit-or-expression", "bit-xor-expression", "bit-and-expression", "shift-expression", "additive-expression", "multiplicative-expression", "unary-expression"], "success": true, "kinds": ["BinaryExpr", "UnaryExpr", "IntLiteral"], "compile": true, "stdout": "5\n8\n11\n-6\n-1\n참\n참\n"} -->
```hmje
함수 앱시작은
    상수 산술은 1 + 2 * 3 - 4 / 2 % 5이다.
    상수 이동은 1 << 2 + 1이다.
    상수 비트는 6 & 3 | 8 ^ 1이다.
    상수 단항은 -산술 + 1 - 2이다.
    상수 반전은 ~0이다.
    상수 논리는 1 + 1 == 2 그리고 3 < 4 또는 거짓이다.
    상수 기호는 1 < 2 && 2 != 3 || 거짓이다.
    산술을 출력한다.
    이동을 출력한다.
    비트를 출력한다.
    단항을 출력한다.
    반전을 출력한다.
    논리를 출력한다.
    기호를 출력한다.
```

### 표현식 6. `postfix-expression`

```ebnf
postfix-expression = primary-expression, { postfix-suffix } ;
postfix-suffix = member-suffix | index-suffix | call-suffix | unwrap-suffix | try-suffix ;
member-suffix = ".", name ;
index-suffix = "[", operator-expression, "]" ;
primary-expression = literal | array-literal | parenthesized-expression | possessive-field
                   | address-of | function-address | dictionary-lookup | name ;
parenthesized-expression = "(", operator-expression, ")" | "(", comparison-test, ")" ;
```

접미는 몇 번이든 이어 쓴다. `.`은 필드와 메서드 접근이고 첨자는 0부터 센다(1부터 세는
순번은 「표현식 8」). `(…)` 안은 연산자 층 식이거나 「표현식 14」의 비교 값이다.

<!-- grammar-example: {"productions": ["postfix-expression", "postfix-suffix", "member-suffix", "index-suffix", "primary-expression", "parenthesized-expression"], "success": true, "kinds": ["FieldAccessExpr", "IndexAccessExpr", "BinaryExpr"], "compile": true, "stdout": "나\n49\n8\n"} -->
```hmje
구조체 사람형의
    상수 이름은 문자열이고,
    변수 나이는 정수이다.

구조체 모임형의
    상수 대표는 사람형이다.

함수 앱시작은
    상수 모임은 모임형(대표: 사람형(이름: "김민수", 나이: 49))이다.
    상수 사람들은 [사람형(이름: "가", 나이: 1), 사람형(이름: "나", 나이: 2)]이다.
    사람들[1].이름을 출력한다.
    모임.대표.나이를 출력한다.
    상수 값은 (2 + 2) * 사람들[1].나이이다.
    값을 출력한다.
```

### 표현식 7. `possessive-field`

```ebnf
possessive-field = name, "의", name ;
possessive-chain = name, "의", name, "의", name, { "의", name } ;
chain-access = ( postfix-expression | ordinal-access | possessive-chain ), "의", name ;
address-of = name, "의", "주소" ;
function-address = "함수", name, "의", "주소" ;
```

`의`는 앞 이름 토큰에 붙어 선다. `A의 B`는 `A.B`와 같은 필드 접근이고 연산자 층의
primary다. 이름만 이은 세 마디 이상 `A의 B의 C`는 구절 층의 필드 사슬이다.
`chain-access`는 앞의 식이 첨자(`A[0]`)나 필드 접근(`A.B`), 순번 접근(「표현식 8」)으로
읽힐 때 그 뒤에 `의 필드`를 이어 붙인다. 앞이 호출이나 괄호식이면 서지 않는다
(`postfix-expression` 자리에는 첨자나 필드 접근만 온다).
`A의 주소`는 값의 주소이고 `함수 F의 주소`는 함수 진입점의 주소다.

<!-- grammar-example: {"productions": ["possessive-field", "possessive-chain", "chain-access"], "success": true, "kinds": ["FieldAccessExpr", "IndexAccessExpr"], "compile": true, "stdout": "김민수\n49\n49\n나\n나\n나\n"} -->
```hmje
구조체 사람형의
    상수 이름은 문자열이고,
    변수 나이는 정수이다.

구조체 모임형의
    상수 대표는 사람형이다.

함수 앱시작은
    상수 모임은 모임형(대표: 사람형(이름: "김민수", 나이: 49))이다.
    모임.대표.이름을 출력한다.
    모임의 대표의 나이를 출력한다.
    모임.대표의 나이를 출력한다.
    상수 사람들은 [사람형(이름: "가", 나이: 1), 사람형(이름: "나", 나이: 2)]이다.
    사람들[1].이름을 출력한다.
    사람들[1]의 이름을 출력한다.
    사람들의 2번째 요소의 이름을 출력한다.
```

<!-- grammar-example: {"productions": ["address-of", "function-address"], "success": true, "kinds": ["AddressOfExpr", "FunctionAddressExpr"], "compile": true, "stdout": "43\n"} -->
```hmje
함수 일은 (값: 정수)를 받아
    값 + 1을 정수로 반환한다.

함수 앱시작은
    변수 값은 42이다.
    상수 값주소는 값의 주소이다.
    상수 진입점은 함수 일의 주소이다.
    일(값)을 출력한다.
```

### 표현식 8. `ordinal-access`

```ebnf
ordinal-access = name, "의", ordinal-index, ( "요소" | "값" ) ;
byte-ordinal-access = name, "의", ordinal-index, "바이트" ;
ordinal-index = operator-expression, "번째" ;
```

순번은 1부터 센다. `2번째`는 `2`와 `번째` 두 토큰이고, `번호번째`는 한 토큰이다. 괄호식
`(번호 + 1)번째`도 쓸 수 있다. 바탕은 이름 하나여야 한다. `N번째 바이트`는 문자열의
바이트를 읽는 `자연수8` 값이다.

<!-- grammar-example: {"productions": ["ordinal-access", "byte-ordinal-access", "ordinal-index"], "success": true, "kinds": ["IndexAccessExpr", "CastExpr"], "compile": true, "stdout": "20\n20\n30\n234\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [10, 20, 30]이다.
    상수 번호는 2이다.
    목록의 2번째 요소를 출력한다.
    목록의 번호번째 값을 출력한다.
    목록의 (번호 + 1)번째 요소를 출력한다.
    상수 이름은 "가나"이다.
    이름의 1번째 바이트를 출력한다.
```

### 표현식 9. `call-suffix`

```ebnf
call-suffix = "(", [ call-arguments ], ")" ;
call-arguments = positional-values | named-values | mixed-values | update-base, ",", named-values ;
mixed-values = positional-values, ",", named-values ;
positional-values = argument-value, { ",", argument-value } ;
named-values = name, ":", argument-value, { ",", name, ":", argument-value } ;
update-base = name, "에서" ;
argument-value = fixed-array-fill | operator-expression ;
fixed-array-fill = operator-expression, ( "로" | "으로" ), "채운", fixed-array-type ;
fixed-array-type = ? 원소타입 N개의 고정배열 표기 ? ;
```

인자는 모두 `이름: 값`이거나, 모두 값만이거나, 값(위치 인자)들 뒤에 `이름: 값`이 온다(`mixed-values`).
이름 인자 뒤의 위치 인자는 `위치 인자는 이름: 값 인자보다 앞에 써야 합니다`로 거절한다. 인자의 줄바꿈은
공백으로 본다. `update-base`는 구조체 갱신(`점(원점에서, 가로: 5)`)의 바탕이며 첫 인자일
때만 선다. 호출 대상은 이름(`f`, 모듈 한정 `모듈.f`)이거나 `식.메서드` 접근이다. 호출 결과에 다시
호출을 붙인 `f(1)(2)`는 `호출 대상은 함수 이름이어야 합니다`다. 호출 접미가 읽힌 뒤의
의미 분류는 「표현식 10」에 있다.

<!-- grammar-example: {"productions": ["call-suffix", "call-arguments", "positional-values", "named-values", "update-base", "argument-value"], "success": true, "kinds": ["CallExpr", "StructInitExpr"], "compile": true, "stdout": "3\n11\n5\n0\n"} -->
```hmje
구조체 점의
    상수 가로는 정수이고,
    상수 세로는 정수이다.

함수 더하기는 (왼쪽: 정수, 오른쪽: 정수)를 받아
    왼쪽 + 오른쪽을 정수로 반환한다.

함수 앱시작은
    더하기(1, 2)를 출력한다.
    더하기(오른쪽: 10, 왼쪽: 1)을 출력한다.
    상수 원점은 점(가로: 0, 세로: 0)이다.
    상수 옮긴점은 점(원점에서, 가로: 5)이다.
    옮긴점.가로를 출력한다.
    옮긴점.세로를 출력한다.
```

<!-- grammar-example: {"productions": ["mixed-values"], "success": true, "kinds": ["CallExpr"], "compile": true, "stdout": "123\n"} -->
```hmje
함수 합은 (가: 정수, 나: 정수, 다: 정수)를 받아
    (가 * 100 + 나 * 10 + 다)를 정수로 반환한다.

함수 앱시작은
    합(1, 나: 2, 다: 3)을 출력한다.
```

<!-- grammar-example: {"productions": ["fixed-array-fill", "fixed-array-type"], "success": true, "kinds": ["FixedArrayFillExpr"], "compile": true, "stdout": "7\n4\n"} -->
```hmje
함수 앱시작은
    상수 채움은 7로 채운 정수 4개의 고정배열이다.
    채움[3]을 출력한다.
    채움.길이를 출력한다.
```

<!-- grammar-example: {"production": "call-arguments", "success": false, "kinds": [], "error": "위치 인자는 이름: 값 인자보다 앞에 써야 합니다"} -->
```hmje
함수 앱시작은
    상수 결과는 더하기(왼쪽: 1, 2)이다.
```

<!-- grammar-example: {"production": "call-suffix", "success": false, "kinds": [], "error": "호출 대상은 함수 이름이어야 합니다"} -->
```hmje
함수 앱시작은
    상수 결과는 더하기(1)(2)이다.
```

### 표현식 10. `cast-expression`

```ebnf
cast-expression = basic-type-name, "(", argument-value, ")" ;
basic-type-name = ? 정수·자연수·실수·문자열·참거짓·주소와 정수8~128·자연수8~128·실수16~128 같은 기본 타입 이름 ? ;
struct-construction = callee, "(", named-values, ")" | callee, "(", update-base, ",", named-values, ")" ;
method-call = postfix-expression, ".", name, call-suffix ;
callee = name | name, ".", name ;
```

`call-suffix`가 읽힌 뒤에 의미로 가르는 세 꼴이다.

- `타입이름(값)`은 인자가 정확히 하나이고 앞에 모듈 한정이 없을 때 변환이다. 인자가 둘이면
  보통 호출이다. 변환은 범위를 검사한다.
- 이름 붙은 인자만 있는 `이름(필드: 값, …)`은 만들기이고, 호출인지 만들기인지는 이름이 무엇인지로
  뒤에서 정한다. `모듈.타입(필드: 값)`도 같다.
- `식.메서드(…)`는 받는 값을 `자신` 첫 인자로 넘기는 메서드 호출이다. 이름 인자를
  쓰면 구조체 갱신은 쓸 수 없다.

<!-- grammar-example: {"productions": ["cast-expression", "basic-type-name"], "success": true, "kinds": ["CastExpr"], "compile": true, "stdout": "200\n42.857142857142854\n3\n"} -->
```hmje
함수 앱시작은
    상수 값은 300이다.
    상수 작은값은 자연수8(값 - 100)이다.
    작은값을 출력한다.
    상수 비율은 실수(값) / 실수(7)이다.
    비율을 출력한다.
    상수 정수값은 정수(3.9)이다.
    정수값을 출력한다.
```

<!-- grammar-example: {"productions": ["struct-construction", "callee"], "success": true, "kinds": ["StructInitExpr"], "compile": true, "stdout": "1\n2\n"} -->
```hmje
구조체 점의
    상수 가로는 정수이고,
    상수 세로는 정수이다.

함수 앱시작은
    상수 원점은 점(가로: 1, 세로: 2)이다.
    원점.가로를 출력한다.
    원점.세로를 출력한다.
```

<!-- grammar-example: {"productions": ["method-call"], "success": true, "kinds": ["CallExpr"], "compile": true, "stdout": "8\n8\n7\n7\n"} -->
```hmje
구조체 카운터의
    변수 값은 정수이다.

    정수를 반환하는 함수 두배는
        (값 * 2)를 정수로 반환한다.
    정수를 반환하는 함수 더하기는 (크기: 정수)를 받아
        (값 + 크기)를 정수로 반환한다.

함수 앱시작은
    상수 가는 카운터(값: 4)이다.
    가.두배()를 출력한다.
    가의 두배()를 출력한다.
    가.더하기(3)을 출력한다.
    가.더하기(크기: 3)을 출력한다.
```

### 표현식 11. `unwrap-suffix`

```ebnf
unwrap-suffix = "!" ;
try-suffix = ( "을" | "를" ), "시도한", "값" ;
```

`!`는 선택값을 꺼내며 값이 없으면 실행 중에 멈춘다. 접미 `!`는 `!=`와 구분되는 한
토큰이다. `try-suffix`는 실패할 수 있는 호출의 결과를 받는다. `을`·`를`이 별도
토큰이어야 하므로 `)`·`]`·`!` 뒤에서만 선다(`음수()를 시도한 값`). 이름에 바로 붙은
`사람을 시도한 값`은 서지 않는다.

<!-- grammar-example: {"productions": ["unwrap-suffix"], "success": true, "kinds": ["OptionalUnwrapExpr"], "compile": true, "stdout": "10\n없음\n10\n"} -->
```hmje
함수 찾기는 (키: 정수)를 받아
    만약 키 == 1이면
        10을 정수?로 반환한다.
    없음을 정수?로 반환한다.

함수 앱시작은
    상수 찾음은 찾기(1)이고, 정수?이다.
    찾음!을 출력한다.
    만약 찾기(2)가 없으면
        "없음"을 출력한다.
    상수 값은 찾기(1)!이다.
    값을 출력한다.
```

<!-- grammar-example: {"productions": ["try-suffix"], "success": true, "kinds": ["TryExpr"], "compile": true, "stdout": "실패 -7\n"} -->
```hmje
함수 음수는
    정수(-7)을 정수로 반환한다.

함수 앱시작은
    시도할 작업은
        상수 값은 음수()를 시도한 값이고, 정수이다.
        값을 출력한다.
    실패하면
        "실패 \(실패코드)"를 출력한다.
```

### 표현식 12. `dictionary-lookup`

```ebnf
dictionary-lookup = name, "에서", operator-expression, "의", "값" ;
```

사전 조회다. 쉼표나 짝 없는 `)`까지의 조각 **전체**여야 하고 뒤에 연산자를 붙일 수 없다.
(`표에서 "가"의 값 + 1`은 서지 않는다.) 결과는 `값타입?`이다. 이 조각이 호출 인자나
배열 원소 안에 있어도 된다.

<!-- grammar-example: {"productions": ["dictionary-lookup"], "success": true, "kinds": ["CallExpr"], "compile": true, "stdout": "2\n"} -->
```hmje
함수 앱시작은
    변수 표는 ["가": 1, "나": 2]이고, 문자열로 정수를 찾는 사전이다.
    상수 찾음은 표에서 "나"의 값이고, 정수?이다.
    찾음!을 출력한다.
```

### 표현식 13. `phrase-expression`

```ebnf
expression = phrase-expression | operator-expression ;
phrase-expression = order-test | fixed-array-fill | await-expression | channel-expression
                  | pop-expression | memory-read | property-phrase | chain-access
                  | possessive-chain | ordinal-access | byte-ordinal-access | emptiness-test
                  | contains-test | append-phrase | empty-string-phrase ;
property-phrase = operator-expression, "의", property-word ;
property-word = "길이" | "용량" | "최솟값" | "최댓값" | "바이트 길이" | "데이터 주소"
              | ( "마지막" | "첫" | "첫번째" | "첫 번째" ), ( "값" | "요소" ) ;
emptiness-test = operator-expression, subject-particle, "비었는지" ;
contains-test = operator-expression, "에", operator-expression, subject-particle, "포함되는지" ;
append-phrase = operator-expression, "에", operator-expression, object-particle, "붙인 값" ;
empty-string-phrase = "빈 문자열" ;
pop-expression = name, "에서", "마지막 값을 꺼낸다" ;
memory-read = bit-or-expression, "에서", name, "값"
            | name, "의", ordinal-index, name, "값" ;
```

범위 전체가 구절이어야 한다. 구절 속의 `operator-expression`은 연산자 층 식이다. `X의 길이`·
`용량`·`최솟값`·`최댓값`은 바탕이 이름 하나이면 연산자 층의 `possessive-field`가 같은
낮춤으로 받으므로 `길이 + 1`처럼 연산자 안에도 쓸 수 있다. 바탕이 여러 토큰이거나 다른
낱말(`마지막 값`, `바이트 길이` 등)이면 구절 층에서만 선다.
`pop-expression`은 마지막 원소를 떼며 읽고 선택값을 돌려준다. `memory-read`는 위험 작업
안에서 쓰는 주소 읽기다. 바이트 오프셋 읽기(`주소 + 40에서 정수 값`)는 뒤에 이항 연산자
하나를 이을 수 있고, 타입 단위 읽기(`주소의 1번째 자연수8 값`)의 순번은 1부터다.

<!-- grammar-example: {"productions": ["phrase-expression", "expression", "property-phrase", "property-word", "emptiness-test", "contains-test", "append-phrase", "empty-string-phrase", "pop-expression"], "success": true, "kinds": ["CallExpr", "DynamicArrayPopExpr", "FieldAccessExpr"], "compile": true, "stdout": "3\n2\n4\n4\n9\n2\n거짓\n참\n가나\n6\n0\n2\n"} -->
```hmje
구조체 상자의
    상수 목록은 정수의 배열이다.

함수 앱시작은
    상수 숫자들은 [4, 9, 2]이다.
    상수 상자는 상자(목록: 숫자들)이다.
    숫자들의 길이를 출력한다.
    숫자들의 마지막 값을 출력한다.
    숫자들의 첫 값을 출력한다.
    숫자들의 첫번째 요소를 출력한다.
    상자.목록의 최댓값을 출력한다.
    상자.목록의 최솟값을 출력한다.
    숫자들이 비었는지를 출력한다.
    숫자들에 9가 포함되는지를 출력한다.
    상수 이름은 "가"에 "나"를 붙인 값이다.
    이름을 출력한다.
    이름의 바이트 길이를 출력한다.
    상수 빈문구는 빈 문자열이다.
    빈문구.길이를 출력한다.
    상수 마지막은 숫자들에서 마지막 값을 꺼낸다.
    마지막!을 출력한다.
```

<!-- grammar-example: {"productions": ["memory-read"], "success": true, "kinds": ["OffsetMemoryReadExpr", "MemoryReadExpr", "BinaryExpr"], "compile": true, "stdout": "42\n42\n43\n"} -->
```hmje
함수 앱시작은
    변수 값은 42이다.
    위험 작업은
        상수 값주소는 값의 주소이다.
        상수 읽음은 값주소에서 정수 값이다.
        읽음을 출력한다.
        상수 첫바이트는 값주소의 1번째 자연수8 값이다.
        첫바이트를 출력한다.
        상수 다음은 값주소 + 0에서 정수 값 + 1이다.
        다음을 출력한다.
```

앞쪽 구절이 서지 않는 자리에 두면 연산자 층이 읽다가 막힌다.

<!-- grammar-example: {"production": "phrase-expression", "success": false, "kinds": [], "error": "호출의 닫는 괄호가 필요합니다"} -->
```hmje
함수 앱시작은
    상수 결과는 더하기(목록의 2번째 요소)이다.
```

### 표현식 14. `comparison-test`

```ebnf
comparison-test = equality-test | order-test ;
equality-test = operator-expression, subject-particle, operator-expression, ( "인지" | subject-particle, "아닌지" ) ;
order-test = operator-expression, subject-particle, operator-expression, "보다",
             ( "큰지" | "작은지" | "크거나 같은지" | "작거나 같은지" ) ;
```

값 자리의 비교는 괄호로 감싼 `(A가 B인지)`·`(A가 B가 아닌지)`와, 순서 비교 `A가 B보다 큰지`(괄호가
없어도 된다)다. 가르는 자리는 이름 꼬리가 조사처럼 보여도 양쪽이 모두 식으로 서는 첫
자리다. 결과는 참거짓이고 바탕 타입은 `같은지` 비교 가능이어야 한다. 폐기 예정인
`(A가 B와 같은지)`는 경고와 함께 받지만 이 절에 적지 않는다.

<!-- grammar-example: {"productions": ["comparison-test", "equality-test", "order-test"], "success": true, "kinds": ["CallExpr", "BinaryExpr", "FieldAccessExpr"], "compile": true, "stdout": "참\n참\n참\n거짓\n참\n"} -->
```hmje
구조체 몸의
    상수 숨은 정수이다.

함수 앱시작은
    상수 점수는 95이다.
    상수 것은 몸(숨: 2)이다.
    상수 높음은 (점수가 90보다 큰지)이다.
    상수 낮음은 (것의 숨이 3보다 작은지)이다.
    상수 같음은 (점수가 95인지)이다.
    상수 다름은 (점수가 95가 아닌지)이다.
    상수 경계는 점수가 95보다 크거나 같은지이다.
    높음을 출력한다.
    낮음을 출력한다.
    같음을 출력한다.
    다름을 출력한다.
    경계를 출력한다.
```

### 표현식 15. `await-expression`

```ebnf
await-expression = postfix-expression, [ object-particle ], "기다린", "결과" ;
channel-expression = name, "에서", "받은", "값"
                   | name, "에서", "받기를", "기다린", "결과"
                   | operator-expression, object-particle, name, ( "로" | "으로" ), "보내본", "결과"
                   | operator-expression, object-particle, name, ( "로" | "으로" ), "보내기를", "기다린", "결과" ;
```

`기다린 결과` 앞은 호출(또는 이름 인자 호출)이어야 하며 아니면
`기다린 결과의 앞은 비동기 호출이어야 합니다`로 거절한다. 그 호출이 비동기 함수인지는
뒷단이 검사한다. 채널 구절 넷은 동기 수신,
비동기 수신, 비차단 송신, 비동기 송신이다. 송신 구절의 값 자리는 연산자 층 식이다.
채널 타입과 `기반` 모듈은 `language.md`의 채널 절을 본다.

<!-- grammar-example: {"productions": ["await-expression"], "success": true, "kinds": ["AwaitExpr"], "compile": true, "stdout": "42\n"} -->
```hmje
비동기인 함수 두배는 (값: 정수)를 받아
    값 * 2를 정수로 반환한다.

비동기인 함수 앱시작은
    상수 결과는 두배(21)을 기다린 결과이다.
    결과를 출력한다.
```

<!-- grammar-example: {"production": "await-expression", "success": false, "kinds": [], "error": "기다린 결과의 앞은 비동기 호출이어야 합니다"} -->
```hmje
함수 앱시작은
    상수 결과는 값을 기다린 결과이다.
```

<!-- grammar-example: {"productions": ["channel-expression"], "success": true, "kinds": ["ChannelReceiveExpr", "ChannelAsyncReceiveExpr", "ChannelTrySendExpr", "ChannelAsyncSendExpr"], "compile": true, "stdout": "7\n8\n"} -->
```hmje
기반을 가져온다.

비동기인 함수 앱시작은
    상수 (송신자, 수신자)는 용량 4인 정수의 채널이다.
    7을 송신자로 보낸다.
    상수 받음은 수신자에서 받은 값이고, 정수?이다.
    받음!을 출력한다.
    상수 시도는 8을 송신자로 보내본 결과이다.
    상수 보냄은 9를 송신자로 보내기를 기다린 결과이다.
    상수 늦은받음은 수신자에서 받기를 기다린 결과이고, 정수?이다.
    늦은받음!을 출력한다.
    송신자를 닫는다.
```

### 조건 1. `condition`

```ebnf
condition = condition-chain, ( "이면" | "면" ) ;
condition-chain = and-chain, { ( "또는" | "아니거나" ), and-chain } ;
and-chain = condition-piece, { ( "그리고" | "아니고" | "이고" ), condition-piece } ;
condition-piece = parenthesized-condition | bang-condition | order-condition
                | inequality-condition | negation-condition | emptiness-condition
                | membership-condition | existence-condition | string-containment-condition
                | affix-condition | containment-condition | expression-condition
                | equality-condition | deprecated-equality-condition ;
```

`condition`은 `만약`·`그렇지 않고` 머리에서 줄 끝까지다. 끝의 `.`·`,`와 어미 `이면`·`면`을
뗀 나머지가 `condition-chain`이다. 조각의 서술은 `면`이 붙기 전 줄기(`크`, `작으`, `있으`,
`비었으`)로 적었다.

가르는 순서는 가장 느슨한 `또는`·`아니거나`, 그다음 `그리고`·`아니고`·`이고`다. 괄호 속
연결은 가르지 않는다. 같은 단계의 연결어는 모두 한 번에 가르고 왼쪽부터 묶는다.
`아니고`·`아니거나`는 **바로 앞 조각만** 부정한다(그 조각 끝의 `이`·`가`를 뗀 뒤).
`이고`는 앞 조각 끝 토큰에 붙는 서술격 연결어로 `그리고`와 같다(`ㄱ이 3이고 ㄴ이 4이면`).
`A 그리고 B가 아니거나 C`는 `또는` 단계에서 `A 그리고 B`가 하나의 앞 조각이므로
`!(A && B) || C`다.

<!-- grammar-example: {"productions": ["condition", "condition-chain", "and-chain", "condition-piece"], "success": true, "kinds": ["If", "LogicalCondition", "NotCondition"], "compile": true, "stdout": "이고\n그리고\n또는\n묶음 순서\n아니고\n아니거나\n괄호\n거짓이 아니고\n"} -->
```hmje
함수 앱시작은
    상수 가는 3이다.
    상수 나는 4이다.
    상수 다는 5이다.
    상수 준비됨은 참이다.
    만약 가가 3이고 나가 4이면
        "이고"를 출력한다.
    만약 가가 3 그리고 나가 4이면
        "그리고"를 출력한다.
    만약 가가 0 또는 나가 4이면
        "또는"을 출력한다.
    만약 가가 3이고 나가 0 또는 다가 5이면
        "묶음 순서"를 출력한다.
    만약 가가 0이 아니고 나가 4이면
        "아니고"를 출력한다.
    만약 가가 3 그리고 나가 4가 아니거나 다가 5이면
        "아니거나"를 출력한다.
    만약 (가가 0 또는 나가 4) 그리고 준비됨이면
        "괄호"를 출력한다.
    만약 거짓이 아니고 가가 3이면
        "거짓이 아니고"를 출력한다.
```

### 조건 2. `parenthesized-condition`

```ebnf
parenthesized-condition = "(", condition-chain, ")" ;
```

조각 **전체**가 괄호에 싸였을 때만 서며 속을 같은 조건 문법으로 읽는다. 괄호 속에는
어미가 없다. 괄호가 조각의 일부(`(a + 1) > b`)이면 연산자 층 식이다.

<!-- grammar-example: {"productions": ["parenthesized-condition"], "success": true, "kinds": ["If", "LogicalCondition"], "compile": true, "stdout": "괄호\n"} -->
```hmje
함수 앱시작은
    상수 가는 3이다.
    상수 나는 4이다.
    만약 (가가 0 또는 나가 4)이면
        "괄호"를 출력한다.
```

### 조건 3. `bang-condition`

```ebnf
bang-condition = "!", condition-piece ;
```

조건 자리의 앞 `!`는 연산자 층의 단항이 아니라 바로 다음 조각의 부정이다. 연결어보다
먼저 묶인다.

<!-- grammar-example: {"productions": ["bang-condition"], "success": true, "kinds": ["If", "NotCondition"], "compile": true, "stdout": "느낌표\n그리고 느낌표\n"} -->
```hmje
함수 앱시작은
    상수 보임은 거짓이다.
    상수 준비됨은 참이다.
    만약 !보임이면
        "느낌표"를 출력한다.
    만약 준비됨 그리고 !보임이면
        "그리고 느낌표"를 출력한다.
```

### 조건 4. `order-condition`

```ebnf
order-condition = phrase-expression, subject-particle, operator-expression, "보다", order-stem ;
order-stem = "크" | "작으" | "크거나 같으" | "작거나 같으" ;
```

`A가 B보다 크면`·`작으면`·`크거나 같으면`·`작거나 같으면`이다. 왼쪽 식은 첫 토큰이
아니어도 되며, 이름 꼬리가 조사처럼 보여도 양쪽이 모두 식으로 서는 첫 `이`·`가` 자리에서
가른다. 그래서 `것의 숨이 3보다 작으면`처럼 `의`로 이은 왼쪽을 쓸 수 있다. 왼쪽은 구절 층 식이고 오른쪽은 연산자
층 식이다. `목록[0]의 숨이 3보다 작으면`도 받는다. 결과는 `CompareCondition`이다.

<!-- grammar-example: {"productions": ["order-condition", "order-stem"], "success": true, "kinds": ["If", "CompareCondition", "FieldAccessExpr"], "compile": true, "stdout": "B\n숨이 작다\n90 미만\n80 초과\n85 이하\n"} -->
```hmje
구조체 몸의
    상수 숨은 정수이다.

함수 앱시작은
    상수 점수는 85이다.
    상수 것은 몸(숨: 2)이다.
    만약 점수가 90보다 크거나 같으면
        "A"를 출력한다.
    그렇지 않고 점수가 80보다 크거나 같으면
        "B"를 출력한다.
    아니면
        "C"를 출력한다.
    만약 것의 숨이 3보다 작으면
        "숨이 작다"를 출력한다.
    만약 점수가 90보다 작으면
        "90 미만"을 출력한다.
    만약 점수가 80보다 크면
        "80 초과"를 출력한다.
    만약 점수가 85보다 작거나 같으면
        "85 이하"를 출력한다.
```

### 조건 5. `expression-condition`

```ebnf
expression-condition = operator-expression ;
```

위의 조각 어느 것도 서지 않으면 조각 전체를 연산자 층 식으로 읽는다. 최상위가 비교
(`==`·`!=`·`<`·`<=`·`>`·`>=`)이면 `CompareCondition`, 그 밖이면 참거짓 식
`BoolExprCondition`이다. `횟수 == 3`처럼 기호 비교는 이 조각이다. 비교 연산자의 왼쪽에 `기다린`이 있으면
(`f(1)을 기다린 결과 != 3`) 왼쪽은 구절 층까지, 오른쪽은 연산자 층으로 따로 읽는다.

<!-- grammar-example: {"productions": ["expression-condition"], "success": true, "kinds": ["If", "CompareCondition", "BoolExprCondition"], "compile": true, "stdout": "기호 비교\n참거짓 값\n길이\n"} -->
```hmje
함수 앱시작은
    상수 횟수는 3이다.
    상수 보임은 참이다.
    상수 목록은 [1, 2, 3]이고, 정수의 배열이다.
    만약 횟수 == 3이면
        "기호 비교"를 출력한다.
    만약 보임이면
        "참거짓 값"을 출력한다.
    만약 목록.길이 - 1 > 0이면
        "길이"를 출력한다.
```

### 조건 6. `equality-condition`

```ebnf
equality-condition = operator-expression, subject-particle, operator-expression ;
inequality-condition = operator-expression, subject-particle, operator-expression, subject-particle, "아니" ;
negation-condition = operator-expression, subject-particle, "아니" ;
```

같음 비교는 `A가 B이면`이다. 주어(`이`·`가`로 끝나고 뒤가 띄어진 낱말) 뒤에 값이 오고 어미가
`이면`이다. 앞의 조각들(술어가 있는 조건, 통째로 서는 식)이 먼저 읽히므로 이 조각은 마지막
수단이다. 가르는 자리는 앞에서부터 양쪽이 모두 식으로 서는 첫 자리이고, 오른쪽이 연산자로
시작하면(`길이 - 1`) 가르지 않는다. 부정은 `A가 B가 아니면`(`inequality-condition`)이고,
값 하나의 부정은 `A가 아니면`(`negation-condition`)이다. 같음은 `같은지` 호출로 낮아져
문자열은 내용을, 구조체는 필드를 비교한다.

<!-- grammar-example: {"productions": ["equality-condition", "inequality-condition", "negation-condition"], "success": true, "kinds": ["If", "NotCondition", "BoolExprCondition"], "compile": true, "stdout": "같음\n다름\n다른 형식이 아님\npng\n보이지 않음\n"} -->
```hmje
함수 앱시작은
    상수 횟수는 3이다.
    상수 형식은 "png"이다.
    상수 보임은 거짓이다.
    만약 횟수가 3이면
        "같음"을 출력한다.
    만약 횟수가 4가 아니면
        "다름"을 출력한다.
    만약 형식이 "png"가 아니면
        "다른 형식"을 출력한다.
    아니면
        "다른 형식이 아님"을 출력한다.
    만약 형식이 "jpg"이면
        "jpg"를 출력한다.
    그렇지 않고 형식이 "png"이면
        "png"를 출력한다.
    만약 보임이 아니면
        "보이지 않음"을 출력한다.
```

### 조건 7. `existence-condition`

```ebnf
existence-condition = operator-expression, subject-particle, ( "있으" | "없으" ) ;
membership-condition = operator-expression, "에", operator-expression, subject-particle, ( "있으" | "없으" ) ;
```

`X가 있으면`은 선택값에 값이 있는지, `X가 없으면`은 없는지를 묻는다. 필드 접근
(`사람.이름이 없으면`)도 받는다. 이름에 대한 `있으면`의 블록 안에서는 `X`가 꺼낸 값으로
좁혀진다(`language.md`의 「Optional」). `A에 B가 있으면`은 사전·집합·배열의 포함 검사이고
`없으면`은 그 부정이다.

<!-- grammar-example: {"productions": ["existence-condition", "membership-condition"], "success": true, "kinds": ["If", "OptionalBindCondition", "OptionalHasValueCondition", "NotCondition"], "compile": true, "stdout": "값 있음\n값 없음\n2 있음\n9 없음\n"} -->
```hmje
함수 앱시작은
    상수 값은 7이고, 정수?이다.
    상수 없음값은 없음이고, 정수?이다.
    상수 숫자들은 [1, 2, 3]이다.
    만약 값이 있으면
        "값 있음"을 출력한다.
    만약 없음값이 없으면
        "값 없음"을 출력한다.
    만약 숫자들에 2가 있으면
        "2 있음"을 출력한다.
    만약 숫자들에 9가 없으면
        "9 없음"을 출력한다.
```

### 조건 8. `emptiness-condition`

```ebnf
emptiness-condition = operator-expression, subject-particle, ( "비었으" | "비어있지 않으" ) ;
string-containment-condition = operator-expression, "에", operator-expression, subject-particle, "포함되어 있으" ;
containment-condition = operator-expression, subject-particle, operator-expression, object-particle,
                        ( "포함하" | "포함하지 않으" ) ;
affix-condition = operator-expression, subject-particle, operator-expression, ( "로" | "으로" ),
                  ( "시작하" | "끝나" ) ;
```

문자열·배열이 비었는지, 문자열에 부분 문자열이 들었는지, 배열이 값을 포함하는지,
문자열이 접두·접미로 시작하거나 끝나는지 묻는다. 부정 어미는 `비어있지 않으면`·
`포함하지 않으면`이다. 앞쪽 식은 연산자 층이다.

<!-- grammar-example: {"productions": ["emptiness-condition", "string-containment-condition", "containment-condition", "affix-condition"], "success": true, "kinds": ["If", "NotCondition", "BoolExprCondition", "CallExpr"], "compile": true, "stdout": "안 비었다\n가로 시작\n다로 끝\n나 포함\n포함한다\n포함하지 않는다\n"} -->
```hmje
함수 앱시작은
    상수 이름은 "가나다"이다.
    상수 숫자들은 [1, 2, 3]이다.
    만약 이름이 비었으면
        "비었다"를 출력한다.
    만약 이름이 비어있지 않으면
        "안 비었다"를 출력한다.
    만약 이름이 "가"로 시작하면
        "가로 시작"을 출력한다.
    만약 이름이 "다"로 끝나면
        "다로 끝"을 출력한다.
    만약 이름에 "나"가 포함되어 있으면
        "나 포함"을 출력한다.
    만약 숫자들이 2를 포함하면
        "포함한다"를 출력한다.
    만약 숫자들이 9를 포함하지 않으면
        "포함하지 않는다"를 출력한다.
```

### 조건 9. `deprecated-equality-condition`

```ebnf
deprecated-equality-condition = operator-expression, subject-particle, operator-expression, ( "와" | "과" ), ( "같으" | "다르" )
                              | operator-expression, ( "와" | "과" ), operator-expression, subject-particle, ( "같으" | "다르" ) ;
```

`A가 B와 같으면`·`A와 B가 다르면` 꼴은 폐기 예정이다. 뜻 그대로 컴파일되지만 `A가 B이면`을
권하는 경고를 낸다. 이 절의 다른 꼴에는 경고가 없다.

<!-- grammar-example: {"productions": ["deprecated-equality-condition"], "success": true, "kinds": ["If", "BoolExprCondition", "NotCondition"], "compile": true, "stdout": "같다\n다르다\n"} -->
```hmje
함수 앱시작은
    상수 가는 3이다.
    상수 나는 3이다.
    상수 다는 4이다.
    만약 가가 나와 같으면
        "같다"를 출력한다.
    만약 가와 다가 다르면
        "다르다"를 출력한다.
```

<!-- grammar-example: {"production": "condition", "success": false, "kinds": [], "error": "조건식을 해석할 수 없습니다"} -->
```hmje
함수 앱시작은
    만약 1 +이면
        반환한다.
```

### 조건 10. `loop-condition`

```ebnf
loop-condition = loop-order-condition | loop-existence-condition | loop-negation | loop-state ;
loop-existence-condition = operator-expression, subject-particle, ( "있을" | "없을" ) ;
loop-order-condition = phrase-expression, subject-particle, operator-expression, "보다",
                       ( "클" | "작을" | "크거나 같을" | "작거나 같을" ) ;
loop-negation = condition-chain, subject-particle, "아닐" ;
loop-state = condition-chain, "일" | condition-chain ;
```

반복 머리 `…동안`의 조건이다. `동안`은 별도 토큰이어야 하고, 앞이 `condition`과 같되 어미가
관형형이다. `이면`은 `일`로, `크면`·`작으면`·`크거나 같으면`·`작거나 같으면`은 `클`·`작을`·
`크거나 같을`·`작거나 같을`로 바뀐다. 숫자나 기호 뒤에서는 서술격 `일`이 떨어진 토큰이어도
받는다(`i < 10일 동안`). `loop-negation`은 연결어와 달리 앞 조건 **전체**를 부정한다.
`있으면`·`없으면`은 `있을`·`없을`로 바뀌며 선택값 존재 검사 의미를 유지한다.
앞 조각들의 연결어와 서술 줄기는 `condition`과 같다.

<!-- grammar-example: {"productions": ["loop-condition", "loop-order-condition", "loop-negation", "loop-state"], "success": true, "kinds": ["While", "CompareCondition", "NotCondition", "LogicalCondition"], "compile": true, "stdout": "3\n5\n3\n3\n3\n3\n"} -->
```hmje
구조체 몸의
    변수 숨은 정수이다.

함수 앱시작은
    변수 번은 0이다.
    번 < 3일 동안
        번은 번 + 1이다.
    번을 출력한다.
    번이 5보다 작을 동안
        번은 번 + 1이다.
    번을 출력한다.
    번이 3보다 클 동안
        번은 번 - 1이다.
    번을 출력한다.
    번이 4보다 크거나 같을 동안
        번은 번 - 1이다.
    번이 3이 아닐 동안
        번은 번 - 1이다.
    번을 출력한다.
    변수 것은 몸(숨: 0)이다.
    것의 숨이 3보다 작을 동안
        것.숨은 것.숨 + 1이다.
    것.숨을 출력한다.
    번이 2이고 것의 숨이 3일 동안
        번은 번 + 1이다.
    번을 출력한다.
```

### 파이프라인 1. `pipeline-definition`

```ebnf
pipeline-definition = ( "상수" | "변수" ), name, topic-particle, pipeline-body ;
pipeline-body = map-pipeline | filter-pipeline | sort-pipeline | block-pipeline ;
map-pipeline = operator-expression, "의", "각", name, object-particle, operator-expression,
               ( "로" | "으로" ), ( "바꾼" | "변환한" ), "것이다", stop ;
filter-pipeline = operator-expression, "중", filter-test, "인", "것들이다", stop ;
filter-test = condition-chain | name ;
sort-pipeline = operator-expression, object-particle, [ name, ( "로" | "으로" ) ],
                [ "오름차순" | "내림차순" ], "정렬한", "것이다", stop ;
block-pipeline = pipeline-head, newline, indent, pipeline-sentence, newline, dedent ;
pipeline-head = operator-expression, "의",
                ( "각", name, ( "에 대해" | "마다" ) | name, ( "와" | "과" ), name, "에 대해" ) ;
pipeline-sentence = condition-chain, object-particle, "만족하는", "것들이다"
                  | operator-expression, object-particle, "값으로", "하는", "것들이다"
                  | operator-expression, ( "로" | "으로" ), [ "오름차순" | "내림차순" ], "정렬한", "것이다"
                  | condition-chain, object-particle, "만족하도록", "정렬한", "것이다" ;
```

배열을 거르거나(`것들이다`), 바꾸거나, 정렬해 새 배열 값을 정의하는 문장이다. 문장 우선순위
11번이 이 꼴을 가장 먼저 알아본다. 정의 이름 뒤에서는 한 줄 꼴(`map-pipeline`·
`filter-pipeline`·`sort-pipeline`)과 블록 꼴이 갈린다. 줄 끝이 `…것이다`·`…것들이다`이면
한 줄 꼴, 머리가 `…에 대해`·`…마다`로 끝나면 블록 꼴이다. 블록은 문장 하나여야 한다.
짧은 거르기의 `filter-test`는 `항목.필드 > 100`처럼 항목 이름으로 시작하는 조건이거나,
항목 하나를 받는 조건 함수의 이름이다. 정렬 기준 `name`은 원소의 필드 이름이다. 블록
꼴에서 `각 값`의 `값`처럼 머리에 적은 이름이 본문에서 항목을 가리키고, 비교 블록의
`파일1과 파일2`는 두 원소다. 정렬은 안정 정렬이다.

<!-- grammar-example: {"productions": ["pipeline-definition", "pipeline-body", "map-pipeline", "filter-pipeline", "filter-test", "sort-pipeline"], "success": true, "kinds": ["MapDefine", "FilterDefine", "SortDefine"], "compile": true, "stdout": "1\n1\n4\n3\n3\n나\n"} -->
```hmje
구조체 파일정보의
    상수 이름은 문자열이고,
    상수 크기는 정수이다.

함수 큰가는 (파일: 파일정보)를 받아
    파일.크기 > 100을 반환한다.

함수 앱시작은
    상수 숫자들은 [3, 1, 2]이다.
    상수 파일들은 [파일정보(이름: "가", 크기: 50), 파일정보(이름: "나", 크기: 200)]이다.
    상수 큰파일들은 파일들 중 파일.크기 > 100인 것들이다.
    큰파일들.길이를 출력한다.
    상수 조건파일들은 파일들 중 큰가인 것들이다.
    조건파일들.길이를 출력한다.
    상수 한칸씩은 숫자들의 각 값을 값 + 1로 바꾼 것이다.
    한칸씩[0]을 출력한다.
    상수 역순은 숫자들을 내림차순 정렬한 것이다.
    역순[0]을 출력한다.
    상수 정렬은 숫자들을 정렬한 것이다.
    정렬[2]를 출력한다.
    상수 크기순은 파일들을 크기로 내림차순 정렬한 것이다.
    크기순[0].이름을 출력한다.
```

<!-- grammar-example: {"productions": ["block-pipeline", "pipeline-head", "pipeline-sentence"], "success": true, "kinds": ["FilterDefine", "MapDefine", "SortDefine"], "compile": true, "stdout": "2\n6\n나\n나\n"} -->
```hmje
구조체 파일정보의
    상수 이름은 문자열이고,
    상수 크기는 정수이다.

함수 앱시작은
    상수 숫자들은 [3, 1, 2]이다.
    상수 파일들은 [파일정보(이름: "가", 크기: 50), 파일정보(이름: "나", 크기: 200)]이다.
    상수 큰숫자들은 숫자들의 각 값에 대해
        값 > 1을 만족하는 것들이다.
    큰숫자들.길이를 출력한다.
    상수 두배숫자들은 숫자들의 각 값마다
        값 * 2를 값으로 하는 것들이다.
    두배숫자들[0]을 출력한다.
    상수 큰순은 파일들의 각 파일에 대해
        파일.크기로 내림차순 정렬한 것이다.
    큰순[0].이름을 출력한다.
    상수 직접정렬은 파일들의 파일1과 파일2에 대해
        파일1.크기 > 파일2.크기를 만족하도록 정렬한 것이다.
    직접정렬[0].이름을 출력한다.
```

### 베타 2 파서 회귀 예제

`번째`는 변수 이름과 무관하게 1부터 세며, 순회 위치는 `목록[위치]`로 접근한다.
비교 연산자는 한 번만 쓰고 여러 비교는 `그리고`로 연결한다. 조건문은 `면`/`이면` 어미가 필수다.
집합 타입이 붙은 배열 리터럴은 빈 집합을 만든 뒤 원소를 넣는 사슬로 읽는다.
숫자 뒤의 마침표는 다음 문자가 숫자일 때만 소수점이다. `3.`은 정수와 문장 마침표다.

<!-- grammar-example: {"productions": ["array-literal"], "success": true, "kinds": ["Define"], "compile": true, "stdout": "2\n4\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [1, 2,]이다.
    목록[1]을 출력한다.
    상수 겹목록은 [[3,], [4,],]이고, 정수의 배열의 배열이다.
    겹목록[1][0]을 출력한다.
```

<!-- grammar-example: {"productions": ["ordinal-access"], "success": true, "kinds": ["IndexAccessExpr"], "compile": true, "stdout": "20\n20\n20\n30\n30\n20\n10\n20\n30\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [10, 20, 30]이다.
    변수 위치는 2이다.
    상수 자리는 2이다.
    목록의 위치번째 값을 출력한다.
    목록의 자리번째 값을 출력한다.
    목록의 (위치)번째 값을 출력한다.
    위치는 3이다.
    목록의 위치번째 값을 출력한다.
    변수 가변목록은 [10, 20, 30]이고, 정수의 배열이다.
    가변목록의 위치번째 값을 출력한다.
    위치는 2이다.
    가변목록의 위치번째 값을 출력한다.
    가변목록의 각 항목과 위치에 대해
        가변목록[위치]를 출력한다.
```

<!-- grammar-example: {"productions": ["dictionary-lookup"], "success": true, "kinds": ["CallExpr"], "compile": true, "stdout": "7\n7\n9\n"} -->
```hmje
함수 앱시작은
    변수 표는 ["가": 7]이고, 문자열로 정수를 찾는 사전이다.
    상수 키는 "가"이다.
    상수 값은 표에서 키의 값이다.
    값!를 출력한다.
    (표에서 "가"의 값)!를 출력한다.
    위험 작업은
        변수 원본은 9이고, 정수이다.
        상수 포인터는 원본의 주소이다.
        상수 읽은값은 포인터에서 정수 값이다.
        읽은값을 출력한다.
```

오류 타입이 여럿 섞인 작업은 `실패하면`을 타입별로 나눈다(`typed-failure`). 맨 `실패하면`은 나머지 전부를 받으며 `실패코드`만 쓸 수 있다.

<!-- grammar-example: {"productions": ["typed-failure"], "success": true, "kinds": ["TryBlock", "If", "Define"], "compile": true, "stdout": "파일 없음\n망 끊김\n정리\n나머지 1\n"} -->
```hmje
파일오류의 종류는
    없음과,
    권한없음이다.

망오류의 종류는
    시간초과와,
    끊김이다.

파일오류로 실패할 수 있고 문자열을 반환하는 함수 열기는 (모드: 자연수)를 받아
    만약 모드 == 1이면
        파일오류.없음으로 실패한다.
    "열림"을 문자열로 반환한다.

망오류로 실패할 수 있고 문자열을 반환하는 함수 받기는 (모드: 자연수)를 받아
    만약 모드 == 2이면
        망오류.끊김으로 실패한다.
    만약 모드 == 3이면
        망오류.시간초과로 실패한다.
    "받음"을 문자열로 반환한다.

함수 시험은 (파일모드: 자연수, 망모드: 자연수)를 받아
    시도할 작업은
        상수 문서는 열기(파일모드)이고, 문자열이다.
        상수 응답은 받기(망모드)이고, 문자열이다.
    파일오류로 실패하면
        실패값이 없음인 경우
            "파일 없음"을 출력한다.
        권한없음인 경우
            "권한 없음"을 출력한다.
    망오류로 실패하면
        실패값이 끊김인 경우
            "망 끊김"을 출력한다.
        시간초과인 경우
            "망 시간초과"를 출력한다.
    실패하면
        "나머지 \(실패코드)"를 출력한다.

함수 앱시작은
    시험을 (파일모드: 1, 망모드: 0)으로 실행한다.
    시험을 (파일모드: 0, 망모드: 2)로 실행한다.
    시도할 작업은
        시도할 작업은
            상수 값은 열기(1)이고, 문자열이다.
        끝으로
            "정리"를 출력한다.
    실패하면
        "나머지 \(실패코드)"를 출력한다.
```

사전·집합 순회의 둘째 이름은 사전이면 값이다(`each-statement`). 배열은 둘째 이름이 `위치`다.

<!-- grammar-example: {"productions": ["each-statement"], "success": true, "kinds": ["ForEach"], "compile": true, "stdout": "175\n2\n3\n"} -->
```hmje
함수 앱시작은
    변수 점수표는 ["가람": 90, "나래": 85]이고, 문자열로 자연수를 찾는 사전이다.
    변수 합은 0이고, 자연수이다.
    변수 이름수는 0이고, 자연수이다.
    점수표의 각 이름과 점수에 대해
        합은 합 + 점수이다.
    점수표의 각 이름에 대해
        이름수는 이름수 + 1이다.
    합을 출력한다.
    이름수를 출력한다.
    변수 무리는 ["가", "나", "다"]이고, 문자열의 집합이다.
    변수 개수는 0이고, 자연수이다.
    무리의 각 원소에 대해
        개수는 개수 + 1이다.
    개수를 출력한다.
```

<!-- grammar-example: {"productions": ["order-condition"], "success": true, "kinds": ["CompareCondition", "FieldAccessExpr", "IndexAccessExpr"], "compile": true, "stdout": "작다\n같다\n"} -->
```hmje
구조체 몸의
    변수 숨은 정수이다.

함수 앱시작은
    상수 목록은 [몸(숨: 2)]이다.
    만약 목록[0]의 숨이 3보다 작으면
        "작다"를 출력한다.
    만약 목록[0]의 숨이 2보다 크거나 같으면
        "같다"를 출력한다.
```

<!-- grammar-example: {"productions": ["unary-expression"], "success": true, "kinds": ["UnaryExpr"], "compile": true, "stdout": "거짓\n참\n참\n참\n"} -->
```hmje
함수 앱시작은
    상수 반대는 !참이다.
    반대를 출력한다.
    상수 진실은 !거짓이고, 참거짓이다.
    진실을 출력한다.
    (!반대)를 출력한다.
    (!참 또는 진실)를 출력한다.
```

<!-- grammar-example: {"productions": ["phrase-expression"], "success": true, "kinds": ["FieldAccessExpr"], "compile": true, "stdout": "3\n4\n길다\n작다\n"} -->
```hmje
함수 앱시작은
    상수 목록은 [1, 2, 3]이다.
    상수 길이는 목록.길이이다.
    길이를 출력한다.
    상수 더한길이는 목록.길이 + 1이다.
    더한길이를 출력한다.
    만약 목록.길이 == 3이면
        "길다"를 출력한다.
    만약 목록.길이가 4보다 작으면
        "작다"를 출력한다.
```

<!-- grammar-example: {"productions": ["loop-existence-condition"], "success": true, "kinds": ["While", "OptionalHasValueCondition"], "compile": true, "stdout": "7\n없음\n9\n"} -->
```hmje
함수 앱시작은
    변수 값은 7이고, 정수?이다.
    값이 있을 동안
        값!를 출력한다.
        값은 없음이다.
    값이 없을 동안
        "없음"을 출력한다.
        값은 9이다.
    값!를 출력한다.
```

<!-- grammar-example: {"productions": ["array-literal"], "success": true, "kinds": ["Define"], "compile": true, "stdout": "가\n나\n비었다\n다\n빈상수\n지웠다\n"} -->
```hmje
함수 앱시작은
    변수 무리는 ["가", "나", "가",]이고, 문자열의 집합이다.
    변수 빈무리는 []이고, 문자열의 집합이다.
    상수 고정무리는 ["다"]이고, 문자열의 집합이다.
    상수 빈고정무리는 []이고, 문자열의 집합이다.
    만약 무리에 "가"가 있으면
        "가"를 출력한다.
    만약 무리에 "나"가 있으면
        "나"를 출력한다.
    만약 빈무리에 "가"가 없으면
        "비었다"를 출력한다.
    만약 고정무리에 "다"가 있으면
        "다"를 출력한다.
    만약 빈고정무리에 "다"가 없으면
        "빈상수"를 출력한다.
    무리에서 "가"를 지운다.
    만약 무리에 "가"가 없으면
        "지웠다"를 출력한다.
```

<!-- grammar-example: {"production": "condition", "success": false, "kinds": [], "error": "조건문에는 면/이면 어미가 필요합니다"} -->
```hmje
함수 앱시작은
    상수 횟수는 3이다.
    만약 횟수 == 3.
        횟수를 출력한다.
```

<!-- grammar-example: {"production": "condition", "success": false, "kinds": [], "error": "조건문에는 면/이면 어미가 필요합니다"} -->
```hmje
함수 앱시작은
    상수 값은 7이고, 정수?이다.
    만약 값이 있
        "오독"을 출력한다.
```

<!-- grammar-example: {"production": "comparison-expression", "success": false, "kinds": [], "error": "비교 연산자를 연속해서 쓸 수 없습니다"} -->
```hmje
함수 앱시작은
    상수 가는 1이다.
    상수 나는 2이다.
    상수 다는 3이다.
    상수 값은 가 == 나 == 다이다.
```


<!-- grammar-example: {"productions": ["literal", "float"], "success": true, "kinds": ["IntLiteral", "FloatLiteral"], "compile": true, "stdout": "정수\n1\n3.25\n"} -->
```hmje
함수 앱시작은
    상수 수는 3.
    만약 수 == 3이면.
        "정수"를 출력한다.
    (수 & 1)를 출력한다.
    상수 소수는 3.25이다.
    소수를 출력한다.
```

조건 어미는 선언된 식별자의 끝 글자를 포함하지 않는다. `면`·`이면`·`이고`·
`이다`·`으로`·`에서`로 끝나는 이름도 값 자리에서는 이름 전체를 먼저 맞춘다.

<!-- grammar-example: {"production": "condition", "success": true, "kinds": ["If", "NameExpr"], "compile": true, "stdout": "이름보존\n필드보존\n"} -->
```hmje
구조체 글꼴검사의
    변수 기본글꼴면은 참거짓이다.

함수 앱시작은
    상수 기본글꼴은 거짓이다.
    상수 기본글꼴면은 참이다.
    만약 기본글꼴면이면
        "이름보존"를 출력한다.
    상수 항목은 글꼴검사(기본글꼴면: 참)이다.
    만약 항목.기본글꼴면이면
        "필드보존"를 출력한다.
```

## 호환성 조건과 검증

이 EBNF는 문장·선언의 구조와 디스패처의 진입 계약을 나타냅니다. 구현은 일부
기존 구문에서 마지막 구두 토큰의 본문보다 토큰 개수·동사 위치를 검사하고,
범위 파서가 조사·`이다`·구두점을 제거하기도 합니다. EBNF를 새로운 엄격한
검증기로 사용하면 이러한 기존 허용 범위와 진단이 달라질 수 있습니다.
문법의 외부 생산 규칙과 각 함수의 가드·범위 소비 검사를 함께 적용해야 합니다.

### 실패 가능한 함수값 타입

실패 효과는 매개·반환 타입과 함께 정확히 일치해야 한다. 실패 가능/불가 사이의 대입은 양방향 모두 거절한다.
함수값 호출도 처리 영역이나 실패 가능한 함수를 요구한다. 제네릭에 저장하거나 캡처해도 같은 규칙이다.

<!-- grammar-example: {"production":"function-value-type","compile":true,"stdout":"5\n"} -->
```hmje
실패할 수 있고 자연수를 반환하는 함수 읽기는 (값: 자연수)를 받아
    값 + 1을 자연수로 반환한다.
함수 앱시작은
    상수 작업은 읽기이고, 자연수를 받아 실패할 수 있고 자연수를 반환하는 함수이다.
    시도할 작업은
        작업(4)을 출력한다.
    실패하면
        실패코드를 출력한다.
```

<!-- grammar-example: {"production":"function-value-type","compile":true,"stdout":"7\n잡힘\n"} -->
```hmje
파일오류의 종류는
    막힘이다.
파일오류로 실패할 수 있는 함수 알리기는 (값: 자연수)를 받아
    만약 값 == 0이면
        파일오류.막힘으로 실패한다.
    값을 출력한다.
함수 앱시작은
    상수 작업은 알리기이고, 자연수를 받아 파일오류로 실패할 수 있는 함수이다.
    시도할 작업은
        작업을 (값: 7)로 실행한다.
        작업을 (값: 0)로 실행한다.
    파일오류로 실패하면
        "잡힘"을 출력한다.
```
