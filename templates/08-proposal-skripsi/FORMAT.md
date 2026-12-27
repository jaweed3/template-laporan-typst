# Catatan Format Template Proposal Skripsi

Template ini dibuat dengan mengukur langsung PDF acuan
`Proposal_Skripsi_Gusti_Ahmad_Muttahid_Bilhaq.pdf` (proposal skripsi
Gusti Ahmad Muttahid Bilhaq, 55 halaman, dibuat dengan Google Docs,
sudah disahkan dan diuji 28 April 2026). Semua angka di bawah hasil
pengukuran posisi dan ukuran teks di PDF tersebut, dalam satuan pt
(72pt = 2,54 cm).

Seperti template lain di repo ini, file PDF hasil compile tidak
identik byte-per-byte dengan PDF acuan karena isinya dan mesin
typesetting-nya berbeda. Yang dibuat persis adalah formatnya, dan
hasil compile template diverifikasi ulang dengan pengukuran yang
sama.

## Hasil pengukuran PDF acuan

| Aspek | Terukur di PDF acuan | Di template |
| --- | --- | --- |
| Kertas | A4, satu halaman tabel perbandingan mendatar (landscape) | sama |
| Margin | teks mulai x=113,4pt (4 cm), tepi kanan teks 513pt, judul halaman y=85,5pt (3 cm) | margin kiri 113,4pt, kanan 85,7pt, atas 85pt |
| Font | Times New Roman 12pt | sama |
| Jarak antarbaris | 13,8pt (spasi tunggal) | sama persis |
| Jarak antarparagraf | 23,8pt dari baris terakhir ke baris pertama berikutnya | sama persis |
| Indentasi baris pertama | 36pt (x=149,4pt) | sama |
| Sampul | judul tebal 16pt di tengah mulai y=85,7pt, logo di tengah, nama dan NIM 14pt, blok departemen tebal 14pt mulai y=678,5pt | blok departemen y=680pt, posisi lain mengikuti panjang judul |
| Lembar pengesahan | judul tebal 12pt di tengah, judul skripsi tebal, penguji I dan II sejajar, ketua program studi di tengah bawah, ruang tanda tangan | sama, tanpa tanda tangan |
| Daftar isi | entri 12pt biasa, jarak antarentri 16,8pt, subbagian menjorok 18pt per tingkat, entri pertama y=109,2pt | jarak 17,1pt, menjorok sama, entri pertama y=111,1pt |
| Daftar tabel, gambar, lampiran | halaman tersendiri, gaya entri sama dengan daftar isi | sama, daftar lampiran diisi manual |
| Judul bagian | tebal 12pt "1. Latar Belakang Masalah" di y=85,5pt, isi mulai y=109,3pt | y=84pt dan y=107,8pt |
| Subbagian | tebal 12pt "6.1. Penelitian Terdahulu", "6.2.1 Landasan Teori" | sama, menjorok 18pt dan 36pt |
| Daftar bernomor | nomor di x=131,4pt, teks menggantung di x=149,4pt | sama |
| Keterangan tabel dan gambar | 12pt biasa di tengah, "Tabel 6.1", "Gambar 7.1", keterangan tabel di atas, gambar di bawah | sama, nomor ditulis manual di caption |
| Tabel | garis hitam, kepala tabel tebal di tengah, isi sel 12pt spasi tunggal, tabel jadwal memakai tanda centang | sama |
| Daftar pustaka | gaya APA, indentasi gantung 36pt, spasi tunggal, jarak antarentri 23,8pt | sama, dari `refs.bib` |
| Nomor halaman | tengah bawah 12pt di y=790,9pt, halaman depan tanpa nomor, isi mulai dari 1 | sama |
| Struktur | sampul, pengesahan, daftar isi, daftar tabel, daftar gambar, daftar lampiran, bagian 1 sampai 7, daftar pustaka, lampiran | sama |

## Perbedaan yang diketahui

1. **Indentasi isi tidak konsisten di PDF acuan.** Bagian awal teks
   mulai di x=113,4pt, tetapi di bagian 7 teks mulai di x=127,6pt
   dan subbagiannya juga di x=127,6pt. Template memakai satu sistem
   yang koheren: teks di margin kiri, subbagian menjorok 18pt dan
   36pt mengikuti daftar isi.
