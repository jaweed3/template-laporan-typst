# Catatan Format Template Proposal Magang

Template ini dibuat dengan mengukur langsung PDF acuan
`Proposal_Magang_Gusti_Ahmad.pdf` (proposal magang Gusti Ahmad
Muttahid Bilhaq ke Perpustakaan Nasional RI, 9 halaman, dibuat dengan
Google Docs). Semua angka di bawah hasil pengukuran posisi dan ukuran
teks di PDF tersebut, dalam satuan pt (72pt = 2,54 cm).

Seperti template skripsi, file PDF hasil compile tidak identik
byte-per-byte dengan PDF acuan karena isinya dan mesin typesetting-nya
berbeda. Yang dibuat persis adalah formatnya.

## Hasil pengukuran PDF acuan

| Aspek | Terukur di PDF acuan | Di template |
| --- | --- | --- |
| Kertas | A4 | sama |
| Margin | teks mulai x=72pt, tepi kanan teks 526,2pt, judul halaman y=72,5pt | margin 72pt semua sisi |
| Font | Times New Roman 12pt | sama, fallback Liberation Serif |
| Jarak antarbaris | 20,7pt (spasi 1,5) | sama, terverifikasi dari hasil compile |
| Jarak antarparagraf | 30,7pt dari baris terakhir ke baris pertama berikutnya | sama |
| Indentasi baris pertama | 36pt (x=108pt) | sama |
| Sampul | judul tebal 16pt di y=84,2pt, "di" 12pt, nama instansi tebal 14pt, logo 181,5 x 283,5pt di tengah, nama pengaju tebal, blok program studi tebal jarak baris 15,8pt | posisi dalam selisih 5pt, logo UNIDA asli |
| Judul halaman depan | tebal 12pt di tengah (HALAMAN PENGESAHAN, KATA PENGANTAR, DAFTAR ISI) | sama |
| Tabel identitas | label tebal di x=77,2pt, titik dua di x=207pt, jarak baris 21,3pt | sama |
| Daftar isi | entri Times New Roman 12pt biasa, jarak antarentri 25,7pt, subbab menjorok 9,8pt, entri pertama y=103,9pt | sama (entri pertama y=104,3pt) |
| Judul bab | tebal 12pt di tengah "BAB I PENDAHULUAN" y=72,5pt | sama |
| Subbab | tebal 12pt rata kiri "1.1 Latar Belakang" y=107,3pt, isi mulai y=132pt | y=107,6pt dan y=132,4pt |
| Daftar bernomor | nomor di x=90pt, teks menggantung di x=108pt, jarak antarbutir sama dengan jarak baris | sama |
| Tabel jadwal | garis hitam, kepala tabel tebal berlatar abu-abu, lebar kolom 53pt, 113pt, sisanya, isi sel 12pt | sama |
| Nomor halaman | tengah bawah 10pt di y=784,3pt, sampul tanpa nomor, pengesahan sampai daftar isi 1 sampai 3, isi mulai lagi dari 1 | sama, y=790,4pt |
| Struktur | sampul, pengesahan, kata pengantar, daftar isi, BAB I Pendahuluan, BAB II Metodologi dan Rencana Kerja, BAB III Penutup | sama |

## Perbedaan yang diketahui

1. Di mesin tanpa Times New Roman, Typst memakai Liberation Serif
   yang metriknya setara, jadi posisi teks tetap sama walaupun
   bentuk hurufnya sedikit berbeda. Di laptop Windows atau Mac yang
   ada Times New Roman-nya, font aslinya yang terpakai.
2. Nomor halaman template 6pt lebih rendah dari PDF acuan karena
   posisi footer Typst.
3. Isi contoh di template berupa kerangka dan kalimat penuntun,
   bukan menyalin isi proposal acuan. Nama, NIM, instansi, dan
   tanggal diganti variabel di bagian atas `main.typ`.
