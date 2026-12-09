$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.175.0/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = '69D0B85808AAC67E80670AC1EF90F608957F8FB0460ECBB3C88C16D100C39403'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.175.0/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = 'DB572C5DC7F3A45E53C6DB7A88EABFDE4190CA8AF586E03E89AD99C484C5AFA2'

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

















































































































