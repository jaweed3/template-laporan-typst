# Template Laporan Typst

Kumpulan template dokumen berbahasa Indonesia berbasis [Typst](https://typst.app),
dibuat supaya laporan kuliah tidak perlu lagi disusun dari nol di Word atau LaTeX.
Setiap template berdiri sendiri dalam satu folder, jadi cukup salin foldernya,
ganti variabel di bagian atas `main.typ`, lalu tulis isinya.

## Daftar template

| Folder | Kegunaan | Format |
| --- | --- | --- |
| `templates/01-laporan-praktikum` | Laporan praktikum per pertemuan | Format umum, belum ada PDF acuan, lihat `FORMAT.md` di foldernya |
| `templates/02-makalah` | Makalah dan tugas kuliah | Format umum, belum ada PDF acuan, lihat `FORMAT.md` di foldernya |
| `templates/03-proposal-proyek` | Proposal lomba, proyek, dan kegiatan | Format umum, belum ada PDF acuan, lihat `FORMAT.md` di foldernya |
| `templates/04-artikel-paper` | Artikel atau paper satu kolom | Format umum, belum ada PDF acuan, lihat `FORMAT.md` di foldernya |
| `templates/05-laporan-magang` | Laporan magang atau PKL | Format umum, belum ada PDF acuan, lihat `FORMAT.md` di foldernya |
| `templates/06-skripsi` | Skripsi bahasa Inggris format UNIDA Gontor | Hasil pengukuran langsung dari PDF skripsi yang sudah diterima perpustakaan, lihat `FORMAT.md` di foldernya |
| `templates/07-proposal-magang` | Proposal kegiatan magang format UNIDA Gontor | Hasil pengukuran langsung dari PDF proposal magang yang sudah jadi, lihat `FORMAT.md` di foldernya |
| `templates/08-proposal-skripsi` | Proposal skripsi format UNIDA Gontor | Hasil pengukuran langsung dari PDF proposal skripsi yang sudah diuji, lihat `FORMAT.md` di foldernya |

Template 01 sampai 05 belum punya PDF acuan. Formatnya format umum
yang diseragamkan satu sama lain (Times New Roman, margin kiri 4 cm
untuk dokumen kuliah, spasi 1,5, indentasi baris pertama 36pt, logo
UNIDA di sampul), dan tiap foldernya punya `FORMAT.md` berisi
disclaimer dan rincian formatnya. Template 06 sampai 08 formatnya
hasil pengukuran langsung dari PDF acuan, rincian pengukurannya juga
ada di `FORMAT.md` masing-masing. Khusus template 06 dan 08, format
PDF acuannya berbeda dari Buku Panduan Skripsi FST (margin, spasi,
dan untuk proposal juga bahasa, struktur, dan gaya sitasi).
Perbandingannya ditulis di `FORMAT.md` masing-masing, dan keduanya
punya variabel `sesuai-panduan` untuk beralih ke format panduan.

## Cara pakai

1. Pasang Typst dari https://typst.app atau `cargo install typst-cli`.
2. Salin folder template yang dibutuhkan ke tempat kerja baru.
3. Buka `main.typ`, ganti variabel di bagian atas (judul, nama, NIM, dan lain-lain).
4. Tulis isi dokumen menggantikan teks contoh.
5. Compile menjadi PDF:

```sh
typst compile main.typ
```

Untuk melihat perubahan secara langsung sambil menulis:

```sh
typst watch main.typ
```

Compile semua template sekaligus ke folder `preview/`:

```sh
make
```

## Catatan

- Font utama Times New Roman. Bila tidak terpasang, Typst otomatis memakai
  Liberation Serif atau Linux Libertine yang bentuknya mirip.
- Sitasi memakai file `refs.bib` standar BibTeX, bisa diisi manual atau
  diekspor dari Zotero dan Mendeley.
- Gambar asli tinggal menggantikan kotak placeholder, contohnya
  `#image("screenshot.png", width: 85%)` di dalam `#figure(...)`.
- Format tiap kampus dan jurnal bisa berbeda. Sesuaikan margin, spasi, dan
  gaya sitasi dengan panduan resmi sebelum mengumpulkan.

## Lisensi

[![License: MITNC-1.1](https://img.shields.io/badge/License-MITNC--1.1-red.svg)](https://github.com/the-shop/mitnc/blob/v1.1/LICENSE)

Repo ini memakai lisensi [MIT + No Capture (MITNC-1.1)](LICENSE): hak ala MIT
untuk semua orang, kecuali pihak yang dikecualikan dalam teks lisensinya.
