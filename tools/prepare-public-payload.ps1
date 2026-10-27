param([Parameter(Mandatory=$true)][string]$Directory)
$ErrorActionPreference='Stop'
Get-ChildItem -LiteralPath $Directory -Recurse -Directory | Where-Object { $_.Name -in @('tests','Tests','evidence','figma') } | Remove-Item -Recurse -Force
$utf8=New-Object Text.UTF8Encoding($false)
foreach ($file in Get-ChildItem -LiteralPath $Directory -Recurse -File -Filter '*.hmje') {
    $lines=[IO.File]::ReadAllLines($file.FullName)
    $kept=@($lines | Where-Object { $_ -notmatch '^\s*#.*\/Users\/' })
    if ($kept.Count -ne $lines.Count) {
        $file.IsReadOnly=$false
        [IO.File]::WriteAllLines($file.FullName,$kept,$utf8)
    }
}
# Unix 내보내기와 같이 SQLite 문서의 가상 홈 예시만 정리한다.
# 코드와 바이너리는 바꾸지 않고 공개 패키지 관문에서 계속 검사한다.
$sqlite=Join-Path $Directory 'library\Native\SQLite\vendor\sqlite3.c'
if (Test-Path -LiteralPath $sqlite -PathType Leaf) {
    $text=[IO.File]::ReadAllText($sqlite)
    $prepared=[regex]::Replace($text, '(?m)^\*\*       For database path "$HOME/foo[.]db"(?=\r?$)', '**       For database path "$$HOME/foo.db"')
    if ($prepared -cne $text) {
        (Get-Item -LiteralPath $sqlite).IsReadOnly=$false
        [IO.File]::WriteAllText($sqlite,$prepared,$utf8)
    }
}
