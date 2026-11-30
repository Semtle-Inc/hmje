# Windows 빌드 사전 요구(LLVM clang, Visual Studio Build Tools의 C++ 도구, Windows SDK)를 찾는다.
# hmjec.ps1(빌드 직전)과 설치 스크립트 install.ps1이 점 불러오기(dot-source)로 함께 쓴다.
# 이 파일은 한글을 담고 있어 UTF-8 BOM으로 저장해야 Windows PowerShell 5.1이 바로 읽는다.
#
#   Find-HmjeClang                  clang.exe 경로(없으면 $null). HMJE_WINDOWS_CLANG → PATH → Program Files →
#                                   레지스트리 → winget 사용자 설치 → Visual Studio 번들 clang 순서.
#   Find-HmjeVisualStudio $Arch     C++ 도구가 있는 Visual Studio/Build Tools 설치 경로(vswhere).
#   Find-HmjeWindowsSdk $Arch       Windows Kits 10의 SDK 버전(헤더 um\windows.h + 라이브러리 um\<arch>\kernel32.lib).
#   Find-HmjeEnvironmentSdk         INCLUDE·LIB 환경 변수가 C 런타임과 SDK를 모두 가리키면 위 둘 대신 그것을 쓴다.
#   Test-HmjePrerequisites $Arch    위 셋을 한꺼번에 보고 빠진 것의 목록(이름, 해결 명령)을 돌려준다.
#   Format-HmjePrerequisiteReport   빠진 것을 한국어 안내(정확한 설치 명령 포함) 줄들로 만든다.
#   Invoke-HmjeDoctor $Arch         hmjec --환경점검. 출력만 하고 종료 코드는 $global:HmjeDoctorExit에 둔다.
#
# $Arch는 'aarch64' 또는 'x86_64'(대상 아키텍처). 모든 검사는 읽기만 한다.

function Get-HmjeRegistryValue([string]$Path, [string]$Name) {
    try {
        $item = Get-ItemProperty -LiteralPath $Path -ErrorAction Stop
        if ($Name) { return $item.$Name } else { return $item.'(default)' }
    } catch { return $null }
}

function Get-HmjeVswhere {
    foreach ($root in @(${env:ProgramFiles(x86)}, $env:ProgramFiles)) {
        if (!$root) { continue }
        $candidate = Join-Path $root 'Microsoft Visual Studio\Installer\vswhere.exe'
        if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
    }
    return $null
}

function Find-HmjeVisualStudio([string]$Arch) {
    $vswhere = Get-HmjeVswhere
    if (!$vswhere) { return $null }
    $component = if ($Arch -eq 'aarch64') { 'Microsoft.VisualStudio.Component.VC.Tools.ARM64' } else { 'Microsoft.VisualStudio.Component.VC.Tools.x86.x64' }
    $path = & $vswhere -latest -products * -requires $component -property installationPath 2>$null
    if ($path) { return ([string]@($path)[0]) }
    return $null
}

