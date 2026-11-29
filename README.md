# Skripsi: Stres Kerja, Motivasi Kerja, dan Kinerja Driver ShopeeFood

**Judul:** Pengaruh Stres Kerja dan Motivasi Kerja terhadap Kinerja Driver ShopeeFood di Kota Surabaya

Dikerjakan berdua: **Ruslan** (pemilik skripsi) dan **Endin** (membantu, penanggung jawab Bab 1).

Repo ini berisi "memory" bersama. AI yang dipakai membacanya, memperbaruinya, dan mengirimnya ke GitHub secara otomatis.

## Persiapan (sekali saja)

1. Buat akun GitHub sendiri, kirim username ke pemilik repo, lalu **terima undangan collaborator**.
2. Install [Git](https://git-scm.com/downloads), VS Code, dan Claude Code (atau AI lain yang bisa membaca file dan menjalankan perintah).
3. Buka terminal baru, jalankan satu per satu:

```
git clone https://github.com/Enjoy90/skripsicuy.git
cd skripsicuy
git config user.name "USERNAME-GITHUB-KAMU"
git config user.email "EMAIL-GITHUB-KAMU"
git credential-manager github login
```

4. Buka folder `skripsicuy` di VS Code. Saat AI minta izin menjalankan skrip di folder `scripts/`, setujui.

## Cara kerja sehari-hari

Cukup ketik salah satu perintah ini ke AI:

| Ketik | Hasil |
|---|---|
| `gua ruslan, lanjut` | Ambil versi terbaru, rangkum sudah sampai mana |
| `kerjain bagian gua` | Kerjakan bagian Ruslan |
| `lanjutin bagian endin` | Lanjutkan bagian Endin dari posisi terakhir |
| `kerjain bab 2` | Kerjakan bab tertentu |
| `cari jurnal bab 2` | Cari 20 jurnal beserta PDF |

Pakai AI selain Claude Code? Awali sekali dengan: `Baca AGENTS.md dan ikuti aturannya.`

Setelah selesai, AI otomatis memperbarui memory, commit, dan push. Pastikan muncul tulisan **BERHASIL tersimpan di GitHub**.

Kalau kamu mengubah file sendiri tanpa AI, ketik: `simpan perubahan gua`.

## Isi repo

| Folder / file | Isi |
|---|---|
| [memory/01-alur-berpikir.md](memory/01-alur-berpikir.md) | Variabel, kerangka, segitiga terbalik, rumusan masalah |
| [memory/02-progres-penulisan.md](memory/02-progres-penulisan.md) | Sudah sampai mana |
| [memory/04-keputusan.md](memory/04-keputusan.md) | Keputusan dan hal yang belum diputuskan |
| [memory/05-aturan-referensi.md](memory/05-aturan-referensi.md) | Syarat jurnal dan cara penamaan |
| [memory/log/](memory/log/) | Catatan kerja tiap orang |
| `referensi/<nama>/bab-N/` | PDF jurnal, dengan catatannya di subfolder `catatan/` |
| `bab/bab-N/` | Naskah dan bahan tiap bab |
| `pedoman/` | Pedoman skripsi kampus |
| `scripts/` | Skrip Windows: `mulai`, `simpan`, status referensi, unduh PDF |

Status jumlah jurnal dibuat otomatis di tiap laptop (`memory/03-status-referensi.md`).

## Aturan penting

- Jangan mengerjakan file naskah yang sama secara bersamaan.
- Dilarang mengarang jurnal, kutipan, angka, atau data pra-survei.
- Baca sendiri jurnalnya sebelum disitasi.
- Repo ini publik: jangan menaruh data pribadi atau identitas responden.

## Bahan Bab 1 yang tersedia

- 20 jurnal: [referensi/endin/bab-1/](referensi/endin/bab-1/)
- Data pendukung: [referensi/endin/sumber-lain.md](referensi/endin/sumber-lain.md)
- Pra-survei: [versi Word](bab/bab-1/pra-survei-driver.docx), [daftar pertanyaan](bab/bab-1/pra-survei-pertanyaan.md), [tabel rekap](bab/bab-1/pra-survei-rekap.md)
