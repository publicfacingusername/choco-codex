$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.1/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = 'AB1015A9CA50A0CB7CBC97A80B7D4F8F91472A5F9D66C44DB25EB357B9D56F50'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.1/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = 'C8D12126F2F04F57329CBF48334F5CAE304D6BE8593180930D11DFE671B8CD3E'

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


















































































































