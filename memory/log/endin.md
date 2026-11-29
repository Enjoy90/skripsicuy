# Log Kerja: Endin

Entri terbaru di paling atas.

## 2026-11-29 (serah terima Bab 1 ke Ruslan) - berlaku di atas entri di bawah
- Bab 1 (bagian Endin) diserahkan untuk dikerjakan Ruslan. Hasilnya tetap dicatat di log ini dan di `referensi/endin/`.
- Urutan sisa pekerjaan: (1) ganti jurnal 09, 14, 15; (2) peta poin latar belakang; (3) pra-survei dan rekap; (4) naskah 1.1-1.4.
- Ruslan perlu menyetujui rumusan masalah dan mencari pedoman kampus.

## 2026-11-29 (dua repo)
- Alur diubah: tiap orang push ke repo sendiri (`origin`) dan mengambil dari repo pasangan (`teman`). Tidak perlu mengundang collaborator.
- `mulai.ps1` dan `simpan.ps1` disesuaikan, diuji pada dua repo tiruan.
- Belum: alamat repo Ruslan belum ada, jadi remote `teman` di laptop Endin belum disambungkan.
- Langkah berikutnya: Ruslan ikuti README, kirim alamat repo; Endin ketik `sambungkan repo ruslan: <alamat>`.

## 2026-11-29 (otomatisasi)
- Dikerjakan: `scripts/mulai.ps1` (ambil versi terbaru), `scripts/simpan.ps1` (commit dan push, menolak kalau log belum diisi), hook pembuang co-author AI, perintah singkat di CLAUDE.md, README baru. Diuji di repo tiruan.
- Ruslan sekarang boleh melanjutkan Bab 1 atau bab lain.
- Belum: Ruslan belum diundang sebagai collaborator; ganti jurnal 09, 14, 15; peta Bab 1; pra-survei; naskah.
- Langkah berikutnya: undang Ruslan, lalu Ruslan ketik `gua ruslan, lanjut`.

## 2026-11-29 (README)
- Ditambahkan README.md berisi cara pakai untuk yang mengambil dari GitHub.

## 2026-11-29 (GitHub)
- Proyek diunggah ke https://github.com/Enjoy90/skripsicuy (public, termasuk PDF).
- Folder `.claude/` tidak diunggah. Dari clone, perintah `/lanjut`, `/cari-jurnal`, `/simpan-progres`, agent pencari jurnal, dan update status otomatis tidak tersedia. Minta AI membaca `AGENTS.md`, dan jalankan `scripts/sync-status.ps1` manual.
- Alur kerja: `pull` sebelum mulai, `commit` dan `push` setelah selesai.

## 2026-11-29 (SERAH TERIMA ke teman) - baca ini dulu
**Dikerjakan sejak entri di bawah:**
- Teks 20 PDF diekstrak. Pada 18 catatan yang punya kutipan, semua kutipan cocok dengan teks PDF (nomor halaman belum dicek). Angka ringkasan cocok; angka kartu 21 dicek langsung di tabel PDF. Catatan 22 dan 23 belum punya kutipan.
- Data pendukung: `referensi/endin/sumber-lain.md` (ojol Surabaya, pasar pesan-antar 2025, Perpres 27/2026, UU 27/2026). Perpres belum ketemu teks resminya.
- UU 27/2026 mencabut UU 13/2003, jadi jangan pakai UU 13/2003 sebagai aturan berlaku.
- Pra-survei: `bab/bab-1/pra-survei-pertanyaan.md`, `pra-survei-driver.docx` (tampilan Word belum diperiksa), `pra-survei-rekap.md`. Item masih draf.

**Belum:**
- Ganti jurnal 09, 14, 15 (nomor 24-26 masih kosong).
- Peta poin per lapis latar belakang.
- Naskah Bab 1 belum ditulis sama sekali. **Jangan ditulis sebelum ada aba-aba Endin.**
- Pra-survei belum disebar; jurnal belum dibaca manusia; indeks belum dicek di portal.
- Persetujuan Ruslan atas rumusan masalah, pedoman kampus, dan daftar "Belum diputuskan" di `04-keputusan.md`.

