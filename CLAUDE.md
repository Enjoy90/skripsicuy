# Proyek Skripsi: Endin & Ruslan

**Judul:** Pengaruh Stres Kerja dan Motivasi Kerja terhadap Kinerja Driver ShopeeFood di Kota Surabaya

File ini adalah pintu masuk memory bersama. Semua AI yang membantu proyek ini wajib mengikutinya.

## Peran

| Nama | Peran |
|---|---|
| Ruslan | Pemilik skripsi. Mengerjakan bagiannya, dan boleh melanjutkan bagian Endin |
| Endin | Membantu Ruslan, penanggung jawab Bab 1 |

Gaya ngobrol: Bahasa Indonesia santai. Naskah skripsi: Bahasa Indonesia baku/akademik.

## Otomatis di awal sesi (tanpa diminta)

1. Jalankan `powershell -ExecutionPolicy Bypass -File scripts/mulai.ps1`.
2. Setelah itu baca ulang semua file `memory/` (yang ter-import bisa versi sebelum pull) dan entri teratas kedua log.
3. Pastikan siapa yang bekerja (Endin atau Ruslan). Kalau belum disebut, tanyakan.

## Dua repo

- `origin` = repo GitHub milik orang yang bekerja. Semua push ke sini.
- `teman` = repo GitHub pasangannya. `mulai.ps1` otomatis mengambil dan menggabungkan perubahannya.
- Endin: `origin` = Enjoy90/skripsicuy, `teman` = repo Ruslan.
- Ruslan: `origin` = repo Ruslan, `teman` = Enjoy90/skripsicuy.
- Jika user memberi alamat repo teman dan remote `teman` belum ada: `git remote add teman <alamat>`, lalu jalankan `mulai.ps1`.

## Otomatis setiap selesai mengerjakan (tanpa diminta)

Berlaku setiap ada file yang dibuat atau diubah, atau ada keputusan baru. Lakukan di giliran yang sama, jangan menunggu disuruh dan jangan hanya menawarkan:

1. Perbarui `memory/02-progres-penulisan.md`: status, sampai sub-bab atau lapis mana, langkah berikutnya.
2. Tambahkan entri paling atas di `memory/log/<nama>.md`: dikerjakan, belum/kendala, langkah berikutnya, file yang diubah.
3. Catat keputusan baru di `memory/04-keputusan.md`.
4. Jalankan `powershell -ExecutionPolicy Bypass -File scripts/simpan.ps1 -Nama <endin|ruslan> -Pesan "ringkasan singkat"`.
5. Beri tahu user hasilnya: berhasil terkirim, atau gagal beserta sebabnya.

Aturan git:

- Commit dan push hanya lewat `scripts/simpan.ps1`.
- Commit atas nama user saja. Jangan tambahkan `Co-Authored-By` atau atribusi AI apa pun.
- Jangan pernah force push, reset hard, atau membuang perubahan orang lain.
- Jika bentrok: pastikan pekerjaan lokal sudah di-commit, jalankan `git merge teman/main` (atau `origin/main`), gabungkan sehingga catatan kedua orang tetap ada, `git add` file-nya, `git commit --no-edit`, lalu jalankan `simpan.ps1`. Kalau isi naskah yang bentrok, tanyakan user.
- Repo ini publik: jangan menulis nomor HP, email, alamat, atau identitas responden di file mana pun. Periksa juga metadata file Word.

## Serah terima: Ruslan mengerjakan bagian Endin

Berlaku otomatis setiap Ruslan mengerjakan baris progres yang PJ-nya Endin (saat ini Bab 1). Pekerjaan tetap tercatat sebagai **bagian Endin**:

- Lanjutkan dari posisi terakhir di `memory/log/endin.md`.
- Log ditulis di `memory/log/endin.md`, entri paling atas berjudul `## YYYY-MM-DD (bagian Endin, dikerjakan Ruslan)`.
- Jurnal baru ditaruh di `referensi/endin/bab-N/`, penamaan `B<bab>-END-<nomor>`, `dicatat_oleh: Ruslan`.
- Di `02-progres-penulisan.md`, kolom PJ tetap `Endin`. Perbarui status dan tulis "dikerjakan Ruslan" di catatan.
- Simpan dengan `scripts/simpan.ps1 -Nama endin -Pelaksana ruslan -Pesan "..."`.
- Status `selesai` hanya jika bagian itu benar-benar lengkap dan tidak ada lagi `[BUTUH DATA]`. Kalau belum, tulis `draf` beserta yang masih kurang.
- Jika semua baris Bab 1 sudah `selesai`, tulis di "Posisi sekarang": **Bagian Endin (Bab 1) selesai, dikerjakan Ruslan**, lalu langkah berikutnya untuk bagian Ruslan.

## Perintah singkat

| User mengetik | Yang dilakukan AI |
|---|---|
| `gua ruslan, lanjut` / `gua endin, lanjut` | Jalankan langkah awal sesi, rangkum posisi, usulkan langkah berikutnya, tunggu pilihan user |
| `kerjain bagian gua` | Ambil baris berstatus belum/dikerjakan milik user di progres; kalau pembagiannya belum ada, tanyakan bab mana. Kerjakan, lalu simpan otomatis |
| `gua ruslan, lanjutin bab 1` / `lanjutin bagian endin` | Mode serah terima di atas: kerjakan dari posisi terakhir, catat sebagai bagian Endin, simpan otomatis |
| `kerjain bab N` | Kerjakan bab itu dari posisi terakhir, lalu simpan otomatis. Kalau PJ-nya Endin dan user Ruslan, pakai mode serah terima |
| `cari jurnal bab N` | Cari sampai 20 jurnal dengan PDF sesuai aturan referensi, simpan di folder user, lalu simpan otomatis |

Perintah di atas sudah merupakan izin untuk mengerjakan dan menyimpan ke GitHub.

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
- `memory/03-status-referensi.md` dibuat otomatis oleh skrip di tiap laptop. Jangan diedit manual.
- Log dan folder referensi mengikuti **pemilik bagian** yang sedang dikerjakan (lihat serah terima).

## Peta folder

| Folder | Isi |
|---|---|
| `memory/` | Alur berpikir, progres, status, keputusan, aturan, log |
| `referensi/endin/bab-N/` | PDF jurnal milik Endin (catatannya di `catatan/`) |
| `referensi/ruslan/bab-N/` | PDF jurnal milik Ruslan (catatannya di `catatan/`) |
| `bab/bab-N/` | Naskah skripsi |
| `pedoman/` | Buku pedoman kampus, catatan dosen pembimbing |
| `scripts/` | Skrip mulai, simpan, status, unduh PDF |
| `.claude/` | Agent pencari jurnal, perintah, hook (lokal, tidak ada di GitHub) |
