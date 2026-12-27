// ============================================================
// Template Proposal Skripsi (format terukur dari
// Proposal_Skripsi_Gusti_Ahmad_Muttahid_Bilhaq.pdf, 55 halaman,
// Google Docs). Semua ukuran hasil pengukuran langsung dari PDF
// aslinya, rinciannya di FORMAT.md.
//
// Cara pakai: ganti variabel di bawah, tulis isi tiap bagian,
// lalu compile: typst compile main.typ
//
// PENTING: format PDF acuan berbeda dari Buku Panduan Skripsi FST
// (bahasa Indonesia, spasi tunggal, sitasi APA lawan bahasa Inggris
// atau Arab, spasi 2, sitasi Chicago footnote). Ubah sesuai-panduan
// menjadi true untuk memakai format panduan pada margin, spasi, dan
// gaya daftar pustaka. Bahasa dan struktur bab tetap harus
// disesuaikan sendiri. Perbandingan lengkap ada di FORMAT.md.
// ============================================================

#let sesuai-panduan = false
#let judul = [JUDUL PROPOSAL SKRIPSI DITULIS DENGAN HURUF KAPITAL]
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let tanggal-uji = "28 April 2026"
#let penguji-1 = ("Nama Penguji I, M.Kom.", "NIY. ")
#let penguji-2 = ("Nama Penguji II, M.Kom.", "NIY. ")
#let kaprodi = ("Nama Ketua Program Studi, S.ST., M.T.", "NIY. 000000")
#let tahun = "2026"

// ---------- Format terukur ----------
// A4, margin kiri 113,4pt (4 cm), kanan 82,7pt, atas 85pt (3 cm).
// Times New Roman 12pt, spasi tunggal 13,8pt, jarak antarparagraf
// 23,8pt, indentasi baris pertama 36pt.
#set page(paper: "a4", margin: if sesuai-panduan { (left: 4cm, right: 3cm, top: 4cm, bottom: 3cm) } else { (left: 113.4pt, right: 85.7pt, top: 85pt, bottom: 72pt) })
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 12pt, lang: "id")
#set par(justify: true, leading: if sesuai-panduan { 19.8pt } else { 5.5pt }, spacing: if sesuai-panduan { 23.5pt } else { 15.4pt }, first-line-indent: (amount: 36pt, all: true))

// Judul bagian tebal 12pt: "1. Latar Belakang Masalah",
// "6.1. Penelitian Terdahulu", "6.2.1 Landasan Teori".
#set heading(numbering: (..nums) => {
  if nums.len() == 1 { str(nums.at(0)) + "." }
  else if nums.len() == 2 { nums.pos().map(str).join(".") + "." }
  else { nums.pos().map(str).join(".") }
})
#show heading: set text(size: 12pt, weight: "bold")
#show heading.where(level: 1): it => {
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: image)).update(0)
  block(above: 10pt, below: 0pt, it) + v(15.5pt)
}
#show heading.where(level: 2): it => pad(left: 18pt, block(above: 10pt, below: 0pt, it)) + v(10pt)
#show heading.where(level: 3): it => pad(left: 36pt, block(above: 10pt, below: 0pt, it)) + v(10pt)
#let judul-depan(teks, outlined: false) = {
  pagebreak(weak: true)
  align(center, heading(level: 1, numbering: none, outlined: outlined)[#teks]) + v(8pt)
}

// Daftar isi, tabel, gambar: entri 12pt biasa, jarak antarentri
// 16,8pt, subbagian menjorok 18pt per tingkat.
#show outline.entry: set text(size: 12pt)
#show outline.entry: set block(spacing: 8.8pt)
#set outline(indent: n => n * 18pt)

// Keterangan tabel di atas dan gambar di bawah, 12pt biasa di
// tengah. Nomor keterangan ditulis manual di teks caption
// ("Tabel 6.1 ...", "Gambar 7.1 ...") supaya daftar tabel dan
// daftar gambar menampilkan nomor yang sama persis.
#set figure(numbering: none, gap: 10pt)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: bottom)
#show figure.caption: set text(size: 12pt)
#show figure.caption: set par(justify: false, first-line-indent: 0pt)
#set figure.caption(separator: [ ])

// Tabel: garis hitam, kepala tabel tebal di tengah, isi 12pt.
#show table.cell.where(y: 0): set text(weight: "bold")
#set table(stroke: 0.7pt + black, inset: (x: 5pt, y: 4pt))

// Daftar bernomor: nomor menjorok 18pt, teks menggantung 36pt.
#set enum(indent: 18pt, body-indent: 15pt, spacing: 6pt)

// ---------- Sampul (tanpa nomor halaman) ----------
#page(numbering: none)[
  #set par(justify: false, first-line-indent: 0pt, leading: 10.6pt, spacing: 12pt)
  #align(center)[
    #text(size: 16pt, weight: "bold")[#judul]
    #v(130pt)
    #image("logo-unida.png", height: 141.8pt)
    #v(24pt)
    #text(size: 14pt)[#upper(nama)] \
    #text(size: 14pt)[NIM: #nim]
    #v(202pt)
    #text(size: 14pt, weight: "bold")[
      DEPARTMENT OF INFORMATICS \
      FACULTY OF SCIENCE AND TECHNOLOGY \
      UNIVERSITY OF DARUSSALAM GONTOR \
      #tahun
    ]
  ]
]

