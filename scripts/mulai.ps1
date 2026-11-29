# Dijalankan AI di awal sesi: ambil perubahan terbaru dari GitHub lalu hitung ulang status
$ErrorActionPreference = 'Continue'
Set-Location -LiteralPath (Split-Path $PSScriptRoot -Parent)

$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) { $git = Get-Item "$env:ProgramFiles\Git\cmd\git.exe", "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName }
if (-not $git) { Write-Output 'GAGAL: Git belum terpasang.'; exit 1 }

& $git config core.hooksPath scripts/githooks

if (@(& $git diff --name-only --diff-filter=U).Count -gt 0) {
    Write-Output 'PERHATIAN: ada konflik yang belum diselesaikan. Selesaikan dulu sebelum bekerja.'
} else {
    & $git pull -q --rebase --autostash
    if ($LASTEXITCODE -ne 0) {
        & $git rebase --abort 2>$null
        Write-Output 'PERHATIAN: gagal mengambil perubahan dari GitHub (bentrok atau tidak ada koneksi). File lokal mungkin belum terbaru.'
    } elseif (@(& $git diff --name-only --diff-filter=U).Count -gt 0) {
        Write-Output 'PERHATIAN: perubahan lokal bentrok dengan perubahan teman. Selesaikan konfliknya dulu.'
    } else {
        Write-Output 'Sudah mengambil versi terbaru dari GitHub.'
    }
}

& powershell -NoProfile -ExecutionPolicy Bypass -File scripts/sync-status.ps1

Write-Output ''
Write-Output '5 commit terakhir:'
& $git log -5 --date=format:'%Y-%m-%d %H:%M' --format='- %ad %s'

$belum = @(& $git status --porcelain)
if ($belum.Count -gt 0) {
    Write-Output ''
    Write-Output 'Perubahan lokal yang BELUM tersimpan ke GitHub:'
    $belum
}
