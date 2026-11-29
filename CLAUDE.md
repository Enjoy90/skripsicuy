# Proyek Skripsi: Endin & Ruslan

**Judul:** Pengaruh Stres Kerja dan Motivasi Kerja terhadap Kinerja Driver ShopeeFood di Kota Surabaya

File ini adalah pintu masuk memory bersama. Semua AI yang membantu proyek ini wajib mengikutinya.

## Peran

| Nama | Peran |
|---|---|
| Ruslan | Pemilik skripsi, ikut mengerjakan |
| Endin | Membantu Ruslan, penanggung jawab Bab 1 |

Gaya ngobrol: Bahasa Indonesia santai. Naskah skripsi: Bahasa Indonesia baku/akademik.

## Wajib di awal sesi

1. Pastikan siapa yang sedang bekerja (Endin atau Ruslan). Kalau belum jelas, tanyakan.
2. Baca memory di bawah (otomatis ter-import di Claude Code; AI lain buka manual).
3. Baca entri teratas di `memory/log/endin.md` dan `memory/log/ruslan.md`.
4. Kalau status referensi mungkin usang, jalankan `scripts/sync-status.ps1`.

## Memory bersama

@memory/01-alur-berpikir.md
@memory/02-progres-penulisan.md
@memory/03-status-referensi.md
@memory/04-keputusan.md
@memory/05-aturan-referensi.md

## Aturan keras

- **Satu jalur:** semua tulisan harus konsisten dengan `01-alur-berpikir.md`. Perubahan judul, variabel, rumusan masalah, teori, atau metode harus disetujui user dulu, lalu dicatat di `04-keputusan.md`.
- **Dilarang mengarang** jurnal, DOI, kutipan, nomor halaman, angka statistik, atau data pra-survei. Kalau tidak ada, tulis `[BUTUH DATA: ...]`.
- Sitasi di naskah hanya boleh dari kartu referensi yang `terverifikasi: ya`, atau dari buku/sumber data yang sumbernya jelas dan sudah dicek.
- Jangan menulis naskah bab sebelum diminta.
- `memory/03-status-referensi.md` dibuat otomatis oleh skrip. Jangan diedit manual.
- Setiap orang hanya menulis log miliknya sendiri, dan menaruh kartu di folder referensi miliknya sendiri.

## Wajib di akhir pekerjaan

Setiap ada yang selesai, berubah, atau diputuskan (jalankan `/simpan-progres <nama>`):

1. Perbarui `memory/02-progres-penulisan.md`.
2. Tambahkan entri paling atas di `memory/log/<nama>.md`.
3. Catat keputusan baru di `memory/04-keputusan.md`.
4. Jalankan `scripts/sync-status.ps1`.

## Peta folder

| Folder | Isi |
|---|---|
| `memory/` | Alur berpikir, progres, status, keputusan, aturan, log |
| `referensi/endin/bab-N/` | PDF jurnal milik Endin (catatannya di `catatan/`) |
| `referensi/ruslan/bab-N/` | PDF jurnal milik Ruslan (catatannya di `catatan/`) |
| `bab/bab-N/` | Naskah skripsi |
| `pedoman/` | Buku pedoman kampus, catatan dosen pembimbing |
| `scripts/` | Skrip status dan unduh PDF |
| `.claude/` | Agent pencari jurnal, perintah, hook otomatis |