2. Logo sampul PDF acuan berupa gambar persegi 141,8 x 141,8pt.
   Logo UNIDA yang dipakai template tingginya sama 141,8pt tetapi
   lebih sempit karena rasio gambarnya berbeda.
3. Lembar pengesahan PDF acuan hasil pindaian bertanda tangan.
   Template membuat ulang susunan teksnya dengan placeholder nama
   dan ruang tanda tangan.
4. Nomor keterangan tabel dan gambar ditulis manual di teks caption
   supaya daftar tabel dan daftar gambar menampilkan nomor yang
   sama persis dengan keterangan di isi.
5. Isi contoh berupa kerangka dan kalimat penuntun mengikuti
   struktur proposal acuan, bukan menyalin isinya. Judul, nama, NIM,
   penguji, dan tanggal diganti variabel di bagian atas `main.typ`.

## Perbandingan dengan Buku Panduan Skripsi FST

Dicek terhadap `panduan-skripsi-fst-unida-2026.pdf` (Draf Buku Panduan
Skripsi Fakultas Saintek 2025-2030, 45 halaman), Bab VIII Panduan
Penulisan Skripsi. Proposal acuan yang sudah diuji ini berbeda cukup
jauh dari buku panduan:

| Aspek | Buku panduan | PDF acuan dan template ini |
| --- | --- | --- |
| Bahasa | Inggris atau Arab, kalimat pasif, kata ganti "penulis" | bahasa Indonesia, kata ganti "saya" |
| Font | Times New Roman 12 | sama |
| Spasi | 2 spasi, jarak antarparagraf 6pt | spasi tunggal |
| Margin | kiri dan atas 4 cm, kanan dan bawah 3 cm | kiri 4 cm, atas 3 cm, kanan sekitar 3 cm |
| Indentasi awal alinea | 1,27 cm | 36pt, sama dengan 1,27 cm |
| Struktur | Halaman Judul, Lembar Pengesahan Proposal, Daftar Isi, BAB I Pendahuluan, BAB II Tinjauan Literatur dan Kerangka Teori, BAB III Metode Penelitian, Daftar Pustaka, Lampiran | sampul, pengesahan, daftar isi, daftar tabel, daftar gambar, daftar lampiran, bagian 1 sampai 7, daftar pustaka, lampiran |
| Bab I | latar belakang, rumusan masalah berbentuk kalimat tanya, tujuan, manfaat | latar belakang, rumusan masalah, batasan masalah, tujuan, kegunaan |
| Bab II | landasan teori, penelitian terdahulu, kerangka berpikir, hipotesis | kajian pustaka berisi penelitian terdahulu dan landasan teori, tanpa kerangka berpikir dan hipotesis |
| Bab III | jenis pendekatan, objek, sumber data, pengumpulan data, analisis data | metode penelitian berisi waktu dan tempat, alat dan bahan, tahapan, sistematika pembahasan |
| Sitasi dan daftar pustaka | Chicago Manual of Style sistem footnote | APA, sitasi dalam teks |

Keputusan pemilik repo: template ini mengikuti buku panduan yang
resmi. Bawaannya sekarang bahasa Inggris, struktur Halaman Judul,
Lembar Pengesahan Proposal, Daftar Isi, CHAPTER I Introduction,
CHAPTER II Literature Review and Theoretical Framework, CHAPTER III
Research Methodology, Bibliography, dan Appendix, dengan rumusan
masalah berbentuk kalimat tanya, kerangka konseptual, hipotesis, dan
sitasi Chicago footnote. Variabel `sesuai-panduan` bawaannya `true`
(margin kiri dan atas 4 cm, kanan dan bawah 3 cm, spasi 2, jarak
antarparagraf 6pt, Chicago); mengubahnya menjadi `false` hanya
mengembalikan margin, spasi, dan gaya daftar pustaka versi PDF
acuan, bahasa dan strukturnya tetap struktur panduan.
