# Template Laporan Typst

Template [Typst](https://typst.app) yang insyaallah sudah disesuaikan
dengan kebutuhan mahasiswa UNIDA Gontor: praktikum, makalah, proposal,
artikel, magang, proposal skripsi, dan skripsi.

| Folder | Isi |
| --- | --- |
| `templates/01-laporan-praktikum` | Laporan praktikum per pertemuan |
| `templates/02-makalah` | Makalah dan tugas kuliah |
| `templates/03-proposal-proyek` | Proposal lomba, proyek, kegiatan |
| `templates/04-artikel-paper` | Artikel atau paper satu kolom |
| `templates/05-laporan-magang` | Laporan magang atau PKL |
| `templates/06-skripsi` | Skripsi bahasa Inggris |
| `templates/07-proposal-magang` | Proposal magang |
| `templates/08-proposal-skripsi` | Proposal skripsi bahasa Inggris |

Salin foldernya, ganti variabel di atas `main.typ`, tulis isinya,
lalu `typst compile main.typ`. Compile semua: `make`.

Catatan:

- 01 sampai 05 format umum, belum ada PDF acuan. Rincian dan
  disclaimer ada di `FORMAT.md` tiap folder.
- 06 dan 08 insyaallah sudah disesuaikan dengan
  [Buku Panduan Skripsi FST](docs/panduan-skripsi-fst-unida-2026.pdf).
  Perbandingan dengan PDF acuan ada di `FORMAT.md` masing-masing.
- 07 format terukur dari PDF proposal magang yang sudah jadi.
- Font Times New Roman, fallback Liberation Serif. Sitasi dari
  `refs.bib`. Tetap cek panduan resmi sebelum mengumpulkan.

[![License: MITNC-1.1](https://img.shields.io/badge/License-MITNC--1.1-red.svg)](https://github.com/the-shop/mitnc/blob/v1.1/LICENSE)
Lisensi [MIT + No Capture (MITNC-1.1)](LICENSE).
