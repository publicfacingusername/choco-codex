$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.173.0/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = 'CA2AD541683B3743E62BC3FB8B4D226BB4B88B555314E902A9851B45DD5FCAF7'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.173.0/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = '5B9F4BD998AA1E88C8DD5FAE2EC4F07C5AB9037F32C9E91861E9A1BB06AF7233'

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















































































































