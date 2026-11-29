# Skripsi: Stres Kerja, Motivasi Kerja, dan Kinerja Driver ShopeeFood

**Judul:** Pengaruh Stres Kerja dan Motivasi Kerja terhadap Kinerja Driver ShopeeFood di Kota Surabaya

Dikerjakan berdua: **Ruslan** (pemilik skripsi) dan **Endin** (membantu, penanggung jawab Bab 1).

Repo ini berisi "memory" bersama. AI yang dipakai membacanya, memperbaruinya, dan mengirimnya ke GitHub secara otomatis.

## Alur kerja: dua repo

1. Ruslan clone repo ini, bekerja, lalu push ke **repo GitHub miliknya sendiri**.
2. Endin pull dari repo Ruslan, melanjutkan, lalu push ke repo ini.
3. Begitu seterusnya. Tidak perlu saling mengundang, asalkan kedua repo publik.

## Persiapan Ruslan (sekali saja)

1. Buat akun GitHub, lalu buat repo baru bernama `skripsicuy`: pilih **Public**, **jangan** centang README.
2. Install [Git](https://git-scm.com/downloads), VS Code, dan Claude Code (atau AI lain yang bisa membaca file dan menjalankan perintah).
3. Buka terminal baru, jalankan satu per satu (ganti bagian huruf besar):

```
git clone https://github.com/Enjoy90/skripsicuy.git
cd skripsicuy
git remote rename origin teman
git remote add origin https://github.com/USERNAME-KAMU/skripsicuy.git
git config user.name "USERNAME-KAMU"
git config user.email "EMAIL-GITHUB-KAMU"
git config core.hooksPath scripts/githooks
git credential-manager github login
git push -u origin main
```

4. Kirim alamat repo kamu ke Endin.
5. Buka folder `skripsicuy` di VS Code. Saat AI minta izin menjalankan skrip di folder `scripts/`, setujui.

## Persiapan Endin (sekali saja)

```
git remote add teman https://github.com/USERNAME-RUSLAN/skripsicuy.git
```

Atau ketik ke AI: `sambungkan repo ruslan: <alamat>`.

## Cara kerja sehari-hari

| Ketik | Hasil |
|---|---|
| `gua ruslan, lanjut` / `gua endin, lanjut` | Ambil versi terbaru dari teman, rangkum sudah sampai mana |
| `gua ruslan, lanjutin bab 1` | Serah terima: Ruslan mengerjakan Bab 1, tercatat sebagai bagian Endin sampai selesai |
| `kerjain bagian gua` | Kerjakan bagian sendiri |
| `kerjain bab 2` | Kerjakan bab tertentu |
| `cari jurnal bab 2` | Cari 20 jurnal beserta PDF |

Pakai AI selain Claude Code? Awali sekali dengan: `Baca AGENTS.md dan ikuti aturannya.`

Setelah selesai, AI otomatis memperbarui memory, commit, dan push ke repo sendiri. Pastikan muncul tulisan **BERHASIL tersimpan di GitHub**, lalu kabari teman.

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