**Langkah berikutnya untuk penerima:** ketik `/lanjut ruslan`, cek rumusan masalah di alur berpikir, siapkan pedoman kampus, sebarkan pra-survei setelah itemnya disetujui.

## 2026-11-29 (merapikan ke PDF asli) - berlaku di atas entri di bawah
- Folder `referensi/endin/bab-1/` sekarang berisi 20 PDF; catatan di `catatan/`.
- 05, 16, 17 disisihkan ke `cadangan/` (tidak dapat PDF), diganti 21 (Mustofa, stres), 22 (Longoni), 23 (Tobing). 22 dan 23 baru dibaca abstraknya.
- 19 sudah ada PDF.
- 17 bisa dipakai lagi kalau PDF diunduh manual: https://doi.org/10.13169/workorgalaboglob.17.2.0071
- Masih lemah dan belum diganti: 09, 14, 15; 20 SINTA 5.
- Stres negatif signifikan sekarang: 01, 02, 03, 15, 21.
- Cadangan Mustofa, Longoni, Tobing sudah dipakai.

## 2026-11-29 (pencarian jurnal Bab 1)
- Dikerjakan: 4 agent paralel membuat kartu B1-END-01 s.d. 20 di `referensi/endin/bab-1/` (16 ada PDF; 05, 16, 17, 19 tidak).
- Pengecekan ulang: judul 20 kartu cocok dengan halaman web atau Crossref. Isi, angka, dan halaman kutipan **belum** dicek ulang.
- Belum: tidak satu pun dibaca manusia; indeks SINTA/Scopus belum dicek di portal.
- Perlu diperiksa / kandidat diganti:
  - 05 hanya abstrak, arah pengaruh stres tidak disebut.
  - 09 hasil uji normalitas salah tulis. 14 jumlah sampel tidak konsisten, objek tidak jelas.
  - 15 objeknya operator crane (bukan driver), sampel 30.
  - 16 dan 17 hanya abstrak. 20 SINTA 5 (di bawah prioritas).
  - 02, 03, 06, 12, 13 punya ketidakkonsistenan; baca catatan di kartu sebelum mengutip.
- Bahan research gap (dari laporan agent, cocokkan dengan teks asli):
  - Stres ke kinerja terpecah: negatif signifikan (01, 02, 03, 15), tidak signifikan (04, 11, 12, 13), positif (14).
  - Motivasi ke kinerja umumnya positif signifikan; pengaruh langsung tidak signifikan di 06 (Grab Surabaya), berlawanan dengan 07 (Gojek Surabaya).
  - Studi ketiga variabel pada driver ShopeeFood Surabaya tidak ditemukan dalam pencarian ini (bukan bukti tidak ada).
- Cadangan (belum dibuat kartu):
  - Mustofa & Musprihadi 2024, stres, driver Grab Semarang, DOI 10.56444/ubar.v3i1.4931
  - Wicaksono & Iryanti 2026, ShopeeFood Surabaya Timur: https://jurnal.um-tapsel.ac.id/index.php/muqoddimah/article/view/24834
  - Longoni dkk. 2024, pekerja antar makanan, DOI 10.1007/s10551-024-05840-7
  - Tobing 2024, kerja layak driver ojol: https://journals.kemnaker.go.id/index.php/naker/article/view/340
- Masih dibutuhkan: sumber resmi ShopeeFood/pemerintah (lapis 3) dan pra-survei (lapis 4).
- Langkah berikutnya: baca jurnal, ganti yang lemah, baru susun latar belakang.

## 2026-11-29
- Dikerjakan: membuat environment proyek (memory, folder referensi, agent pencari jurnal, perintah, skrip status).
- Belum dikerjakan: pencarian jurnal dan penulisan naskah.
- Langkah berikutnya: `/cari-jurnal endin 1`, lengkapi daftar "Belum diputuskan".
