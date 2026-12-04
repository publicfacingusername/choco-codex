$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.174.0/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = '943AD74573CE3D54E8D052600CE1A43E2AEEBA8B9622743915EC4505C94409C4'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.174.0/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = 'C04346A227C6331CE94F60BB1F446D689C985CC0D9E5DA217015311DF6529415'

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
















































































































