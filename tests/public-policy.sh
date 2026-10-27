#!/bin/sh
# Source-package boundary: validate the public layout before invoking HMJE.
set -eu
ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
[ "$(cat "$ROOT/tools/platform-libraries.defaults")" = "$(printf 'profile=public\nbase_url=')" ]
[ ! -e "$ROOT/platform-libraries.internal.lock" ]
[ ! -d "$ROOT/library/Internal" ]
[ ! -d "$ROOT/bootstrap" ]
work=$(mktemp -d "${TMPDIR:-/tmp}/hmje-source-policy.XXXXXXXX")
trap 'rm -rf "$work"' EXIT
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM
awk '$1 !~ /^#/ && NF { print $1 "\t" $3 "\t" $2 "\t" $4 }' "$ROOT/platform-libraries.lock" > "$work/expected"
awk '$1 !~ /^#/ && NF { print }' "$ROOT/libraries/index.tsv" > "$work/actual"
cmp "$work/expected" "$work/actual"
[ "$(wc -l < "$work/actual" | tr -d ' ')" = 10 ]
while read -r name commit repository path; do
    case "$name" in ''|'#'*) continue ;; esac
    [ "${#commit}" = 40 ]
    case "$commit" in *[!0-9a-f]*) exit 1 ;; esac
    [ -f "$ROOT/libraries/$name/Project.hmjep" ]
    [ -d "$ROOT/libraries/$name/Sources" ]
done < "$ROOT/libraries/index.tsv"
for notice in LICENSE LICENSE-RUNTIME THIRD_PARTY_NOTICES.md UNICODE-LICENSE.txt SQLITE-NOTICE.txt IDE-ASSETS-NOTICE.md; do
    [ -s "$ROOT/$notice" ]
done
printf 'PASS public source policy: public defaults, local libraries, matching pins, notices, excluded private payloads\n'
