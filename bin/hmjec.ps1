$CommandArguments = [string[]]$args

$ErrorActionPreference = 'Stop'
# 한글 안내가 IDE 파이프와 비한국어 Windows 콘솔에서도 깨지지 않게 출력은 UTF-8(BOM 없음)로 한다.
try { [Console]::OutputEncoding = New-Object Text.UTF8Encoding $false } catch { }
# clang·MSVC·Windows SDK 찾기와 환경 점검(설치 스크립트와 공유): hmje-prereq.ps1
$prerequisiteScript = Join-Path $PSScriptRoot 'hmje-prereq.ps1'
if (Test-Path -LiteralPath $prerequisiteScript -PathType Leaf) { . $prerequisiteScript }
function Fail([string]$Message) { throw $Message }
function NativePath([string]$Value) {
    return [IO.Path]::GetFullPath($Value).Replace('\', '/')
}
# Windows PowerShell 5.1의 New-Item·Test-Path·Remove-Item은 260자(폴더는 248자)를 넘는 경로에서
# "경로의 일부를 찾을 수 없습니다"로 실패하거나 거짓을 돌려준다(LongPathsEnabled 정책이 꺼진 기본값).
# 깊은 체크아웃의 --cache-dir·출력·작업 폴더는 그 한도를 넘으므로 .NET에 \\?\ 확장 경로로 넘긴다.
function ExtendedPath([string]$Value, [switch]$Always) {
    $full = [IO.Path]::GetFullPath($Value).Replace('/', '\')
    if ((!$Always -and $full.Length -lt 248) -or $full.StartsWith('\\?\') -or $full.StartsWith('\\.\')) { return $full }
    if ($full.StartsWith('\\')) { return '\\?\UNC\' + $full.Substring(2) }
    return '\\?\' + $full
}
function EnsureDirectory([string]$Value) { [void][IO.Directory]::CreateDirectory((ExtendedPath $Value)) }
function FileExists([string]$Value) { return [IO.File]::Exists((ExtendedPath $Value)) }
function RunNative([string]$Program, [string[]]$NativeArguments) {
    & $Program @NativeArguments
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
}
function NeedValue([int]$Index, [string]$Option) {
    if ($Index + 1 -ge $CommandArguments.Count -or !$CommandArguments[$Index + 1]) {
        Fail "${Option}에는 값이 필요합니다"
    }
    return $CommandArguments[$Index + 1]
}

try {
    $root = NativePath (Join-Path $PSScriptRoot '..')
    $bin = if ($env:HMJE_TOOL_BIN) { NativePath $env:HMJE_TOOL_BIN } else { "$root/libexec/bin" }
    $frontend = if ($env:HMJE_FRONTEND) { NativePath $env:HMJE_FRONTEND } else { "$bin/frontend.exe" }
    $backend = if ($env:HMJE_BACKEND) { NativePath $env:HMJE_BACKEND } else { "$bin/backend.exe" }
    $product = if ($env:HMJE_COORDINATOR) { NativePath $env:HMJE_COORDINATOR } else { "$bin/product-coordinator.exe" }
    $projectCoordinator = if ($env:HMJE_PROJECT_COORDINATOR) { NativePath $env:HMJE_PROJECT_COORDINATOR } else { "$bin/project-coordinator.exe" }
    $self = NativePath (Join-Path $PSScriptRoot 'hmjec.exe')
    $cacheBase = if ($env:HMJE_CACHE_HOME) { NativePath $env:HMJE_CACHE_HOME } elseif ($env:LOCALAPPDATA) {
        NativePath (Join-Path $env:LOCALAPPDATA 'hmje')
    } else { Fail 'LOCALAPPDATA 또는 HMJE_CACHE_HOME 환경변수가 필요합니다' }
    $cache = if ($env:HMJE_CACHE_ROOT) { NativePath (Split-Path -Parent $env:HMJE_CACHE_ROOT) } else { "$cacheBase/v1" }
    if ($CommandArguments.Count -eq 0) { Fail '사용법: hmjec --project ROOT --artifact NAME --target windows-exe -o OUTPUT (hmjec --help)' }
    if ($CommandArguments[0] -eq 'cache') {
        if ($CommandArguments.Count -lt 2 -or $CommandArguments[1] -ne 'prune') {
            Fail '사용법: hmjec cache prune [--max-gib N] [--min-age-hours N]'
        }
        # Unset limits follow the shared policy (HMJE_CACHE_* variables, see hmje-cache.ps1).
        $pruneArguments = @{ Root = $cache }
        for ($index = 2; $index -lt $CommandArguments.Count; $index++) {
            switch ($CommandArguments[$index]) {
                '--max-gib' { $pruneArguments.MaxGiB = [long](NeedValue $index '--max-gib'); $index++; break }
                '--min-age-hours' { $pruneArguments.MinAgeMinutes = 60 * [long](NeedValue $index '--min-age-hours'); $index++; break }
                '--min-age-minutes' { $pruneArguments.MinAgeMinutes = [long](NeedValue $index '--min-age-minutes'); $index++; break }
                default { Fail "알 수 없는 cache prune 옵션입니다: $($CommandArguments[$index])" }
            }
        }
        & (Join-Path $PSScriptRoot 'hmje-cache.ps1') @pruneArguments
        exit 0
    }
    if ($CommandArguments[0] -eq '--help' -or $CommandArguments[0] -eq '-h') {
        Write-Output '사용법: hmjec --project ROOT --artifact NAME --target windows-exe -o OUTPUT [--cache-dir DIR] [--jobs N]'
        Write-Output '       hmjec --target windows-exe|windows-llvm-ir|android-llvm-ir|android-exe|android-apk SOURCE -o OUTPUT [--target-arch aarch64|x86_64]'
        Write-Output '       hmjec --platform-libraries   (함께 설치된 플랫폼 라이브러리와 고정 커밋을 보여 줍니다. 프로젝트 빌드에는 --verbose를 줄 수 있습니다)'
        Write-Output '       --sanitize=address: Windows에서 지원하지 않습니다'
        Write-Output '       -g 또는 --profile development: HMJE 원문 DWARF, O0 (Windows: lld 링크)'
        Write-Output '       hmjec --환경점검             (clang·MSVC·Windows SDK 설치 상태를 한국어로 알려 줍니다. --doctor도 같습니다)'
        exit 0
    }
    if ($CommandArguments[0] -eq '--doctor' -or $CommandArguments[0] -eq [regex]::Unescape('--\uD658\uACBD\uC810\uAC80')) {
        if (!(Get-Command Invoke-HmjeDoctor -ErrorAction SilentlyContinue)) { Fail 'hmje-prereq.ps1이 hmjec.ps1 옆에 없습니다. 툴체인을 다시 설치하세요' }
        $doctorArch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x86_64' }
        Invoke-HmjeDoctor $doctorArch
        exit $global:HmjeDoctorExit
    }
    if ($CommandArguments[0] -eq '--platform-libraries' -or
        $CommandArguments[0] -eq [regex]::Unescape('--\uD50C\uB7AB\uD3FC\uB77C\uC774\uBE0C\uB7EC\uB9AC')) {
        if ($CommandArguments.Count -ne 1) { Fail "사용법: hmjec $($CommandArguments[0])" }
        RunNative $projectCoordinator @('--platform-libraries', $self)
        exit 0
    }
    if ($CommandArguments[0] -eq '--warm-platform-libraries' -or
        $CommandArguments[0] -eq [regex]::Unescape('--\uD50C\uB7AB\uD3FC\uB77C\uC774\uBE0C\uB7EC\uB9AC\uC608\uC5F4')) {
        if ($CommandArguments.Count -ne 1) { Fail "사용법: hmjec $($CommandArguments[0])" }
        $warm = NativePath (Join-Path ([IO.Path]::GetTempPath()) ('hmje-platform-warm-' + [guid]::NewGuid().ToString('N')))
        try {
            $projects = & $projectCoordinator '--platform-warm-project' $self $warm
            if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }
            $artifactName = [regex]::Unescape('\uC608\uC5F4')
            $failed = $false
            foreach ($project in @($projects | Where-Object { $_ })) {
                # Windows PowerShell 5.1 turns redirected native stderr (clang warnings) into
                # error records; under 'Stop' the first warning would abort the warm-up.
                # Compile the common UI/base/std shapes through the native link so their
                # content-keyed COFF partitions and runtime objects are reusable by new
                # projects. The HMJE coordinator selects IR-only warm-up for the
                # all-libraries shape, which can include foreign native dependencies.
                $warmPhase = Get-Content -LiteralPath "$project/warm-target" -Raw
                $warmTarget = "windows-$warmPhase"
                $warmOutput = if ($warmTarget -eq 'windows-exe') { "$project/warm.exe" } else { "$project/warm.ll" }
                $ErrorActionPreference = 'Continue'
                & $self --project $project --artifact $artifactName --target $warmTarget -o $warmOutput *> "$project.log"
                $warmCode = $LASTEXITCODE
                $ErrorActionPreference = 'Stop'
                if ($warmCode -ne 0) {
                    Get-Content -LiteralPath "$project.log" -Tail 20 | ForEach-Object { [Console]::Error.WriteLine($_) }
                    $failed = $true
                }
            }
            if ($failed) { Fail '플랫폼 라이브러리 예열에 실패했습니다. 나머지는 첫 빌드가 캐시를 채웁니다' }
            Write-Output "플랫폼 라이브러리 캐시 예열 완료: $cache"
        } finally {
            if ($env:HMJE_KEEP_TEMP -eq '1') {
                [Console]::Error.WriteLine("HMJE_KEEP_TEMP=1: $warm")
            } else {
                Remove-Item -LiteralPath $warm -Recurse -Force -ErrorAction SilentlyContinue
            }
        }
        exit 0
    }
    if ($CommandArguments[0] -eq '--version') {
        $revision = Join-Path $root 'SOURCE-REVISION'
        if (Test-Path -LiteralPath $revision) { Write-Output "hmjec native $((Get-Content -LiteralPath $revision -TotalCount 1))" }
        else { Write-Output 'hmjec native development' }
        $platformIndex = Join-Path $root 'platform-libraries/index.tsv'
        if (Test-Path -LiteralPath $platformIndex) {
            $count = @(Get-Content -LiteralPath $platformIndex | Where-Object { $_ -and !$_.StartsWith('#') }).Count
            Write-Output "플랫폼 라이브러리 ${count}개 + 툴체인 library (hmjec --platform-libraries)"
        }
        exit 0
    }
    $projectMode = $false
    $target = ''; $source = ''; $output = ''; $projectRoot = ''; $artifact = ''
    $moduleMap = ''; $nativePlan = ''; $libraryRoot = "$root/library"
    $targetArch = ''; $noCache = $false; $measure = $false; $dumpDeps = $false
    $buildProfile = ''
    $compilerToolBuild = $false
    $defines = @(); $jobs = ''; $extra = @(); $cacheExplicit = $false; $cacheGc = $false
    $cacheOffFlag = [regex]::Unescape('--\uCE90\uC2DC\uB044\uAE30')
    $cacheGcFlag = [regex]::Unescape('--\uCE90\uC2DC\uC815\uB9AC')
    $measureFlag = [regex]::Unescape('--\uACC4\uCE21')
    $verboseFlag = [regex]::Unescape('--\uC790\uC138\uD788')
    for ($i = 0; $i -lt $CommandArguments.Count; $i++) {
        $arg = $CommandArguments[$i]
        if ($arg -eq $cacheOffFlag) { $noCache = $true; continue }
        if ($arg -eq $cacheGcFlag) { $cacheGc = $true; continue }
        if ($arg -eq $measureFlag) { $measure = $true; continue }
        if ($arg -eq $verboseFlag -or $arg -eq '--verbose' -or $arg -eq '-v') { $env:HMJE_PROJECT_VERBOSE = '1'; continue }
        switch ($arg) {
            '-g' { $buildProfile = 'development'; break }
            { $_ -ceq '--sanitize=address' } { Fail '--sanitize=address는 Windows에서 지원하지 않습니다'; break }
            { $_ -ceq '--sanitize' -or $_ -clike '--sanitize=*' } { Fail '--sanitize의 지원 값은 address입니다(--sanitize=address)'; break }
            '--profile' { $buildProfile = NeedValue $i $arg; if ($buildProfile -notin @('development', 'release')) { Fail '--profile에는 development 또는 release가 필요합니다' }; $i++; break }
            { $_ -in '--dependency-warnings', '--의존경고보기' } { $env:HMJE_DEPENDENCY_WARNINGS = '1'; break }
            '--diagnostics-format' { $format = NeedValue $i $arg; if ($format -ne 'json') { Fail '--diagnostics-format에는 json이 필요합니다' }; $env:HMJE_DIAGNOSTICS_FORMAT = $format; $i++; break }
            '--check' { $env:HMJE_CHECK_ONLY = '1'; break }
            '--overlay-file' { $env:HMJE_OVERLAY_PATH = NativePath (NeedValue $i $arg); $i++; $env:HMJE_OVERLAY_FILE = NativePath (NeedValue $i $arg); if (!(Test-Path -LiteralPath $env:HMJE_OVERLAY_FILE)) { Fail '버퍼 파일을 찾을 수 없습니다' }; $i++; break }
            '--project' { $projectMode = $true; $projectRoot = NeedValue $i $arg; $i++; break }
            '--artifact' { $artifact = NeedValue $i $arg; $i++; break }
            '--target' { $target = NeedValue $i $arg; $i++; break }
            '-o' { $output = NeedValue $i $arg; $i++; break }
            '--output' { $output = NeedValue $i $arg; $i++; break }
            '--cache-dir' { $cache = NativePath (NeedValue $i $arg); $cacheExplicit = $true; $i++; break }
            '--cache-root' { $cache = NativePath (NeedValue $i $arg); $cacheExplicit = $true; $i++; break }
            '--module-map' { $moduleMap = NativePath (NeedValue $i $arg); $i++; break }
            '--native-plan' { $nativePlan = NativePath (NeedValue $i $arg); $i++; break }
            '--library-root' { $libraryRoot = NativePath (NeedValue $i $arg); $i++; break }
            '--android-min-sdk' { $env:HMJE_ANDROID_MIN_SDK = NeedValue $i $arg; $i++; break }
            '--target-arch' { $targetArch = NeedValue $i $arg; $i++; break }
            '--platform' {
                $platform = NeedValue $i $arg
                if ($platform -notin @('windows', 'Windows')) { Fail "지원하지 않는 Windows 호스트 플랫폼입니다: $platform" }
                $i++; break
            }
            '--jobs' { $jobs = NeedValue $i $arg; $i++; break }
            '-j' { $jobs = NeedValue $i $arg; $i++; break }
            '--define' { $defines += (NeedValue $i $arg); $i++; break }
            '--no-cache' { $noCache = $true; break }
            '--cache-gc' { $cacheGc = $true; break }
            '--trusted-compiler-build' { $compilerToolBuild = $true; break }
            '--dump-deps' { $dumpDeps = $true; break }
            '--llvm-ir' { $extra += @($arg, (NativePath (NeedValue $i $arg))); $i++; break }
            '--os-root' { $extra += @($arg, (NativePath (NeedValue $i $arg))); $i++; break }
            '--ui-root' { $env:HMJE_UI_ROOT = NativePath (NeedValue $i $arg); $i++; break }
            default {
                if ($arg.StartsWith('--')) { Fail "Windows hmjec가 지원하지 않는 옵션입니다: $arg (hmjec --help)" }
                if ($source) { Fail '소스 파일은 하나만 지정할 수 있습니다' }
                $source = $arg
            }
        }
    }
    if (!$target -or !$output) { Fail '--target과 -o가 필요합니다' }
    # 개발 프로필은 모든 HMJE 함수에 프레임 포인터를 둔다(compiler/docs/debug-info.md).
    # HMJE_FRAME_POINTERS를 직접 준 값(0 포함)이 이긴다. 출시 프로필은 바꾸지 않는다.
    # 검사는 코드를 만들지 않으므로 켜지 않는다(사전 게시 요약의 의미 옵션이 프로필로 갈리지 않게).
    if ($buildProfile -eq 'development' -and $env:HMJE_CHECK_ONLY -ne '1' -and -not (Test-Path Env:HMJE_FRAME_POINTERS)) { $env:HMJE_FRAME_POINTERS = '1' }
    if ($target -notin @('windows-exe', 'windows-llvm-ir', 'android-llvm-ir', 'android-exe', 'android-apk')) { Fail "Windows에서 지원하지 않는 타깃입니다: $target (hmjec --help)" }
    if ($targetArch -and $targetArch -notin @('aarch64', 'x86_64', 'arm64')) { Fail "지원하지 않는 아키텍처입니다: $targetArch (aarch64 또는 x86_64)" }
    if ($targetArch -eq 'arm64') { $targetArch = 'aarch64' }
    $android = $target.StartsWith('android-')
    if ($android -and !$targetArch) { $targetArch = 'aarch64' }
    if (!$targetArch) { $targetArch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x86_64' } }
    if ($jobs) {
        if ($jobs -notmatch '^[0-9]+$' -or [int]$jobs -lt 1 -or [int]$jobs -gt 64) { Fail '--jobs는 1부터 64까지의 정수여야 합니다' }
        $env:HMJE_JOBS = $jobs
    }
    $platform = 'windows'
    if ($android) {
        $platform = 'android'
        $minimum = if ($env:HMJE_ANDROID_MIN_SDK) { $env:HMJE_ANDROID_MIN_SDK } else { '33' }
        if ($minimum -notmatch '^[0-9]+$' -or [int]$minimum -lt 21) { Fail 'Android 64비트는 API 21 이상이 필요합니다' }
        $env:HMJE_ANDROID_MIN_SDK = $minimum
        $env:HMJE_ANDROID_ARCH = $targetArch
        $triple = "$targetArch-linux-android$minimum"
        $clang = 'clang.exe'
    } else {
        $triple = "$targetArch-pc-windows-msvc"
        if ($env:HMJE_WINDOWS_TRIPLE -and $env:HMJE_WINDOWS_TRIPLE -ne $triple) { Fail '대상 아키텍처가 HMJE_WINDOWS_TRIPLE과 맞지 않습니다' }
        $env:HMJE_WINDOWS_TRIPLE = $triple
        $env:HMJE_WINDOWS_LINK_MODE = 'local'
        # 사전 점검: clang(환경변수 → PATH → Program Files → 레지스트리), 링크하는 빌드는 MSVC와 Windows SDK도.
        # 빠졌으면 컴파일러가 ICE로 바꿔 삼키기 전에 설치 명령과 함께 한국어로 알린다.
        if (!(Get-Command Test-HmjePrerequisites -ErrorAction SilentlyContinue)) { Fail 'hmje-prereq.ps1이 hmjec.ps1 옆에 없습니다. 툴체인을 다시 설치하세요' }
        $prerequisites = Test-HmjePrerequisites $targetArch ($target -eq 'windows-exe')
        if ($prerequisites.Missing.Count -gt 0) {
            [Console]::Error.WriteLine('hmjec: 오류: 빌드에 필요한 도구가 없습니다.')
            foreach ($line in (Format-HmjePrerequisiteReport $prerequisites)) { [Console]::Error.WriteLine($line) }
            [Console]::Error.WriteLine('  설치 상태 전체는 `hmjec --환경점검`으로 볼 수 있습니다. 설치한 뒤 새 터미널에서 다시 시도하세요.')
            exit 2
        }
        $clang = NativePath $prerequisites.Clang
        # PATH 밖에서 찾은 clang은 다음 실행부터 바로 쓰도록 HMJE_WINDOWS_CLANG에 기억한다.
        [void](Save-HmjeClangLocation $clang)
        $env:HMJE_WINDOWS_CLANG = $clang
        if (!$env:HMJE_WINDOWS_IR_CC) { $env:HMJE_WINDOWS_IR_CC = $clang }
        if ($env:HMJE_WINDOWS_IR_CC -eq 'guest') { Fail '독립 실행형 Windows 설치에서는 guest IR 컴파일러를 쓸 수 없습니다' }
    }
    $output = NativePath $output
    $outputParent = Split-Path -Parent $output
    EnsureDirectory $outputParent
    EnsureDirectory $cache
    if ($cacheExplicit -or !$env:HMJE_PARSE_CACHE) { $env:HMJE_PARSE_CACHE = "$cache/parse" }
    $env:HMJE_CACHE_ROOT = "$cache/products"
    $env:HMJE_COMPILER_HOST_FILES = if ($compilerToolBuild) { '1' } else { '' }
    EnsureDirectory $env:HMJE_PARSE_CACHE
    EnsureDirectory $env:HMJE_CACHE_ROOT
    if (!$noCache -and $env:HMJE_CACHE_GC -ne 'off' -and (!$cacheExplicit -or $cacheGc)) {
        & (Join-Path $PSScriptRoot 'hmje-cache.ps1') $cache -Automatic
    }
    if ($projectMode) {
        if (!$projectRoot -or !$artifact -or $source) { Fail '프로젝트 모드에는 --project ROOT와 --artifact NAME이 필요합니다' }
        $projectRoot = NativePath $projectRoot
        if ((Split-Path -Leaf $projectRoot) -eq 'Project.hmjep') { $projectRoot = NativePath (Split-Path -Parent $projectRoot) }
        if (!$env:HMJE_HOST_SUPPORT -and ($compilerToolBuild -or $projectRoot -eq (NativePath "$root/compiler"))) {
            $compilerSupport = "$projectRoot/runtime/host_support_windows.c"
            if (!(Test-Path -LiteralPath $compilerSupport -PathType Leaf)) { Fail '컴파일러 프로젝트에 호스트 지원 파일(host_support_windows.c)이 없습니다' }
            $env:HMJE_HOST_SUPPORT = $compilerSupport
        }
        if (!(FileExists "$projectRoot/Project.hmjep")) { Fail 'Project.hmjep 파일이 없습니다' }
        $scratch = NativePath (Join-Path $cache ("invocation.$PID.$([guid]::NewGuid().ToString('N'))"))
        EnsureDirectory $scratch
        $env:HMJE_PROJECT_SCRATCH = $scratch
        $env:HMJE_PROJECT_SOURCE_ID = "$projectRoot|$artifact|$target|$targetArch"
        $env:HMJE_PROJECT_SOURCE_PATH = "$scratch/entry.hmje"
        try {
            $call = @($self, $projectRoot, $artifact, $target, $output, $cache, $(if ($android) { 'Android' } else { 'Windows' }))
            if ($noCache) { $call += $cacheOffFlag }
            if ($dumpDeps) { $call += '--dump-deps' }
            if ($measure) { $call += $measureFlag }
            if ($defines.Count) { $call += @('--define', ($defines -join "`n")) }
            if ($targetArch) { $call += @('--target-arch', $targetArch) }
            if ($compilerToolBuild) { $call += '--trusted-compiler-build' }
            if ($buildProfile) { $call += @('--profile', $buildProfile) }
            $call += $extra
            RunNative $projectCoordinator $call
            if (!$dumpDeps -and $env:HMJE_CHECK_ONLY -ne '1' -and !(FileExists $output)) { Fail "컴파일러가 성공했다고 했지만 출력 파일이 없습니다: $output" }
        } finally {
            if ($env:HMJE_KEEP_TEMP -eq '1') {
                [Console]::Error.WriteLine("HMJE_KEEP_TEMP=1: $scratch")
            } else {
                # 짧은 작업 폴더 안에도 260자를 넘는 파일이 생기므로 지울 때는 늘 확장 경로로 걷는다.
                try { [IO.Directory]::Delete((ExtendedPath $scratch -Always), $true) } catch { }
            }
        }
    } else {
        if (!$source) { Fail '소스 파일이 필요합니다' }
        $source = NativePath $source
        if (!(FileExists $source)) { Fail "소스 파일이 없습니다: $source" }
        $env:HMJE_BUILD_HOST_ARCH = $targetArch
        $kind = if ($target -eq 'windows-exe') { 'windows-exe' } elseif ($target -eq 'android-llvm-ir') { 'android-llvm' } elseif ($android) { $target } else { 'llvm' }
        $base = "$root/compiler/Sources/" + [regex]::Unescape('\uC900\uBE44') + '/' + [regex]::Unescape('\uAE30\uBCF8\uB3D9\uC801\uBC30\uC5F4') + '.hmje'
        $hostSupport = if ($env:HMJE_HOST_SUPPORT) { $env:HMJE_HOST_SUPPORT } else { "$root/compiler/runtime/host_app_windows.c" }
        foreach ($required in @($frontend, $backend, $product, $base, $hostSupport)) {
            if (!(FileExists $required)) { Fail "설치된 컴파일러 파일이 없습니다: $required (툴체인을 다시 설치하세요)" }
        }
        $call = @($frontend, $backend, $source, $libraryRoot, $platform, $base,
                  $env:HMJE_CACHE_ROOT, $output, $triple, $kind, $root, $hostSupport,
                  $targetArch, $clang)
        if ($moduleMap) { $call += @('--module-map', $moduleMap) }
        if ($nativePlan) { $call += @('--native-plan', $nativePlan) }
        if ($noCache) { $call += $cacheOffFlag }
        if ($measure) { $call += $measureFlag }
        if ($dumpDeps) { $call += '--dump-deps' }
        if ($buildProfile) { $call += @('--profile', $buildProfile) }
        $call += $extra
        RunNative $product $call
        if (!$dumpDeps -and $env:HMJE_CHECK_ONLY -ne '1' -and !(FileExists $output)) { Fail "컴파일러가 성공했다고 했지만 출력 파일이 없습니다: $output" }
    }
} catch {
    [Console]::Error.WriteLine("hmjec: 오류: $($_.Exception.Message)")
    exit 2
}
