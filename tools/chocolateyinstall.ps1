$ErrorActionPreference = 'Stop'

$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
$exePath = Join-Path $toolsDir 'codex.exe'

$urlX64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.3/codex-x86_64-pc-windows-msvc.exe'
$checksumX64 = '93964F27DBF1E66E88ABB933A8DC31E8E8985228ED3A12D001EDFF8753D082C2'
$urlArm64 = 'https://github.com/openai/codex/releases/download/rust-v0.177.3/codex-aarch64-pc-windows-msvc.exe'
$checksumArm64 = '6C349112A1C3E95CABAEA1114CB4EF64B9D300A140CF57CCBBC332EBC3A9BD2B'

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



















































































