// ---------- Lembar pengesahan ----------
#page(numbering: none)[
  #set par(justify: false, first-line-indent: 0pt, leading: 6pt, spacing: 12pt)
  #align(center)[
    #text(weight: "bold")[LEMBAR PENGESAHAN] \
    #text(weight: "bold")[PROPOSAL SKRIPSI]
    #v(20pt)
    #text(weight: "bold")[#judul]
    #v(24pt)
    Diajukan oleh: \
    #text(weight: "bold")[#nama] \
    #text(weight: "bold")[NIM: #nim]
    #v(12pt)
    Telah disahkan dan diuji pada \
    #tanggal-uji
    #v(12pt)
    Menyetujui,
  ]
  #v(24pt)
  #grid(columns: (1fr, 1fr), column-gutter: 20pt,
    [Penguji I, #v(72pt) #penguji-1.at(0) \ #penguji-1.at(1)],
    [Penguji II, #v(72pt) #penguji-2.at(0) \ #penguji-2.at(1)],
  )
  #v(28pt)
  #align(center)[
    Mengetahui, \
    Ketua Program Studi \
    Teknik Informatika
    #v(64pt)
    #kaprodi.at(0) \
    #kaprodi.at(1)
  ]
]

// ---------- Daftar isi, tabel, gambar, lampiran ----------
#judul-depan[DAFTAR ISI]
#v(-8pt)
#outline(title: none, depth: 3)

#judul-depan[DAFTAR TABEL]
#v(-8pt)
#outline(title: none, target: figure.where(kind: table))

#judul-depan[DAFTAR GAMBAR]
#v(-8pt)
#outline(title: none, target: figure.where(kind: image))

#judul-depan[DAFTAR LAMPIRAN]
#set par(first-line-indent: 0pt, spacing: 8.8pt)
Lampiran 1. Judul lampiran pertama #box(width: 1fr, repeat[.]) 35 \
Lampiran 2. Judul lampiran kedua #box(width: 1fr, repeat[.]) 43
#set par(first-line-indent: (amount: 36pt, all: true), spacing: if sesuai-panduan { 23.5pt } else { 15.4pt })

// ---------- Isi: nomor halaman arab mulai 1, tengah bawah ----------
#pagebreak()
#set page(numbering: "1", number-align: bottom + center)
#counter(page).update(1)
#counter(heading).update(0)

