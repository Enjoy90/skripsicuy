# Panduan Pakai (Endin & Ruslan)

> Kalau mengambil dari GitHub, ikuti [README.md](README.md). Perintah `/...` dan update otomatis di bawah hanya tersedia jika folder `.claude` ada.

## Cara berbagi folder

Memory ada di dalam folder ini, jadi **seluruh folder harus dibagikan dan disinkronkan**. Pilih salah satu:

- **Google Drive / OneDrive** (paling gampang): satu folder bersama, tersinkron di dua laptop.
- **GitHub repo privat**: `pull` sebelum kerja, `commit` dan `push` setelah kerja.

Tanpa salah satu cara itu, perubahan di laptop satu tidak muncul di laptop lain.

Hindari mengedit file yang sama bersamaan. Pastikan sinkron selesai sebelum mulai.

## Alur kerja tiap sesi (Claude Code)

Buka folder ini di VS Code, lalu:

| Kapan | Ketik |
|---|---|
| Mulai kerja | `/lanjut endin` atau `/lanjut ruslan` |
| Cari jurnal | `/cari-jurnal endin 1` (sesuaikan nama dan bab) |
| Selesai kerja | `/simpan-progres endin` atau `/simpan-progres ruslan` |

Kalau perintah belum muncul, tutup lalu buka lagi sesi Claude Code. Saat diminta, setujui kepercayaan folder dan hook.

## Menambah jurnal sendiri

1. Taruh PDF di `referensi/<nama>/bab-<N>/`.
2. Minta AI: "buatkan catatan untuk PDF yang belum dicatat" (disimpan di subfolder `catatan/`).
3. Baca jurnalnya, lalu ubah `sudah_dibaca_manusia: ya`.

PDF tanpa catatan akan muncul di daftar "Perlu dibereskan" dan belum dihitung.

## Update status manual

```
powershell -ExecutionPolicy Bypass -File scripts/sync-status.ps1
```

Hasilnya di `memory/03-status-referensi.md`. Di Claude Code ini jalan otomatis saat sesi mulai dan setiap AI selesai menjawab (butuh Windows).

## Pakai AI lain

Suruh AI membaca `AGENTS.md` dulu. Kalau AI-nya tidak bisa membuka folder, unggah isi `memory/`.

## Yang perlu disiapkan

- Buku pedoman skripsi kampus, taruh di `pedoman/`.
- Jawaban daftar "Belum diputuskan" di `memory/04-keputusan.md`.
- Data lapangan / pra-survei driver untuk latar belakang.
