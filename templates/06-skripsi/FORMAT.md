# Catatan Format Template Skripsi

Template ini dibuat dengan mengukur langsung PDF acuan
`Ethesis_4192_skripsi.pdf` (skripsi Muhammad Rizki Hidayatullah,
Teknik Informatika UNIDA Gontor, 68 halaman, diunduh dari perpustakaan
UNIDA pada 27 Desember 2026). Semua angka di bawah adalah hasil
pengukuran posisi dan ukuran teks di PDF tersebut, dalam satuan pt
(72pt = 2,54 cm).

Catatan soal "exact": file PDF hasil compile tidak akan pernah
identik byte-per-byte dengan PDF acuan, karena isinya berbeda dan
mesin typesetting-nya berbeda (Word lawan Typst). Yang dibuat persis
adalah formatnya: ukuran kertas, margin, font, ukuran huruf, jarak
antarbaris, indentasi, gaya judul, daftar isi, keterangan tabel dan
gambar, catatan kaki, daftar pustaka, dan penomoran halaman.
Watermark perpustakaan (logo besar di tengah halaman dan keterangan
unduhan di kaki halaman) sengaja tidak dibuat, sesuai permintaan,
karena akan ditambahkan dengan tool khusus.

## Hasil pengukuran PDF acuan

| Aspek | Terukur di PDF acuan | Di template |
| --- | --- | --- |
| Kertas | A4, 595,28 x 841,89pt | sama |
| Margin | teks mulai x=72pt, tepi kanan teks 526,3pt, judul halaman di y=72,5pt | margin 72pt semua sisi |
| Font utama | Times New Roman 12pt | sama, fallback Liberation Serif |
| Jarak antarbaris isi | 20,7pt (spasi 1,5 ala Word) | sama, terverifikasi dari PDF hasil compile |
| Jarak antarparagraf | baris pertama paragraf berikutnya 34,7pt dari baris terakhir paragraf sebelumnya | sama |
| Judul bab | tebal 12pt di tengah, "Chapter 1 Introduction", di y=72,5pt | sama |
| Subbab | tebal 12pt, nomor "1.1.", menjorok 18pt, di y=93pt | sama persis |
| Baris pertama isi | y=122,1pt, menjorok 36pt dari tepi teks bab | sama persis |
| Abstrak | judul tebal di tengah, teks rata kanan-kiri tanpa indentasi, kata kunci tebal | sama |
| Daftar isi | bab tebal miring 12pt jarak baris 20,9pt, subbab Calibri 10pt jarak baris 13,2pt, nomor subbab di x=94pt | sama |
| Daftar tabel/gambar | miring 10pt, jarak baris 12,2pt | sama |
| Keterangan tabel/gambar | miring 11pt di tengah, format nomor "Table 2. 1" dan "Figure 2. 1", keterangan tabel di atas, gambar di bawah | sama |
| Tabel | garis abu-abu, kepala tabel tebal 12pt berlatar biru muda, isi sel 11pt di tengah | sama |
| Catatan kaki | Calibri 10pt, garis pemisah 144pt dari margin kiri | sama |
| Daftar pustaka | Times New Roman 12pt, spasi tunggal 13,8pt, jarak antarentri 25,8pt, entri pertama di y=110,6pt | sama, kecuali indentasi gantung (lihat di bawah) |
| Nomor halaman | tengah bawah, Times New Roman 12pt, di y=793,7pt | y=790,2pt, selisih 3,5pt |
| Penomoran | sampul dan halaman judul tanpa nomor, pengesahan i, pernyataan ii, kata pengantar iii, abstrak v, daftar isi vi, isi arab mulai 1 | sama, nomor romawi bergeser mengikuti panjang kata pengantar |
| Logo sampul | gambar 99 x 135pt di tengah halaman | placeholder kotak ukuran sama, ganti dengan file logo |

## Perbedaan yang diketahui

1. **Indentasi isi tidak konsisten di PDF acuan.** Bab 1 menjorok
   18pt (teks di x=90pt, baris pertama x=126pt), Bab 2 dan 3 menjorok
   36pt (x=108pt dan x=144pt), Bab 4 dan 5 tidak menjorok (x=72pt).
   Template memakai pola Bab 1 untuk semua bab karena pola itu yang
   sejajar dengan posisi subbab. Kalau mau pola Bab 2, ubah
   `isi-bab` menjadi `pad(left: 36pt, body)`.
