# Dijalankan AI di awal sesi: ambil perubahan terbaru (repo sendiri dan repo teman) lalu hitung ulang status
$ErrorActionPreference = 'Continue'
Set-Location -LiteralPath (Split-Path $PSScriptRoot -Parent)

$git = (Get-Command git -ErrorAction SilentlyContinue).Source
if (-not $git) { $git = Get-Item "$env:ProgramFiles\Git\cmd\git.exe", "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe" -ErrorAction SilentlyContinue | Select-Object -First 1 -ExpandProperty FullName }
if (-not $git) { Write-Output 'GAGAL: Git belum terpasang.'; exit 1 }

& $git config core.hooksPath scripts/githooks
$remote = @(& $git remote)

if (@(& $git diff --name-only --diff-filter=U).Count -gt 0) {
    Write-Output 'PERHATIAN: ada konflik yang belum diselesaikan. Selesaikan dulu sebelum bekerja.'
} else {
    foreach ($r in @('origin', 'teman')) {
        if ($remote -notcontains $r) { continue }
        & $git fetch -q $r
        if ($LASTEXITCODE -ne 0) { Write-Output "PERHATIAN: tidak bisa mengambil dari '$r' (koneksi atau alamat salah)."; continue }
        if (-not (& $git rev-parse --verify --quiet "refs/remotes/$r/main")) { continue }
        $baru = @(& $git rev-list "HEAD..$r/main").Count
        if ($baru -eq 0) { Write-Output "Tidak ada perubahan baru dari '$r'."; continue }
        $atribusi = @(& $git log "HEAD..$r/main" --format='%an <%ae>%n%B' | Select-String -Pattern 'co-authored-by:.*(claude|anthropic)|noreply@anthropic\.com')
        if ($atribusi.Count -gt 0) {
            Write-Output "PERHATIAN: commit dari '$r' memuat atribusi Claude. TIDAK digabung. Beri tahu user."
            continue
        }
        & $git merge -q --no-edit --autostash "$r/main"
        if ($LASTEXITCODE -ne 0) {
            & $git merge --abort 2>$null
            Write-Output "PERHATIAN: perubahan dari '$r' bentrok dengan punyamu. Belum digabung."
        } else {
            Write-Output "Berhasil mengambil $baru commit baru dari '$r'."
        }
    }
}

if ($remote -notcontains 'teman') {
    Write-Output "CATATAN: repo teman belum disambungkan. Jalankan sekali: git remote add teman <alamat repo teman>"
}

& powershell -NoProfile -ExecutionPolicy Bypass -File scripts/sync-status.ps1

Write-Output ''
Write-Output '5 commit terakhir:'
& $git log -5 --no-merges --date=format:'%Y-%m-%d %H:%M' --format='- %ad %an: %s'

$belum = @(& $git status --porcelain)
if ($belum.Count -gt 0) {
    Write-Output ''
    Write-Output 'Perubahan lokal yang BELUM tersimpan ke GitHub:'
    $belum
}
