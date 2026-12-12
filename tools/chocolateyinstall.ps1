$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.4/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = 'A7E945068D6EEE4C2F6FFBAF0E7532FB1F2FBEE787F87C967C0303D81A19B03B'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.4/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = 'C47721F18544B3B6C55F1A8DA2EF9844ED5F7A47CA55882E4E8FB43818E46D43'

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




















































































































