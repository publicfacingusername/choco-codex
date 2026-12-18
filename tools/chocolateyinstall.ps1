$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.179.0/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = 'A6820F2E507DA17CA63F7D27B0AB1DAE8481895F99F8F3192924C6C0FDDD2213'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.179.0/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = '324271BADD93DFEEC8E27ADF65F393E9D8A9B8DEF4BC6FFACFAE9635F81DC10C'

$arch = [System.Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString()
switch ($arch) {
  'Arm64' {
    $url = $urlArm64
    $checksum = $checksumArm64
  }
  default {
    $url = $urlX64
    $checksum = $checksumX64
  }
}

Get-ChocolateyWebFile -PackageName $env:ChocolateyPackageName `
  -FileFullPath $exePath `
  -Url $url `
  -Checksum $checksum `
  -ChecksumType 'sha256'

Install-BinFile -Name 'codex' -Path $exePath






















































































