function Find-HmjeWindowsSdk([string]$Arch) {
    $libArch = if ($Arch -eq 'aarch64') { 'arm64' } else { 'x64' }
    $roots = @()
    $registered = Get-HmjeRegistryValue 'HKLM:\SOFTWARE\Microsoft\Windows Kits\Installed Roots' 'KitsRoot10'
    if (!$registered) { $registered = Get-HmjeRegistryValue 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows Kits\Installed Roots' 'KitsRoot10' }
    if ($registered) { $roots += $registered }
    foreach ($base in @(${env:ProgramFiles(x86)}, $env:ProgramFiles)) {
        if ($base) { $roots += (Join-Path $base 'Windows Kits\10') }
    }
    foreach ($root in ($roots | Select-Object -Unique)) {
        $include = Join-Path $root 'Include'
        if (!(Test-Path -LiteralPath $include -PathType Container)) { continue }
        $versions = Get-ChildItem -LiteralPath $include -Directory -ErrorAction SilentlyContinue |
            Where-Object { $_.Name -match '^\d+\.\d+\.\d+\.\d+$' } |
            Sort-Object { [version]$_.Name } -Descending
        foreach ($version in $versions) {
            if ((Test-Path -LiteralPath (Join-Path $version.FullName 'um\windows.h') -PathType Leaf) -and
                (Test-Path -LiteralPath (Join-Path $root "Lib\$($version.Name)\um\$libArch\kernel32.lib") -PathType Leaf)) {
                return $version.Name
            }
        }
    }
    return $null
}

# INCLUDE·LIB가 주어지면 그걸 쓴다: 두 환경 변수가 C 런타임(vcruntime.h·libcmt.lib)과 Windows SDK
# (windows.h·kernel32.lib)를 모두 가리키면 Visual Studio·Windows Kits 탐지 대신 그 경로를 쓴다.
# clang은 INCLUDE를, lld-link는 LIB를 직접 읽는다(xwin 사본이나 개발자 명령 창의 환경).
function Find-HmjeEnvironmentSdk {
    if (!$env:INCLUDE -or !$env:LIB) { return $null }
    $includes = @($env:INCLUDE -split ';' | Where-Object { $_ })
    $libraries = @($env:LIB -split ';' | Where-Object { $_ })
    foreach ($need in @(@{ Dirs = $includes; Name = 'windows.h' }, @{ Dirs = $includes; Name = 'vcruntime.h' },
                        @{ Dirs = $libraries; Name = 'kernel32.lib' }, @{ Dirs = $libraries; Name = 'libcmt.lib' })) {
        $found = $false
        foreach ($directory in $need.Dirs) {
            if (Test-Path -LiteralPath (Join-Path $directory $need.Name) -PathType Leaf) { $found = $true; break }
        }
        if (!$found) { return $null }
    }
    return 'INCLUDE·LIB 환경 변수'
}

function Find-HmjeClang {
    # 이미 알려 준 위치가 살아 있으면 그것이 우선이다.
    if ($env:HMJE_WINDOWS_CLANG -and (Test-Path -LiteralPath $env:HMJE_WINDOWS_CLANG -PathType Leaf)) {
        return [IO.Path]::GetFullPath($env:HMJE_WINDOWS_CLANG)
    }
    $found = Get-Command clang.exe -ErrorAction SilentlyContinue
    if ($found) { return $found.Source }
    $candidates = @()
    foreach ($base in @($env:ProgramFiles, ${env:ProgramFiles(x86)}, 'C:\Program Files')) {
        if ($base) { $candidates += (Join-Path $base 'LLVM\bin\clang.exe') }
    }
    # LLVM 설치 프로그램은 HKLM\SOFTWARE\LLVM\LLVM에 설치 폴더를 적어 둔다.
    foreach ($key in @('HKLM:\SOFTWARE\LLVM\LLVM', 'HKLM:\SOFTWARE\WOW6432Node\LLVM\LLVM', 'HKCU:\SOFTWARE\LLVM\LLVM')) {
        $directory = Get-HmjeRegistryValue $key ''
        if ($directory) { $candidates += (Join-Path $directory 'bin\clang.exe') }
    }
    # winget이 사용자 범위로 풀 때의 위치.
    if ($env:LOCALAPPDATA) {
        $candidates += (Join-Path $env:LOCALAPPDATA 'Programs\LLVM\bin\clang.exe')
    }
    foreach ($candidate in $candidates) {
        if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
    }
    # Build Tools의 'C++ Clang 도구' 구성요소가 두는 clang.
    foreach ($arch in @('aarch64', 'x86_64')) {
        $studio = Find-HmjeVisualStudio $arch
        if ($studio) {
            foreach ($sub in @('VC\Tools\Llvm\ARM64\bin\clang.exe', 'VC\Tools\Llvm\x64\bin\clang.exe', 'VC\Tools\Llvm\bin\clang.exe')) {
                $candidate = Join-Path $studio $sub
                if (Test-Path -LiteralPath $candidate -PathType Leaf) { return $candidate }
            }
        }
    }
    return $null
}

# 빠진 것: 이름, 이유, 해결 명령을 가진 객체의 배열. NeedLink가 거짓이면 clang만 본다(IR만 만드는 빌드).
function Test-HmjePrerequisites([string]$Arch, [bool]$NeedLink = $true) {
    if (!$Arch) { $Arch = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { 'aarch64' } else { 'x86_64' } }
    $missing = @()
    $clang = Find-HmjeClang
    if (!$clang) {
        $missing += [pscustomobject]@{
            Name = 'LLVM clang.exe'
            Reason = '코드를 네이티브로 컴파일하고 링크하는 데 쓰입니다.'
            Fix = 'winget install LLVM.LLVM   (설치가 끝나면 새 터미널을 열거나 이 창을 닫고 다시 실행하세요)'
        }
    }
    $studio = $null
    $sdk = $null
    if ($NeedLink) {
        $environmentSdk = Find-HmjeEnvironmentSdk
        $studio = if ($environmentSdk) { $environmentSdk } else { Find-HmjeVisualStudio $Arch }
        if (!$studio) {
            $workload = 'winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --add Microsoft.VisualStudio.Workload.VCTools --includeRecommended"'
            if ($Arch -eq 'aarch64') {
                $workload = 'winget install Microsoft.VisualStudio.2022.BuildTools --override "--quiet --add Microsoft.VisualStudio.Workload.VCTools --add Microsoft.VisualStudio.Component.VC.Tools.ARM64 --includeRecommended"'
            }
            $missing += [pscustomobject]@{
                Name = 'Visual Studio Build Tools의 C++ 도구(MSVC)'
                Reason = '최종 링크에 필요한 링커와 C 런타임 라이브러리를 제공합니다.'
                Fix = $workload
            }
        }
        $sdk = if ($environmentSdk) { $environmentSdk } else { Find-HmjeWindowsSdk $Arch }
        if (!$sdk) {
            $missing += [pscustomobject]@{
                Name = 'Windows SDK(Windows Kits 10)'
                Reason = 'Windows 헤더와 kernel32.lib 같은 시스템 라이브러리를 제공합니다.'
                Fix = 'Visual Studio Installer에서 "Windows 11 SDK" 구성요소를 추가하세요(위 Build Tools 명령의 --includeRecommended에도 포함됩니다)'
            }
        }
    }
    return [pscustomobject]@{ Clang = $clang; VisualStudio = $studio; Sdk = $sdk; Arch = $Arch; Missing = $missing }
}

# clang이 PATH 밖에서 발견되면 HMJE_WINDOWS_CLANG(사용자 환경변수)에 기억해 다음 실행부터 바로 쓴다.
function Save-HmjeClangLocation([string]$Clang) {
    if (!$Clang) { return $false }
    if ($env:HMJE_WINDOWS_CLANG -and ([IO.Path]::GetFullPath($env:HMJE_WINDOWS_CLANG) -eq [IO.Path]::GetFullPath($Clang))) { return $false }
    $onPath = Get-Command clang.exe -ErrorAction SilentlyContinue
    # hmjec.ps1은 슬래시로 바꾼 경로(NativePath)를 넘기므로 문자열이 아니라 정규화한 경로로 견준다. 그러지 않으면
    # PATH에 있는 clang도 "PATH 밖"으로 보여 첫 빌드마다 사용자 환경변수(HMJE_WINDOWS_CLANG)를 쓴다.
    if ($onPath -and ([IO.Path]::GetFullPath($onPath.Source) -eq [IO.Path]::GetFullPath($Clang))) { return $false }
    $env:HMJE_WINDOWS_CLANG = $Clang
    try { [Environment]::SetEnvironmentVariable('HMJE_WINDOWS_CLANG', $Clang, 'User') } catch { return $false }
    return $true
}

function Format-HmjePrerequisiteReport($Result) {
    $lines = @()
    foreach ($item in $Result.Missing) {
        $lines += "  - $($item.Name): $($item.Reason)"
        $lines += "      해결: $($item.Fix)"
    }
    return $lines
}

# hmjec --환경점검: 현재 상태를 한 줄씩 보여 준다. 빠진 필수 항목이 있으면 $global:HmjeDoctorExit = 1.
# (함수가 값을 돌려주면 Write-Output 줄과 섞이므로 종료 코드는 전역 변수로 건넨다.)
function Invoke-HmjeDoctor([string]$Arch) {
    $global:HmjeDoctorExit = 0
    $result = Test-HmjePrerequisites $Arch $true
    Write-Output "훈민정음 빌드 환경 점검 (Windows $($result.Arch))"
    if ($result.Clang) { Write-Output "  [통과] clang.exe: $($result.Clang)" }
    else { Write-Output '  [없음] clang.exe — winget install LLVM.LLVM' }
    if ($result.VisualStudio) { Write-Output "  [통과] C++ 도구(MSVC): $($result.VisualStudio)" }
    else { Write-Output '  [없음] Visual Studio Build Tools의 C++ 도구(MSVC)' }
    if ($result.Sdk) { Write-Output "  [통과] Windows SDK: $($result.Sdk)" }
    else { Write-Output '  [없음] Windows SDK(Windows Kits 10)' }
    if ($result.Missing.Count -gt 0) {
        foreach ($line in (Format-HmjePrerequisiteReport $result)) { Write-Output $line }
        Write-Output '필수 항목이 빠져 있습니다. 위 해결 명령으로 설치한 뒤 새 터미널에서 다시 실행하세요.'
        $global:HmjeDoctorExit = 1
        return
    }
    Write-Output '필수 항목은 모두 갖춰져 있습니다.'
}
