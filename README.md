# Skripsi: Stres Kerja, Motivasi Kerja, dan Kinerja Driver ShopeeFood

**Judul:** Pengaruh Stres Kerja dan Motivasi Kerja terhadap Kinerja Driver ShopeeFood di Kota Surabaya

Dikerjakan berdua: **Ruslan** (pemilik skripsi) dan **Endin** (membantu, penanggung jawab Bab 1).

Repo ini berisi "memory" bersama supaya kedua orang, beserta AI yang dipakai, tetap satu arah.

## Isi repo

| Folder / file | Isi |
|---|---|
| [memory/01-alur-berpikir.md](memory/01-alur-berpikir.md) | Variabel, kerangka, segitiga terbalik, rumusan masalah |
| [memory/02-progres-penulisan.md](memory/02-progres-penulisan.md) | Sudah sampai mana |
| [memory/03-status-referensi.md](memory/03-status-referensi.md) | Jumlah jurnal per bab (dibuat otomatis oleh skrip) |
| [memory/04-keputusan.md](memory/04-keputusan.md) | Keputusan dan hal yang belum diputuskan |
| [memory/05-aturan-referensi.md](memory/05-aturan-referensi.md) | Syarat jurnal dan cara penamaan |
| [memory/log/](memory/log/) | Catatan kerja tiap orang |
| `referensi/<nama>/bab-N/` | PDF jurnal, dengan catatannya di subfolder `catatan/` |
| `bab/bab-N/` | Naskah dan bahan tiap bab |
| `pedoman/` | Pedoman skripsi kampus |
| `scripts/` | Skrip Windows untuk status referensi dan unduh PDF |

## Cara pakai

### 1. Persiapan (sekali saja)

1. Install [Git](https://git-scm.com/downloads) dan editor, misalnya VS Code.
2. Minta diundang sebagai collaborator supaya bisa push.
3. Di terminal:

```
git clone https://github.com/Enjoy90/skripsicuy.git
cd skripsicuy
git config user.name "NAMA-GITHUB-KAMU"
git config user.email "EMAIL-GITHUB-KAMU"
```

### 2. Sebelum mulai kerja

```
git pull
```

Lalu buka folder ini dengan asisten AI yang bisa membaca file, dan kirim:

> Baca AGENTS.md dan ikuti aturannya. Saya Ruslan. Rangkum sudah sampai mana, siapa mengerjakan apa, dan apa langkah berikutnya. Jangan tulis apa pun dulu.

Ganti "Ruslan" dengan "Endin" sesuai siapa yang bekerja.

### 3. Mencari jurnal

Target 20 jurnal per bab, wajib ada PDF asli.

> Cari jurnal untuk Bab 2 sesuai memory/05-aturan-referensi.md. Simpan PDF di referensi/ruslan/bab-2/ dan catatannya di subfolder catatan/. Jangan mengarang. Kalau kurang dari 20, laporkan.

Menambah jurnal sendiri: taruh PDF di folder bab milikmu, lalu minta AI membuatkan catatan dari `referensi/_template-kartu.md`.

### 4. Cek status referensi (Windows)

```
powershell -ExecutionPolicy Bypass -File scripts/sync-status.ps1
```

### 5. Selesai kerja

Minta AI:

> Simpan progres: perbarui memory/02-progres-penulisan.md, tambahkan entri di memory/log/ruslan.md, catat keputusan baru, lalu jalankan scripts/sync-status.ps1.

Kemudian kirim ke GitHub:

```
git add -A
git commit -m "jelaskan singkat yang dikerjakan"
git push
```

## Aturan penting

- `git pull` dulu sebelum mengedit, `git push` setelah selesai.
- Hindari mengedit file yang sama secara bersamaan.
- Tiap orang hanya menulis log dan folder referensi miliknya.
- Dilarang mengarang jurnal, kutipan, angka, atau data pra-survei.
- Baca sendiri jurnalnya sebelum disitasi.
- Naskah Bab 1 belum ditulis, menunggu aba-aba Endin.

## Bahan Bab 1 yang tersedia

- 20 jurnal: [referensi/endin/bab-1/](referensi/endin/bab-1/)
- Data pendukung: [referensi/endin/sumber-lain.md](referensi/endin/sumber-lain.md)
- Pra-survei: [versi Word](bab/bab-1/pra-survei-driver.docx), [daftar pertanyaan](bab/bab-1/pra-survei-pertanyaan.md), [tabel rekap](bab/bab-1/pra-survei-rekap.md)
