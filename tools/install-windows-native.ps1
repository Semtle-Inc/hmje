param(
    # Versioned installation prefix. Default: %LOCALAPPDATA%\hmje\toolchains\<source revision>.
    [string]$Prefix,
    [Parameter(Mandatory = $true)][string]$NativeBinDirectory,
    # Do not make this version the per-user default (hmje-activate.ps1).
    [switch]$NoActivate,
    # Activate without adding %LOCALAPPDATA%\hmje\bin to the user PATH.
    [switch]$NoPath
)

$ErrorActionPreference = 'Stop'

# Windows PowerShell 5.1 cmdlets stop at MAX_PATH (260) unless the machine enables long
# paths; vendored platform libraries go deeper (Android maven trees) under a long
# %LOCALAPPDATA%. robocopy and `rd \\?\` handle long paths without that setting.
function CopyTree([string]$From, [string]$To, [string[]]$ExcludeDirectories = @()) {
    $From = $From.Replace('/', '\'); $To = $To.Replace('/', '\')
    $robocopyArguments = @($From, $To, '/E', '/COPY:DAT', '/DCOPY:T', '/R:1', '/W:1', '/NFL', '/NDL', '/NJH', '/NJS', '/NP')
    # 경로 길이를 줄이려고 설치본에 필요 없는 폴더(시험 등)는 이름으로 뺀다.
    if ($ExcludeDirectories.Count) { $robocopyArguments += @('/XD') + $ExcludeDirectories }
    & robocopy.exe @robocopyArguments | Out-Null
    if ($LASTEXITCODE -ge 8) { throw "복사에 실패했습니다($LASTEXITCODE): $From -> $To" }
    $global:LASTEXITCODE = 0
}
function RemoveTree([string]$Path) {
    $Path = [IO.Path]::GetFullPath($Path).Replace('/', '\')
    if (Test-Path -LiteralPath $Path) {
        & cmd.exe /d /c "attrib -r `"\\?\$Path\*`" /s /d >nul 2>&1 & rd /s /q `"\\?\$Path`""
        if (Test-Path -LiteralPath $Path) { throw "폴더를 지우지 못했습니다: $Path" }
    }
}
$source = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$native = [IO.Path]::GetFullPath($NativeBinDirectory)
$required = @('frontend.exe', 'backend.exe', 'product-coordinator.exe',
              'project-coordinator.exe', 'hmjec.exe')
foreach ($file in $required) {
    if (!(Test-Path -LiteralPath (Join-Path $native $file) -PathType Leaf)) {
        throw "네이티브 실행 파일이 없습니다: $file"
    }
}
$revisionFile = Join-Path $source 'SOURCE-REVISION'
$revisionText = if (Test-Path -LiteralPath $revisionFile) {
    (Get-Content -LiteralPath $revisionFile -TotalCount 1).Trim()
} else {
    # git이 없거나 저장소가 아니면(공유 폴더의 워크트리 등) 'source'로 둔다. Windows PowerShell 5.1은
    # $ErrorActionPreference='Stop'에서 네이티브 stderr를 2>$null로 돌려도 종료 오류로 올리므로 잠시 푼다.
    $described = $null
    $savedPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try { $described = & git -C $source describe --always --dirty 2>$null } catch { $described = $null } finally { $ErrorActionPreference = $savedPreference }
    if ($LASTEXITCODE -eq 0 -and $described) { "$described".Trim() } else { 'source' }
}
if (!$Prefix) {
    if (!$env:LOCALAPPDATA) { throw 'LOCALAPPDATA 환경변수가 없습니다. -Prefix로 설치 위치를 지정하세요' }
    $Prefix = Join-Path $env:LOCALAPPDATA "hmje\toolchains\$revisionText"
}
$prefixPath = [IO.Path]::GetFullPath($Prefix)
$parent = Split-Path -Parent $prefixPath
if (!$parent -or $parent -eq $prefixPath) { throw '루트가 아닌 설치 위치(-Prefix)를 고르세요' }
$activate = Join-Path $source 'tools/windows/hmje-activate.ps1'
if (Test-Path -LiteralPath $prefixPath) {
    # Re-running the same install (same native binaries) only re-activates it.
    $existing = Join-Path $prefixPath 'lib/hmje/NATIVE-SHA256'
    $same = Test-Path -LiteralPath $existing
    if ($same) {
        $expected = foreach ($file in $required) {
            '{0}  {1}' -f (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $native $file)).Hash.ToLowerInvariant(), $file
        }
        $same = ((Get-Content -LiteralPath $existing) -join "`n") -eq ($expected -join "`n")
    }
    if (!$same) { throw "설치 위치에 이미 다른 실행 파일의 설치본이 있습니다: $prefixPath" }
    Write-Output "이미 설치돼 있습니다: $prefixPath"
    if (!$NoActivate) {
        & (Join-Path $prefixPath 'lib/hmje/bin/hmje-activate.ps1') -Prefix $prefixPath -NoPath:$NoPath
    }
    exit 0
}
if (!(Test-Path -LiteralPath $parent -PathType Container)) {
    New-Item -ItemType Directory -Force -Path $parent | Out-Null
}
$staging = Join-Path $parent ('.i' + [guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $staging | Out-Null
try {
    $payload = Join-Path $staging 'lib/hmje'
    New-Item -ItemType Directory -Force -Path (Join-Path $payload 'bin') | Out-Null
    New-Item -ItemType Directory -Force -Path (Join-Path $payload 'libexec/bin') | Out-Null
    New-Item -ItemType Directory -Force -Path (Join-Path $payload 'compiler/Sources') | Out-Null
    Copy-Item -LiteralPath (Join-Path $source 'bin/hmjec.ps1') -Destination (Join-Path $payload 'bin/hmjec.ps1')
    Copy-Item -LiteralPath (Join-Path $source 'bin/hmje-cache.ps1') -Destination (Join-Path $payload 'bin/hmje-cache.ps1')
    # clang·MSVC·Windows SDK 사전 점검(hmjec.ps1과 설치 스크립트가 함께 쓴다).
    Copy-Item -LiteralPath (Join-Path $source 'bin/hmje-prereq.ps1') -Destination (Join-Path $payload 'bin/hmje-prereq.ps1')
    Copy-Item -LiteralPath $activate -Destination (Join-Path $payload 'bin/hmje-activate.ps1')
    foreach ($file in $required) {
        $destination = if ($file -eq 'hmjec.exe') { Join-Path $payload 'bin/hmjec.exe' }
                       else { Join-Path $payload "libexec/bin/$file" }
        Copy-Item -LiteralPath (Join-Path $native $file) -Destination $destination
    }
    CopyTree (Join-Path $source 'library') (Join-Path $payload 'library')
    # platforms\tests는 개발용 시험이라 설치본에 싣지 않는다(ZIP 경로 길이 260자 한도를 아끼고 크기도 줄인다).
    CopyTree (Join-Path $source 'platforms') (Join-Path $payload 'platforms') @('tests')
    foreach ($notice in @('LICENSE', 'LICENSE-RUNTIME', 'UNICODE-LICENSE.txt', 'THIRD_PARTY_NOTICES.md', 'SOURCES.md')) {
        $noticePath = Join-Path $source $notice
        if (Test-Path -LiteralPath $noticePath -PathType Leaf) {
            Copy-Item -LiteralPath $noticePath -Destination (Join-Path $payload $notice)
        }
    }
    # Platform libraries pinned by platform-libraries.lock ship with this toolchain.
    # build-windows-native.ps1 vendors them next to the binaries; otherwise vendor now.
    $vendored = Join-Path $native 'platform-libraries'
    if (Test-Path -LiteralPath (Join-Path $vendored 'index.tsv') -PathType Leaf) {
        CopyTree $vendored (Join-Path $payload 'platform-libraries')
    } else {
        & (Join-Path $source 'tools/vendor-platform-libraries.ps1') -OutputDirectory $payload | Out-Null
    }
    $indexLines = Get-Content -LiteralPath (Join-Path $payload 'platform-libraries/index.tsv') -Encoding UTF8
    if ($indexLines -contains "# profile`tpublic") {
        Copy-Item -LiteralPath (Join-Path $source 'SQLITE-NOTICE.txt') -Destination $payload
        Remove-Item -LiteralPath (Join-Path $payload 'library/Internal') -Recurse -Force -ErrorAction SilentlyContinue
    }
    Copy-Item -LiteralPath (Join-Path $source 'platform-libraries.lock') -Destination (Join-Path $payload 'platform-libraries.lock')
    # Internal installs (index.tsv `# profile<TAB>internal`, HMJE_PLATFORM_PROFILE=internal) also record the private lock (docs/platform-libraries.md, public/internal profiles).
    $internalLock = Join-Path $source 'platform-libraries.internal.lock'
    if (($indexLines -contains "# profile`tinternal") -and (Test-Path -LiteralPath $internalLock -PathType Leaf)) {
        Copy-Item -LiteralPath $internalLock -Destination (Join-Path $payload 'platform-libraries.internal.lock')
    }
    # Compiler documentation of this exact version, internal profile only (same as the internal tools/install-native.sh).
    if ($indexLines -contains "# profile`tinternal") {
        New-Item -ItemType Directory -Force -Path (Join-Path $payload 'docs') | Out-Null
        CopyTree (Join-Path $source 'compiler/docs') (Join-Path $payload 'docs/compiler')
        Get-ChildItem -LiteralPath (Join-Path $payload 'docs/compiler') -Recurse -Force -Directory |
            Where-Object { $_.Name -eq 'evidence' -or $_.Name -like '*-evidence' } |
            Sort-Object { $_.FullName.Length } -Descending |
            ForEach-Object { if (Test-Path -LiteralPath $_.FullName) { Remove-Item -LiteralPath $_.FullName -Recurse -Force } }
        Get-ChildItem -LiteralPath (Join-Path $payload 'docs/compiler') -Recurse -Force -File -Filter '*-evidence*.json' |
            Remove-Item -Force
        Copy-Item -LiteralPath (Join-Path $source 'tools/installed-docs-README.md') -Destination (Join-Path $payload 'docs/README.md')
    }
    & attrib.exe +r "\\?\$($payload.Replace('/', '\'))\platform-libraries\*" /s | Out-Null
    CopyTree (Join-Path $source 'compiler/runtime') (Join-Path $payload 'compiler/runtime')
    $prepare = [regex]::Unescape('\uC900\uBE44')
    $baseArray = [regex]::Unescape('\uAE30\uBCF8\uB3D9\uC801\uBC30\uC5F4') + '.hmje'
    New-Item -ItemType Directory -Force -Path (Join-Path $payload "compiler/Sources/$prepare") | Out-Null
    Copy-Item -LiteralPath (Join-Path $source "compiler/Sources/$prepare/$baseArray") `
              -Destination (Join-Path $payload "compiler/Sources/$prepare/$baseArray")
    $revisionText | Set-Content -LiteralPath (Join-Path $payload 'SOURCE-REVISION') -Encoding Ascii
    # 판 변경 기록 틀(tools/write-changes.sh와 같은 꼴): HMJE_CHANGES_FILE이 있으면 본문으로 싣는다.
    $revisionLine = ([string]$revisionText -split "`n")[0].Trim()
    $changesProfile = if ($indexLines -contains "# profile`tpublic") { 'public' } elseif ($indexLines -contains "# profile`tinternal") { 'internal' } else { 'unknown' }
    $changes = @("# 변경 기록 — hmjec native $revisionLine ($changesProfile)", '', '이 판이 싣는 플랫폼 라이브러리(이름, 커밋):', '')
    foreach ($row in $indexLines) {
        if ($row -and !$row.StartsWith('#')) { $cols = $row -split "`t"; $changes += ('- {0} {1}' -f $cols[0], $cols[1].Substring(0, 8)) }
    }
    $compatibilityFile = Join-Path $source 'tools/compatibility-changes.md'
    $compatibility = @()
    if (Test-Path -LiteralPath $compatibilityFile -PathType Leaf) { $compatibility = @(Get-Content -LiteralPath $compatibilityFile -Encoding UTF8 | Where-Object { $_.StartsWith('- ') }) }
    if ($compatibility.Count -gt 0) { $changes += @('', '## 호환성 변경', ''); $changes += $compatibility }
    $changes += @('', '## 이번 판 커밋', '')
    if ($env:HMJE_CHANGES_FILE) { $changes += Get-Content -LiteralPath $env:HMJE_CHANGES_FILE -Encoding UTF8 }
    elseif ($env:HMJE_CHANGES_SINCE -and $changesProfile -eq 'internal') { $changes += @(& git -C $source log --no-merges --format='- %h %s' "$($env:HMJE_CHANGES_SINCE)..HEAD") }
    else { $changes += '(릴리스 때 채운다. HMJE_CHANGES_SINCE=<이전 판 리비전> 또는 HMJE_CHANGES_FILE=<본문 파일>을 주고 설치한다.)' }
    [IO.File]::WriteAllText((Join-Path $payload 'CHANGES.md'), (($changes -join "`n") + "`n"), (New-Object Text.UTF8Encoding $false))
    $checksums = foreach ($file in $required) {
        $item = if ($file -eq 'hmjec.exe') { Join-Path $payload 'bin/hmjec.exe' }
                else { Join-Path $payload "libexec/bin/$file" }
        '{0}  {1}' -f (Get-FileHash -Algorithm SHA256 -LiteralPath $item).Hash.ToLowerInvariant(), $file
    }
    $checksums | Set-Content -LiteralPath (Join-Path $payload 'NATIVE-SHA256') -Encoding Ascii
    New-Item -ItemType Directory -Force -Path (Join-Path $staging 'bin') | Out-Null
    @('@echo off', '"%~dp0..\lib\hmje\bin\hmjec.exe" %*', 'exit /b %ERRORLEVEL%') |
        Set-Content -LiteralPath (Join-Path $staging 'bin/hmjec.cmd') -Encoding Ascii
    if ($indexLines -contains "# profile`tpublic") {
        & (Join-Path $source 'tools/prepare-public-payload.ps1') -Directory $payload
        & (Join-Path $source 'tools/public-package-gate.ps1') -Directory $payload
    }
    Move-Item -LiteralPath $staging -Destination $prefixPath
    Write-Output "설치했습니다: $prefixPath\bin\hmjec.cmd (Windows 네이티브 툴체인)"
    if (!$NoActivate) {
        & (Join-Path $prefixPath 'lib/hmje/bin/hmje-activate.ps1') -Prefix $prefixPath -NoPath:$NoPath
    }
    # Warm this user's shared cache with every platform library (HMJE_INSTALL_WARM=0 skips).
    # LLVM clang과 MSVC/Windows SDK 라이브러리가 필요하다(빌드와 같은 사전 요구).
    if ($env:HMJE_INSTALL_WARM -ne '0') {
        & (Join-Path $prefixPath 'lib/hmje/bin/hmjec.exe') --warm-platform-libraries
        if ($LASTEXITCODE -ne 0) { Write-Warning '플랫폼 라이브러리 예열에 실패했습니다. 첫 빌드가 캐시를 채웁니다' }
    }
} finally {
    RemoveTree $staging
}
