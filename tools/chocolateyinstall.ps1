$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.178.0/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = '6EEC5FE53D543A96E588E4C21810824B31154770DEA9DAC1AD2C1D9C8A177C42'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.178.0/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = 'E24B00BD63472FBE8FCA688D9EBCED45D3D08716631D16164E7B5B5413927F37'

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





















































































