= Latar Belakang Masalah
Tuliskan latar belakang masalah penelitian. Paragraf pertama dan
seterusnya menjorok 36pt, spasi tunggal, rata kanan-kiri, seperti
format aslinya. Kutipan ditulis dengan gaya APA di dalam teks,
misalnya (Penulis, 2024).

Paragraf berikutnya menguraikan kesenjangan antara kondisi saat ini
dan kondisi yang diharapkan, sampai terlihat jelas masalah yang
akan diselesaikan oleh penelitian ini.

= Rumusan Masalah
Berdasarkan latar belakang di atas, rumusan masalah dalam penelitian
ini adalah sebagai berikut:
+ Rumusan masalah pertama.
+ Rumusan masalah kedua.

= Batasan Masalah
Agar penelitian terarah, batasan masalah ditetapkan sebagai berikut:
+ Batasan pertama penelitian.
+ Batasan kedua penelitian.

= Tujuan Penelitian
Dari rumusan masalah yang telah dituliskan di atas, maka tujuan dari
penelitian yang dilakukan adalah sebagai berikut:
+ Tujuan pertama penelitian.
+ Tujuan kedua penelitian.

= Kegunaan Penelitian
#pad(left: 18pt, text(weight: "bold")[1) Kegunaan Teoritis])
Secara teoritis, penelitian ini diharapkan memberikan kontribusi
pada pengembangan ilmu di bidang yang diteliti.

#pad(left: 18pt, text(weight: "bold")[2) Kegunaan Praktis])
Secara praktis, penelitian ini diharapkan memberikan manfaat bagi
pihak-pihak yang terkait dengan objek penelitian.

= Kajian Pustaka
== Penelitian Terdahulu
Uraikan penelitian terdahulu yang relevan satu per satu, lalu
rangkum perbandingannya dalam tabel seperti contoh berikut. Tabel
yang lebar diletakkan pada halaman mendatar (landscape).

#page(flipped: true, margin: (left: 85pt, right: 85pt, top: 85pt, bottom: 72pt))[
  #figure(
    table(
      columns: (28pt, 70pt, 100pt, 85pt, 100pt, 95pt, 125pt),
      align: (center + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
      table.header([No], [Penulis (Tahun)], [Judul], [Metode], [Hasil], [Persamaan dengan Penelitian ini], [Perbedaan dengan Penelitian ini]),
      [1], [Penulis (2024)], [Judul penelitian terdahulu], [Metode yang digunakan], [Hasil penelitian], [Persamaan dengan penelitian ini], [Perbedaan dengan penelitian ini],
      [2], [Penulis (2025)], [Judul penelitian terdahulu], [Metode yang digunakan], [Hasil penelitian], [Persamaan dengan penelitian ini], [Perbedaan dengan penelitian ini],
    ),
    caption: [Tabel 6.1 Perbandingan Penelitian Terdahulu],
  )
]

=== Subtopik Penelitian Terdahulu Pertama
Kelompokkan penelitian terdahulu menurut subtopiknya bila perlu,
seperti pada format aslinya.

== Landasan Teori
=== Teori Pertama
Uraikan teori yang menjadi landasan penelitian, lengkap dengan
kutipan sumbernya.

=== Teori Kedua
Uraikan teori berikutnya yang relevan dengan metode dan teknologi
yang digunakan.

= Metode Penelitian
== Waktu dan Tempat Penelitian
Penelitian ini dilaksanakan di lokasi penelitian, selama jangka
waktu yang direncanakan. Rincian jadwal pelaksanaan penelitian
disajikan dalam tabel berikut.

#figure(
  table(
    columns: (28pt, 1fr, 45pt, 45pt, 45pt, 45pt, 45pt),
    align: (center + horizon, left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    table.header([No], [Tahapan Penelitian], [Mei 2026], [Jun 2026], [Jul 2026], [Aug 2026], [Sep 2026]),
    [1], [Studi literatur dan analisis kebutuhan sistem], [✔], [], [], [], [],
    [2], [Perancangan sistem], [], [✔], [], [], [],
    [3], [Implementasi sistem], [], [], [✔], [✔], [],
    [4], [Pengujian dan evaluasi sistem], [], [], [], [✔], [],
    [5], [Analisis data dan penyusunan laporan], [], [], [], [], [✔],
  ),
  caption: [Tabel 7.1 Jadwal Pelaksanaan Penelitian],
)

