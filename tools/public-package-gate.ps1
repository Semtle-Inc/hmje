param([Parameter(Mandatory=$true)][string]$Directory)
$ErrorActionPreference = 'Stop'
foreach ($notice in @('LICENSE','LICENSE-RUNTIME','THIRD_PARTY_NOTICES.md','UNICODE-LICENSE.txt','SQLITE-NOTICE.txt')) {
    if (!(Test-Path -LiteralPath (Join-Path $Directory $notice) -PathType Leaf)) { throw "공개 패키지 고지 누락: $notice" }
}
foreach ($file in Get-ChildItem -LiteralPath $Directory -Recurse -Force) {
    if ($file.Name -match '(?i)figma|^evidence$|^tests$') { throw "공개 패키지 금지 파일: $($file.FullName)" }
    if (!$file.PSIsContainer) {
        $text = [Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes($file.FullName))
        if ($text -match '/Users/|git[.]semtle[.]net|"fileKey"\s*:\s*"[^"\x00-\x1f]+"') { throw "공개 패키지 금지 문자열: $($file.FullName)" }
    }
}
Write-Output 'public-package-gate: ok'
