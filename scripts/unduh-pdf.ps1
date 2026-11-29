# Mengunduh satu PDF open access ke dalam folder referensi
param(
    [Parameter(Mandatory = $true)][string]$Url,
    [Parameter(Mandatory = $true)][string]$Tujuan
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path $PSScriptRoot -Parent
$ref  = [IO.Path]::GetFullPath((Join-Path $Root 'referensi')) + [IO.Path]::DirectorySeparatorChar

if ([IO.Path]::IsPathRooted($Tujuan)) { $penuh = [IO.Path]::GetFullPath($Tujuan) }
else { $penuh = [IO.Path]::GetFullPath((Join-Path $Root $Tujuan)) }

if ($Url -notmatch '^https?://') { throw 'URL harus http atau https.' }
if (-not $penuh.StartsWith($ref, [StringComparison]::OrdinalIgnoreCase)) { throw 'Tujuan harus di dalam folder referensi.' }
if ([IO.Path]::GetExtension($penuh) -ne '.pdf') { throw 'Tujuan harus berakhiran .pdf' }
if (Test-Path -LiteralPath $penuh) { throw 'File sudah ada.' }

$sementara = [IO.Path]::GetTempFileName()
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    $ProgressPreference = 'SilentlyContinue'
    Invoke-WebRequest -Uri $Url -OutFile $sementara -UseBasicParsing -TimeoutSec 60

    $awal = New-Object byte[] 4
    $s = [IO.File]::OpenRead($sementara)
    try { [void]$s.Read($awal, 0, 4) } finally { $s.Dispose() }
    if ([Text.Encoding]::ASCII.GetString($awal) -ne '%PDF') { throw 'Yang terunduh bukan PDF.' }

    Move-Item -LiteralPath $sementara -Destination $penuh
    Write-Output "Tersimpan: $penuh"
}
finally {
    if (Test-Path -LiteralPath $sementara) { Remove-Item -LiteralPath $sementara -Force }
}
