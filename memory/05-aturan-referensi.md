# Aturan Referensi

## Target

**20 jurnal unik, terverifikasi, dan ada PDF asli per bab.** Jurnal yang sama di dua folder dihitung satu.

## Syarat jurnal yang dihitung

- Artikel jurnal ilmiah atau prosiding yang ditelaah sejawat. Skripsi, blog, berita, dan situs rangkuman tidak dihitung.
- Terbit tahun 2021 ke atas (sesuaikan kalau pedoman kampus berbeda; ubah juga `$TahunMin` di `scripts/sync-status.ps1`).
- Diprioritaskan terindeks SINTA 1-4 atau Scopus. Indeks yang belum dicek ditulis `belum dicek`.
- Halaman artikel atau DOI benar-benar dibuka, dan judul, penulis, tahun cocok. Baru boleh `terverifikasi: ya`.
- Relevan dengan minimal satu bagian di alur berpikir.
- Dilarang mengarang. Lebih baik kurang dari 20 dan dilaporkan jujur.

Buku teori klasik dan data resmi boleh dipakai, tetapi tidak dihitung dalam 20. Catat sumbernya di `referensi/<nama>/sumber-lain.md`.

## Format

- Folder `referensi/<nama>/bab-<N>/` **hanya berisi PDF jurnal asli**. Tanpa PDF tidak dihitung.
- Satu PDF = satu catatan `.md` di subfolder `catatan/`, salin dari `referensi/_template-kartu.md`.
- Jurnal yang disisihkan: pindahkan catatannya ke subfolder `cadangan/`.
- Lokasi PDF: `referensi/<nama>/bab-<N>/`
- Nama file PDF dan catatan: `B<bab>-<END|RUS>-<nomor>_<NamaPenulis>_<Tahun>.md`
- PDF harus dari sumber resmi / open access, bernama sama dengan catatannya.
- `sudah_dibaca_manusia` hanya boleh diubah jadi `ya` oleh Endin atau Ruslan sendiri.

## Pembagian jalur pencarian Bab 1

| Jalur | Nomor | Tema | Lapis latar belakang |
|---|---|---|---|
| A | 01-05 | Stres kerja terhadap kinerja (utamakan driver / pekerja lapangan) | 5, 6 |
| B | 06-10 | Motivasi kerja terhadap kinerja (utamakan driver / pekerja lapangan) | 5, 6 |
| C | 11-15 | Stres dan motivasi kerja secara bersama terhadap kinerja | 5, 6 |
| D | 16-20 | Gig economy, transportasi online, pesan-antar makanan, driver di Indonesia / Surabaya | 1, 2, 3, 4 |

Nomor 21 ke atas dipakai untuk cadangan atau pengganti.

Untuk Bab 2-5, bagi 4 jalur sesuai sub-bahasan bab itu, lalu tulis pembagiannya di file ini sebelum mencari.
