# Dijalankan AI setiap selesai mengerjakan sesuatu: commit dan push ke GitHub
param(
    [Parameter(Mandatory = $true)][ValidateSet('endin', 'ruslan')][string]$Nama,
    [Parameter(Mandatory = $true)][string]$Pesan,
    # Diisi jika orang lain mengerjakan bagian milik -Nama (serah terima)
    [ValidateSet('endin', 'ruslan')][string]$Pelaksana
)

$ErrorActionPreference = 'Continue'
$Label = if ($Pelaksana -and $Pelaksana -ne $Nama) { "$Nama (dikerjakan $Pelaksana)" } else { $Nama }
Set-Location -LiteralPath (Split-Path $PSScriptRoot -Parent)

$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) { $git = Get-Item "$env:ProgramFiles\Git\cmd\git.exe", "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName }
if (-not $git) { Write-Output 'GAGAL: Git belum terpasang.'; exit 1 }

if (-not (& $git config user.name) -or -not (& $git config user.email)) {
    Write-Output 'GAGAL: git config user.name dan user.email belum diisi. Lihat README.md.'; exit 1
}
if (@(& $git diff --name-only --diff-filter=U).Count -gt 0) {
    Write-Output 'GAGAL: masih ada konflik yang belum diselesaikan.'; exit 3
}

& $git config core.hooksPath scripts/githooks
& powershell -NoProfile -ExecutionPolicy Bypass -File scripts/sync-status.ps1

$ubah = @(& $git status --porcelain --untracked-files=all)
if ($ubah.Count -gt 0) {
    $log = "memory/log/$Nama.md"
    if (-not ($ubah | Where-Object { $_.Substring(3) -eq $log })) {
        Write-Output "GAGAL: memory belum diperbarui. Tambahkan entri di $log (dan perbarui memory/02-progres-penulisan.md), lalu jalankan lagi."
        exit 2
    }
    & $git add -A
    & $git commit -q -m "${Label}: $Pesan"
    if ($LASTEXITCODE -ne 0) { Write-Output 'GAGAL: commit tidak berhasil.'; exit 1 }
}

& $git fetch -q origin
if ($LASTEXITCODE -ne 0) { Write-Output 'GAGAL: tidak bisa menghubungi repo origin. Pekerjaanmu aman di commit lokal.'; exit 4 }
if (& $git rev-parse --verify --quiet refs/remotes/origin/main) {
    & $git merge -q --no-edit origin/main
    if ($LASTEXITCODE -ne 0) {
        & $git merge --abort 2>$null
        Write-Output 'GAGAL: bentrok dengan versi di GitHub. Pekerjaanmu aman di commit lokal, belum terkirim.'
        exit 3
    }
}

& $git push -q origin HEAD
if ($LASTEXITCODE -ne 0) {
    Write-Output 'GAGAL push. Soal login: jalankan "git credential-manager github login" di terminal biasa. Error 403: origin masih mengarah ke repo orang lain, lihat README.md.'
    exit 4
}

Write-Output "BERHASIL tersimpan di GitHub: ${Label}: $Pesan"