== Alat dan Bahan Penelitian
=== Perangkat Keras (Hardware)
Sebutkan perangkat keras yang digunakan beserta spesifikasinya,
dapat dirangkum dalam tabel.

=== Perangkat Lunak (Software)
Sebutkan perangkat lunak yang digunakan beserta fungsinya.

=== Bahan Penelitian
Sebutkan bahan dan data yang digunakan dalam penelitian.

== Tahapan Penelitian
#figure(
  rect(width: 100%, height: 160pt, stroke: 0.7pt + luma(170))[
    #align(center + horizon)[Tempel diagram tahapan penelitian di sini]
  ],
  caption: [Gambar 7.1 Metode Pengembangan yang Digunakan],
)
Penelitian ini dilaksanakan melalui tahapan yang saling
berkesinambungan sebagaimana diuraikan berikut.

=== Studi Literatur dan Analisis Kebutuhan Sistem
Uraikan tahap pertama penelitian.

=== Perancangan Sistem
Uraikan tahap perancangan, termasuk diagram yang digunakan.

=== Implementasi Sistem
Uraikan tahap implementasi sistem.

=== Pengujian dan Evaluasi Sistem
Uraikan cara pengujian dan evaluasi, misalnya black box testing dan
kuesioner kegunaan.

=== Analisis Data dan Penyusunan Laporan
Uraikan tahap analisis data dan penyusunan laporan akhir.

== Sistematika Pembahasan
Penelitian ini akan menggunakan sistematika penulisan sebagai
berikut:

#set par(first-line-indent: 0pt, spacing: 6pt)
#text(weight: "bold")[BAB 1: PENDAHULUAN] \
#pad(left: 18pt)[1. Latar Belakang Masalah \ 2. Rumusan Masalah \ 3. Tujuan Penelitian \ 4. Kegunaan Penelitian]
#text(weight: "bold")[BAB 2: KAJIAN PUSTAKA] \
#pad(left: 18pt)[1. Penelitian Terdahulu \ 2. Landasan Teori]
#text(weight: "bold")[BAB 3: METODE PENELITIAN] \
#pad(left: 18pt)[1. Waktu dan Tempat Penelitian \ 2. Alat dan Bahan Penelitian \ 3. Tahapan Penelitian]
#text(weight: "bold")[BAB 4: HASIL DAN PEMBAHASAN] \
#text(weight: "bold")[BAB 5: PENUTUP] \
#pad(left: 18pt)[1. Kesimpulan \ 2. Saran]
#text(weight: "bold")[DAFTAR PUSTAKA] \
#text(weight: "bold")[LAMPIRAN-LAMPIRAN]
#set par(first-line-indent: (amount: 36pt, all: true), spacing: if sesuai-panduan { 23.5pt } else { 15.4pt })

// ---------- Daftar pustaka APA ----------
#judul-depan(outlined: true)[DAFTAR PUSTAKA]
#v(8pt)
#set par(first-line-indent: 0pt, hanging-indent: 36pt, spacing: if sesuai-panduan { 23.5pt } else { 15.4pt })
#bibliography("refs.bib", title: none, style: if sesuai-panduan { "chicago-notes" } else { "apa" }, full: true)

// ---------- Lampiran ----------
#judul-depan(outlined: true)[LAMPIRAN]
#set par(first-line-indent: 0pt)
#text(weight: "bold")[Lampiran 1.] \
Judul lampiran pertama
#v(12pt)
#rect(width: 100%, height: 320pt, stroke: 0.7pt + luma(170))[
  #align(center + horizon)[Tempel dokumen lampiran di sini]
]
