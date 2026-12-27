// ============================================================
// Template Makalah / Tugas Kuliah
// Belum ada PDF acuan, format umum kampus Indonesia yang
// diseragamkan dengan template lain di repo ini: A4, Times New
// Roman 12, spasi 1,5, margin kiri 4 cm dan sisi lain 3 cm.
// Rinciannya di FORMAT.md.
// Compile: typst compile main.typ
// ============================================================

#let judul = "Judul Makalah Ditulis di Sini, Boleh Dua Baris"
#let mata-kuliah = "Nama Mata Kuliah"
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let kelas = "TI A3"
#let dosen = "Nama Dosen Pengampu"
#let program-studi = "Teknik Informatika"
#let fakultas = "Fakultas Sains dan Teknologi"
#let universitas = "Universitas Darussalam Gontor"
#let tahun = "2026"

// ---------- Pengaturan halaman dan teks ----------
#set page(
  paper: "a4",
  margin: (left: 4cm, right: 3cm, top: 3cm, bottom: 3cm),
  numbering: "1",
  number-align: bottom + center,
)
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 12pt, lang: "id")
#set par(justify: true, leading: 12.9pt, spacing: 20.6pt, first-line-indent: (amount: 36pt, all: true))
#set heading(numbering: "1.1")
#show heading: set text(size: 12pt, weight: "bold")
#show heading.where(level: 1): it => align(center, block(above: 20.7pt, below: 0pt, it)) + v(13.8pt)
#set figure(supplement: [Gambar])
#show figure.where(kind: table): set figure(supplement: [Tabel])

// ---------- Sampul ----------
#page(numbering: none)[
  #align(center)[
    #v(2.5cm)
    #text(size: 14pt, weight: "bold")[MAKALAH]
    #v(0.5cm)
    #text(size: 14pt, weight: "bold")[#upper(judul)]
    #v(1cm)
    Disusun untuk memenuhi tugas mata kuliah #mata-kuliah
    #v(1cm)
    #image("logo-unida.png", height: 4cm)
    #v(1cm)
    #table(
      columns: (auto, auto), stroke: none, align: left,
      [Nama], [: #nama],
      [NIM], [: #nim],
      [Kelas], [: #kelas],
      [Dosen Pengampu], [: #dosen],
    )
    #v(2.5cm)
    #text(weight: "bold")[#upper(program-studi)] \
    #text(weight: "bold")[#upper(fakultas)] \
    #text(weight: "bold")[#upper(universitas)] \
    #text(weight: "bold")[#tahun]
  ]
]
#counter(page).update(1)

// ---------- Daftar isi ----------
#outline(title: [DAFTAR ISI], indent: auto)
#pagebreak()
#counter(page).update(1)
#counter(heading).update(0)

// ---------- Isi ----------
= PENDAHULUAN

== Latar Belakang

Paragraf pertama berisi latar belakang masalah yang dibahas. Jelaskan kenapa
topik ini penting dan apa kaitannya dengan mata kuliah. Tulis dengan bahasa
sendiri, jangan menyalin mentah-mentah dari sumber. Bila mengutip pendapat
penulis lain, beri sitasi seperti ini @contoh2024.

Paragraf kedua biasanya mempersempit pembahasan ke masalah yang akan dibahas
dalam makalah ini. Akhiri latar belakang dengan kalimat yang mengantar ke
rumusan masalah.

== Rumusan Masalah

Berdasarkan latar belakang di atas, rumusan masalah dalam makalah ini adalah
sebagai berikut.

+ Apa pengertian dari topik yang dibahas?
+ Bagaimana cara kerja atau penerapannya?
+ Apa kelebihan dan kekurangannya?

== Tujuan Penulisan

Tujuan penulisan makalah ini adalah untuk menjawab rumusan masalah di atas,
yaitu memahami pengertian, cara kerja, serta kelebihan dan kekurangan topik
yang dibahas.

= PEMBAHASAN

== Pengertian

Tuliskan pengertian menurut para ahli atau sumber yang kredibel, lengkap
dengan sitasinya. Contoh sitasi dari buku @contohbuku2020 dan dari artikel
jurnal @contoh2024. Daftar pustakanya otomatis tersusun dari file refs.bib,
jadi cukup tambahkan entri baru di file itu setiap memakai sumber baru.

== Cara Kerja atau Penerapan

Jelaskan cara kerja atau contoh penerapannya secara berurutan. Bila perlu,
tambahkan gambar atau tabel seperlunya saja. Contoh tabel sederhana:

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    stroke: 0.7pt + black,
    table.header([*No*], [*Aspek*], [*Keterangan*]),
    [1], [Aspek pertama], [Penjelasan singkat],
    [2], [Aspek kedua], [Penjelasan singkat],
  ),
  caption: [Contoh tabel pembahasan],
)

== Kelebihan dan Kekurangan

Uraikan kelebihan dan kekurangannya berdasarkan sumber yang dibaca, bukan
sekadar pendapat pribadi. Bila ada perbedaan pendapat antarpenulis, sebutkan
juga di bagian ini.

= PENUTUP

== Kesimpulan

Kesimpulan menjawab rumusan masalah secara singkat, satu poin untuk setiap
pertanyaan. Tidak perlu mengulang seluruh isi pembahasan.

== Saran

Tuliskan saran yang masuk akal, misalnya untuk pembaca yang ingin mempelajari
topik ini lebih lanjut atau menerapkannya.

#pagebreak()
#bibliography("refs.bib", title: [DAFTAR PUSTAKA], style: "american-psychological-association")
