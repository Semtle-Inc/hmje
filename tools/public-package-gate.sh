#!/bin/sh
# 공개 패키지의 최종 디렉터리를 검사한다. 바이너리도 검사하며 수정하지 않는다.
set -eu
root=${1:?usage: public-package-gate.sh DIRECTORY}
[ -d "$root" ] || exit 2
notice_root=${2:-$root}
for notice in LICENSE LICENSE-RUNTIME THIRD_PARTY_NOTICES.md UNICODE-LICENSE.txt SQLITE-NOTICE.txt; do
    [ -s "$notice_root/$notice" ] || { echo "공개 패키지 고지 누락: $notice" >&2; exit 1; }
done
bad=$(find "$root" \( -iname '*figma*' -o -name evidence -o -name tests \) -print)
[ -z "$bad" ] || { printf '공개 패키지 금지 파일:\n%s\n' "$bad" >&2; exit 1; }
# -a로 Mach-O/PE/ELF의 문자열과 JSON·스크립트를 모두 검사한다.
if LC_ALL=C grep -arlE '/Users/|git[.]semtle[.]net|"fileKey"[[:space:]]*:[[:space:]]*"[^"[:cntrl:]]+"' "$root"; then
    echo '공개 패키지에 개발자 경로 또는 사내 자산이 남았습니다' >&2
    exit 1
fi
printf 'public-package-gate: ok (%s)\n' "$root"
