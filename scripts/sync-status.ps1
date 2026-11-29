# Memindai folder referensi lalu menulis memory/03-status-referensi.md
# Sengaja ASCII saja agar aman di Windows PowerShell 5.1

$ErrorActionPreference = 'Stop'
$Root     = Split-Path $PSScriptRoot -Parent
$Orang    = @('endin', 'ruslan')
$Bab      = 1..5
$Target   = 20
$TahunMin = 2021
$Output   = Join-Path $Root 'memory\03-status-referensi.md'

function Read-Kartu($Path) {
    $data = @{}
    $baris = @(Get-Content -LiteralPath $Path -Encoding UTF8)
    if ($baris.Count -eq 0 -or $baris[0].Trim() -ne '---') { return $data }
    for ($i = 1; $i -lt $baris.Count; $i++) {
        if ($baris[$i].Trim() -eq '---') { break }
        if ($baris[$i] -match '^([A-Za-z_]+):\s*(.*)$') {
            $data[$Matches[1]] = $Matches[2].Trim().Trim('"').Trim("'")
        }
    }
    return $data
}

function Format-Sel($Teks) { return ([string]$Teks).Replace('|', '/') }

$ringkas = New-Object System.Collections.Generic.List[string]
$detail  = New-Object System.Collections.Generic.List[string]
$masalah = New-Object System.Collections.Generic.List[string]
$konsol  = New-Object System.Collections.Generic.List[string]

foreach ($b in $Bab) {
    $terlihat = @{}
    $jumlah = @{}
    $unik = 0

    foreach ($o in $Orang) {
        $jumlah[$o] = 0
        $folder = Join-Path $Root "referensi\$o\bab-$b"
        if (-not (Test-Path -LiteralPath $folder)) { continue }

        $catatan = Join-Path $folder 'catatan'
        $kartu = @()
        if (Test-Path -LiteralPath $catatan) { $kartu = @(Get-ChildItem -LiteralPath $catatan -Filter *.md -File | Sort-Object Name) }
        $pdfTercatat = @{}
        $baris = New-Object System.Collections.Generic.List[string]

        foreach ($f in $kartu) {
            $d = Read-Kartu $f.FullName
            $pdfTercatat[($f.BaseName + '.pdf').ToLower()] = $true
            if ($d['pdf']) { $pdfTercatat[(Split-Path $d['pdf'] -Leaf).ToLower()] = $true }

            $alasan = @()
            $namaPdf = if ($d['pdf']) { Split-Path $d['pdf'] -Leaf } else { $f.BaseName + '.pdf' }
            if (-not (Test-Path -LiteralPath (Join-Path $folder $namaPdf))) { $alasan += 'belum ada PDF' }
            if (-not $d['judul']) { $alasan += 'judul kosong' }
            if (-not $d['link'] -and -not $d['doi']) { $alasan += 'tanpa link/DOI' }
            if ($d['terverifikasi'] -ne 'ya') { $alasan += 'belum diverifikasi' }
            $tahun = 0
            if (-not [int]::TryParse([string]$d['tahun'], [ref]$tahun)) { $alasan += 'tahun kosong/salah' }
            elseif ($tahun -lt $TahunMin) { $alasan += "terbit sebelum $TahunMin" }

            if ($alasan.Count -eq 0) {
                $jumlah[$o]++
                $kunci = @('J:' + (([string]$d['judul']).ToLower() -replace '[^a-z0-9]', ''))
                if ($d['doi']) { $kunci += 'D:' + (([string]$d['doi']).ToLower() -replace '^https?://(dx\.)?doi\.org/', '') }
                $kembar = $null
                foreach ($k in $kunci) { if ($terlihat.ContainsKey($k)) { $kembar = $terlihat[$k] } }
                if ($kembar) {
                    $status = 'duplikat'
                    $masalah.Add("- Bab ${b}: ``$o/$($f.Name)`` duplikat dengan ``$kembar``")
                } else {
                    $status = 'dihitung'
                    $unik++
                    foreach ($k in $kunci) { $terlihat[$k] = "$o/$($f.Name)" }
                }
            } else {
                $status = 'tidak dihitung'
                $masalah.Add("- Bab ${b}: ``$o/catatan/$($f.Name)`` - $($alasan -join ', ')")
            }

            $dibaca = if ($d['sudah_dibaca_manusia'] -eq 'ya') { 'ya' } else { 'belum' }
            $baris.Add("| $(Format-Sel $d['id']) | $(Format-Sel $d['tahun']) | $(Format-Sel $d['judul']) | $(Format-Sel $d['variabel']) | $status | $dibaca |")
        }

        foreach ($p in @(Get-ChildItem -LiteralPath $folder -Filter *.pdf -File)) {
            if (-not $pdfTercatat.ContainsKey($p.Name.ToLower())) {
                $masalah.Add("- Bab ${b}: ``$o/$($p.Name)`` PDF belum dibuatkan catatan")
            }
        }

        if ($baris.Count -gt 0) {
            $detail.Add('')
            $detail.Add("### Bab $b - $o")
            $detail.Add('')
            $detail.Add('| ID | Tahun | Judul | Variabel | Status | Dibaca manusia |')
            $detail.Add('|---|---|---|---|---|---|')
            $detail.AddRange($baris)
        }
    }

    $kurang = [Math]::Max(0, $Target - $unik)
    $cek = if ($kurang -eq 0) { 'TERPENUHI' } else { "kurang $kurang" }
    $ringkas.Add("| $b | $($jumlah['endin']) | $($jumlah['ruslan']) | $unik / $Target | $cek |")
    $konsol.Add("Bab ${b}: $unik/$Target (endin $($jumlah['endin']), ruslan $($jumlah['ruslan']))")
}

$isi = New-Object System.Collections.Generic.List[string]
$isi.Add('## Ringkasan')
$isi.Add('')
$isi.Add('| Bab | Valid Endin | Valid Ruslan | Total unik | Keterangan |')
$isi.Add('|---|---|---|---|---|')
$isi.AddRange($ringkas)
$isi.Add('')
$isi.Add('## Perlu dibereskan')
$isi.Add('')
if ($masalah.Count -eq 0) { $isi.Add('Tidak ada.') } else { $isi.AddRange($masalah) }
$isi.Add('')
$isi.Add('## Daftar jurnal')
if ($detail.Count -eq 0) { $isi.Add(''); $isi.Add('Belum ada kartu referensi.') } else { $isi.AddRange($detail) }

$badan = ($isi -join "`n") + "`n"
$lama = ''
if (Test-Path -LiteralPath $Output) { $lama = [IO.File]::ReadAllText($Output).Replace("`r`n", "`n") }

# Tulis hanya jika isinya berubah, supaya sinkronisasi folder tidak bentrok
if (-not $lama.EndsWith($badan)) {
    $kepala = "# Status Referensi (otomatis, jangan diedit manual)`n`nTerakhir berubah: $(Get-Date -Format 'yyyy-MM-dd HH:mm')`n`n"
    [IO.File]::WriteAllText($Output, $kepala + $badan, (New-Object Text.UTF8Encoding($false)))
}

Write-Output "Status referensi -> $($konsol -join '; '). Masalah: $($masalah.Count)."
