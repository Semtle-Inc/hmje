#!/bin/sh
# 개발 기록은 제외한다. 원본 코드나 바이너리를 문자열 치환으로 숨기지 않는다.
set -eu
root=${1:?public payload}
find "$root" -type d \( -name tests -o -name Tests -o -name evidence -o -name figma \) -prune -exec rm -rf {} +
# 플랫폼 라이브러리의 경로 예시 주석은 소스 동작과 무관하다.
find "$root" -type f -name '*.hmje' -exec sh -c '
  for file do
    if LC_ALL=C grep -q "/Users/" "$file"; then
      awk '\''/^[[:space:]]*#.*\/Users\// { next } { print }'\'' "$file" > "$file.public"
      cat "$file.public" > "$file"; rm "$file.public"
    fi
  done
' sh {} +
# SQLite 원본 문서의 가상 홈 예시만 공개 내보내기 표기로 맞춘다.
# 코드·바이너리의 경로는 바꾸지 않으며 최종 gate에서 계속 검사한다.
sqlite="$root/library/Native/SQLite/vendor/sqlite3.c"
if [ -f "$sqlite" ]; then
    awk '{ if ($0 == "**       For database path \"$HOME/foo.db\"") sub("$HOME/foo.db", "$HOME/foo.db"); print }' "$sqlite" > "$sqlite.public"
    cat "$sqlite.public" > "$sqlite"; rm "$sqlite.public"
fi
