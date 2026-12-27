// ============================================================
// Template Laporan Praktikum
// Belum ada PDF acuan, format umum yang diseragamkan dengan
// template lain di repo ini. Rinciannya di FORMAT.md.
// Cara pakai: ganti variabel di bawah ini, lalu tulis isinya.
// Compile: typst compile main.typ
// ============================================================

#let mata-kuliah = "Basis Data 2"
#let pertemuan = "Pertemuan 15"
#let judul = "Judul Praktikum Ditulis di Sini"
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let kelas = "TI A3"
#let dosen = "Nama Dosen Pengampu"
#let tanggal = "27 Desember 2026"

// ---------- Pengaturan halaman dan teks ----------
#set page(paper: "a4", margin: (left: 4cm, right: 3cm, top: 3cm, bottom: 3cm), numbering: "1", number-align: bottom + center)
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 12pt, lang: "id")
#set par(justify: true, leading: 12.9pt, spacing: 20.6pt, first-line-indent: (amount: 36pt, all: true))
#set heading(numbering: "1.1")
#show heading: set text(size: 12pt, weight: "bold")
#show heading.where(level: 1): it => block(above: 20.7pt, below: 0pt, it) + v(13.8pt)
#set figure(supplement: [Gambar])
#show figure.where(kind: table): set figure(supplement: [Tabel])
#set raw(theme: none)
#show raw.where(block: true): it => block(
  fill: luma(245), inset: 8pt, radius: 2pt, width: 100%,
  text(font: ("Consolas", "DejaVu Sans Mono"), size: 10pt)[#it],
)

// ---------- Sampul ----------
#page(numbering: none)[
  #align(center)[
    #v(3cm)
    #text(size: 14pt, weight: "bold")[LAPORAN PRAKTIKUM]
    #v(0.4cm)
    #text(size: 14pt, weight: "bold")[#upper(mata-kuliah)]
    #v(0.4cm)
    #text(size: 12pt)[#pertemuan]
    #v(0.8cm)
    #image("logo-unida.png", height: 3.5cm)
    #v(0.8cm)
    #text(size: 14pt, weight: "bold")[#judul]
    #v(3cm)
    #table(
      columns: (auto, auto), stroke: none, align: left,
      [Nama], [: #nama],
      [NIM], [: #nim],
      [Kelas], [: #kelas],
      [Dosen Pengampu], [: #dosen],
    )
    #v(3cm)
    #tanggal
  ]
]
#counter(page).update(1)

// ---------- Isi ----------
= Tujuan Praktikum

Tuliskan tujuan praktikum dalam satu atau dua kalimat sederhana. Contohnya,
praktikum ini bertujuan agar mahasiswa dapat membuat dan menjalankan query
sederhana pada basis data yang sudah dibuat pada pertemuan sebelumnya.

= Dasar Teori

Tuliskan teori singkat yang dipakai pada praktikum ini, cukup dua atau tiga
paragraf. Ambil dari modul atau materi kuliah, lalu tulis ulang dengan bahasa
sendiri. Tidak perlu panjang, yang penting nyambung dengan langkah kerja di
bawahnya.

= Alat dan Bahan

- Laptop dengan aplikasi yang dipakai pada praktikum ini.
- Koneksi internet untuk mengakses server atau layanan yang dibutuhkan.
- File atau data pendukung dari modul praktikum.

= Langkah Kerja

Tuliskan langkah kerja secara berurutan. Setiap langkah cukup satu atau dua
kalimat, supaya mudah diikuti ulang.

+ Buka aplikasi yang digunakan, lalu masuk dengan akun masing-masing.
+ Buat basis data baru sesuai nama yang ditentukan pada modul.
+ Jalankan perintah berikut untuk membuat tabel.

```sql
CREATE TABLE mahasiswa (
  nim VARCHAR(20) PRIMARY KEY,
  nama VARCHAR(100),
  kelas VARCHAR(10)
);
```

4. Masukkan beberapa data contoh ke dalam tabel tersebut.
5. Tampilkan isi tabel untuk memastikan data sudah tersimpan.

= Hasil dan Pembahasan

Tampilkan hasil praktikum di bagian ini. Setiap poin hasil sebaiknya disertai
screenshot sebagai bukti, lalu diberi penjelasan singkat di bawahnya.

#figure(
  rect(width: 85%, height: 5cm, stroke: 0.5pt + luma(160))[
    #align(center + horizon)[Tempel screenshot hasil di sini]
  ],
  caption: [Hasil menjalankan perintah pada langkah kerja],
)

Berdasarkan gambar di atas, perintah yang dijalankan berhasil tanpa error dan
data yang dimasukkan sudah tampil sesuai isi tabel. Jika ada error yang sempat
muncul, tuliskan errornya apa dan bagaimana cara memperbaikinya. Bagian ini
yang biasanya paling diperhatikan dosen.

Contoh tabel hasil pengamatan:

#figure(
  table(
    columns: (auto, 1fr, auto),
    stroke: 0.7pt + black,
    table.header([*No*], [*Pengujian*], [*Hasil*]),
    [1], [Membuat tabel mahasiswa], [Berhasil],
    [2], [Menambah data mahasiswa], [Berhasil],
    [3], [Menampilkan isi tabel], [Berhasil],
  ),
  caption: [Ringkasan hasil pengujian],
)

= Kesimpulan

Tuliskan kesimpulan dalam satu paragraf pendek. Sebutkan apa yang sudah
dikerjakan, apakah hasilnya sesuai tujuan, dan kendala yang ditemui bila ada.

= Daftar Pustaka

Tuliskan sumber yang benar-benar dipakai, misalnya modul praktikum dan
dokumentasi resmi aplikasi yang digunakan. Formatnya cukup nama penulis,
tahun, judul, dan penerbit atau alamat situsnya.