2. **Indentasi gantung daftar pustaka** di PDF acuan 36pt (baris
   kedua di x=108pt). Di template hasil compile baris kedua di
   x=90pt karena mesin sitasi Typst mengatur indentasinya sendiri.
3. **Format PDF acuan tidak sama dengan buku panduan.** Panduan
   skripsi FST meminta margin kiri dan atas 4 cm, kanan dan bawah
   3 cm, spasi ganda, dan jarak antarparagraf 6pt. PDF acuan yang
   sudah diterima perpustakaan memakai margin sekitar 2,54 cm dan
   spasi 1,5. Template ini mengikuti PDF acuan, bukan panduan.
   Periksa lagi ke program studi sebelum mengumpulkan.
4. Halaman pengesahan, pernyataan, dan kata pengantar di PDF acuan
   berupa hasil pindaian bertanda tangan. Template membuat ulang
   susunan teksnya dengan placeholder nama dan ruang tanda tangan.
5. Di mesin tanpa Times New Roman dan Calibri, Typst memakai
   Liberation Serif dan Carlito yang metriknya setara, jadi posisi
   teks tetap sama walaupun bentuk hurufnya sedikit berbeda.

## Perbandingan dengan Buku Panduan Skripsi FST

Dicek terhadap `panduan-skripsi-fst-unida-2026.pdf` (Draf Buku Panduan
Skripsi Fakultas Saintek 2025-2030, 45 halaman), Bab VIII Panduan
Penulisan Skripsi. Ada perbedaan nyata antara PDF acuan yang sudah
diterima perpustakaan dan buku panduan:

| Aspek | Buku panduan | PDF acuan dan template ini |
| --- | --- | --- |
| Bahasa | Inggris atau Arab | Inggris, sesuai |
| Font | Times New Roman 12 | sama |
| Spasi | 2 spasi, jarak antarparagraf 6pt | spasi 1,5 |
| Margin | kiri dan atas 4 cm, kanan dan bawah 3 cm | sekitar 2,54 cm semua sisi |
| Indentasi awal alinea | 1,27 cm | 36pt, sama dengan 1,27 cm |
| Judul bab | huruf kapital, tebal, simetris, 4 cm dari tepi atas | "Chapter 1 Introduction", tebal, di tengah, sekitar 2,54 cm dari tepi atas |
| Sitasi dan daftar pustaka | Chicago Manual of Style sistem footnote | sama, Chicago notes |
| Halaman awal | Judul, Abstrak, Lembar Pengesahan, Pernyataan Orisinalitas, Ucapan Terimakasih, Daftar Isi, Daftar Tabel, Daftar Gambar, Daftar Lampiran | sampul, halaman judul, pengesahan, pernyataan, kata pengantar, abstrak, daftar isi, daftar tabel, daftar gambar, tanpa daftar lampiran |
| Bab II | Landasan Teori lalu Penelitian Terdahulu | Penelitian Terdahulu lalu Landasan Teori |
| Bab I | Latar Belakang Studi, Pernyataan Masalah, Tujuan, Signifikansi, Ruang Lingkup, Diskusi Sistematis | sama isinya, nama subbab versi Inggrisnya |

Keputusan pemilik repo: template ini mengikuti buku panduan yang
resmi. Bawaannya sekarang `sesuai-panduan = true`: margin kiri dan
atas 4 cm serta kanan dan bawah 3 cm, spasi 2 dengan jarak
antarparagraf 6pt, judul bab huruf kapital, urutan halaman awal
Judul, Abstrak, Pengesahan, Pernyataan Orisinalitas, Ucapan
Terimakasih, Daftar Isi, Daftar Tabel, Daftar Gambar, Daftar
Lampiran, Bab I dengan subbab panduan, Bab II Landasan Teori sebelum
Penelitian Terdahulu, dan Bab III dengan model penelitian. Mengubah
`sesuai-panduan` menjadi `false` hanya mengembalikan margin, spasi,
dan judul bab versi PDF acuan, strukturnya tetap struktur panduan.
