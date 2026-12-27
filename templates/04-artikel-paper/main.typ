// ============================================================
// Template Artikel / Paper (satu kolom)
// Belum ada PDF acuan, format umum jurnal Indonesia yang
// diseragamkan dengan template lain di repo ini: abstrak dua
// bahasa, IMRaD, sitasi IEEE dari refs.bib. Rinciannya di
// FORMAT.md.
// Compile: typst compile main.typ
// ============================================================

#let judul = "Judul Artikel Ditulis di Sini dengan Huruf Kapital di Setiap Kata Penting"
#let judul-en = "Article Title Written Here in English"
#let penulis = (
  (nama: "Nama Penulis Pertama", afiliasi: "Program Studi, Universitas, Kota, Indonesia", email: "penulis1@contoh.ac.id"),
  (nama: "Nama Penulis Kedua", afiliasi: "Program Studi, Universitas, Kota, Indonesia", email: "penulis2@contoh.ac.id"),
)

// ---------- Pengaturan halaman dan teks ----------
#set page(paper: "a4", margin: 2.54cm, numbering: "1", number-align: bottom + center)
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 11pt, lang: "id")
#set par(justify: true, leading: 10.2pt, spacing: 16.5pt, first-line-indent: (amount: 28pt, all: true))
#set heading(numbering: "1.1")
#show heading: set text(size: 11pt, weight: "bold")
#show heading.where(level: 1): it => block(above: 16.5pt, below: 0pt, it) + v(11pt)
#set figure(supplement: [Gambar])
#show figure.where(kind: table): set figure(supplement: [Tabel])
#show figure.caption: set text(size: 10pt)

// ---------- Judul dan penulis ----------
#align(center)[
  #text(size: 14pt, weight: "bold")[#judul]
  #v(0.2cm)
  #text(size: 11pt, style: "italic")[#judul-en]
  #v(0.5cm)
  #for (i, p) in penulis.enumerate() [
    #text(weight: "bold")[#p.nama]#super[#(i + 1)]#if i < penulis.len() - 1 [, ]
  ]
  #v(0.2cm)
  #for (i, p) in penulis.enumerate() [
    #text(size: 9pt)[#super[#(i + 1)]#p.afiliasi, #p.email] \
  ]
]
#v(0.5cm)

// ---------- Abstrak ----------
#block(inset: (left: 1cm, right: 1cm))[
  #text(weight: "bold")[Abstrak] \
  Tuliskan abstrak dalam satu paragraf: latar belakang singkat, tujuan,
  metode, hasil utama dengan angka, dan kesimpulan. Hindari sitasi dan
  singkatan yang tidak dijelaskan di dalam abstrak.

  #v(0.3cm)
  *Kata kunci:* kata kunci pertama; kata kunci kedua; kata kunci ketiga

  #v(0.5cm)
  #text(weight: "bold")[Abstract] \
  #text(style: "italic")[
    Write the abstract in English with the same content: brief background,
    objective, method, main results with numbers, and conclusion.
  ]

  #v(0.3cm)
  *Keywords:* first keyword; second keyword; third keyword
]
#v(0.5cm)

// ---------- Isi ----------
= Pendahuluan

Paragraf pertama berisi latar belakang dan masalah yang diteliti. Kutip
penelitian terdahulu untuk menunjukkan posisi penelitian ini, misalnya
penelitian sebelumnya @contoh2024 dan @contoh2023. Akhiri pendahuluan dengan
tujuan penelitian dan kontribusi yang ditawarkan.

= Metode

Jelaskan data, alat, dan langkah penelitian secara runtut supaya bisa
diulang oleh peneliti lain. Bila ada diagram alir penelitian, letakkan di
bagian ini.

#figure(
  rect(width: 70%, height: 4cm, stroke: 0.5pt + luma(160))[
    #align(center + horizon)[Tempel diagram alir penelitian di sini]
  ],
  caption: [Diagram alir penelitian],
)

= Hasil dan Pembahasan

Sajikan hasil dalam tabel atau gambar, lalu bahas maknanya. Jangan hanya
mengulang angka di tabel, jelaskan kenapa hasilnya seperti itu dan bagaimana
perbandingannya dengan penelitian terdahulu.

#figure(
  table(
    columns: (1fr, auto, auto),
    stroke: 0.7pt + black,
    align: (left, center, center),
    table.header([*Metode*], [*Akurasi (%)*], [*Waktu (ms)*]),
    [Metode pembanding], [90,1], [12,4],
    [Metode yang diusulkan], [95,3], [8,7],
  ),
  caption: [Perbandingan hasil pengujian],
)

= Kesimpulan

Kesimpulan menjawab tujuan penelitian dalam satu paragraf. Sebutkan hasil
utama dan saran untuk penelitian berikutnya bila ada.

#bibliography("refs.bib", title: [DAFTAR PUSTAKA], style: "ieee")
