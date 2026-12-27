// ============================================================
// Template Proposal Proyek / Kegiatan
// Cocok untuk proposal lomba, proyek mata kuliah, dan kegiatan.
// Belum ada PDF acuan, format umum yang diseragamkan dengan
// template lain di repo ini. Rinciannya di FORMAT.md.
// Compile: typst compile main.typ
// ============================================================

#let judul = "Judul Proposal Ditulis di Sini"
#let subjudul = "Subjudul atau nama lomba / program, bila ada"
#let tim = "Nama Tim"
#let ketua = "Nama Ketua"
#let anggota = ("Nama Anggota 1", "Nama Anggota 2")
#let institusi = "Universitas Darussalam Gontor"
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

// ---------- Sampul ----------
#page(numbering: none)[
  #align(center)[
    #v(3cm)
    #text(size: 14pt, weight: "bold")[PROPOSAL]
    #v(0.6cm)
    #text(size: 16pt, weight: "bold")[#judul]
    #v(0.4cm)
    #subjudul
    #v(1cm)
    #image("logo-unida.png", height: 4cm)
    #v(1cm)
    #table(
      columns: (auto, auto), stroke: none, align: left,
      [Tim], [: #tim],
      [Ketua], [: #ketua],
      ..anggota.enumerate().map(((i, nama)) => ([Anggota #(i + 1)], [: #nama])).flatten(),
    )
    #v(2.5cm)
    #institusi \
    #tanggal
  ]
]
#counter(page).update(1)

// ---------- Ringkasan ----------
#heading(numbering: none)[RINGKASAN]

Satu paragraf ringkasan: masalah apa yang diselesaikan, solusi yang
ditawarkan, dan hasil yang diharapkan. Bagian ini yang pertama dibaca
penilai, jadi tuliskan yang paling penting saja, maksimal setengah halaman.

#outline(title: [DAFTAR ISI], indent: auto)
#pagebreak()
#counter(page).update(1)
#counter(heading).update(0)

// ---------- Isi ----------
= Latar Belakang

Jelaskan masalah yang ada di lapangan dan kenapa masalah itu perlu
diselesaikan. Sertakan data atau fakta pendukung bila ada, misalnya hasil
survei, observasi, atau laporan resmi. Akhiri dengan tawaran solusi yang
diajukan dalam proposal ini.

= Rumusan Masalah

+ Masalah pertama yang akan diselesaikan.
+ Masalah kedua yang akan diselesaikan.

= Tujuan

Tujuan proposal ini adalah sebagai berikut.

+ Tujuan pertama, sesuaikan dengan rumusan masalah.
+ Tujuan kedua, sesuaikan dengan rumusan masalah.

= Solusi yang Ditawarkan

Jelaskan solusi secara konkret: bentuknya apa, cara kerjanya bagaimana, dan
siapa penggunanya. Bila solusinya berupa aplikasi atau sistem, tambahkan
gambar rancangan atau tangkapan layar prototipe di bagian ini.

#figure(
  rect(width: 85%, height: 5cm, stroke: 0.5pt + luma(160))[
    #align(center + horizon)[Tempel gambar rancangan / prototipe di sini]
  ],
  caption: [Rancangan solusi yang ditawarkan],
)

== Keunggulan Solusi

- Keunggulan pertama dibanding cara yang sudah ada.
- Keunggulan kedua dibanding cara yang sudah ada.

= Metode Pelaksanaan

Jelaskan tahapan pengerjaan dari awal sampai selesai. Tahapannya bisa berupa
studi literatur, perancangan, pembuatan, pengujian, dan evaluasi. Sebutkan
juga alat dan bahan yang dipakai.

= Jadwal Kegiatan

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto, auto),
    stroke: 0.7pt + black,
    table.header([*No*], [*Kegiatan*], [*Bulan 1*], [*Bulan 2*], [*Bulan 3*], [*Bulan 4*]),
    [1], [Studi literatur dan survei], [x], [], [], [],
    [2], [Perancangan sistem], [x], [x], [], [],
    [3], [Pembuatan dan pengujian], [], [x], [x], [],
    [4], [Evaluasi dan laporan akhir], [], [], [x], [x],
  ),
  caption: [Jadwal pelaksanaan kegiatan],
)

= Rancangan Anggaran

#figure(
  table(
    columns: (auto, 1fr, auto, auto, auto),
    stroke: 0.7pt + black,
    align: (center, left, center, right, right),
    table.header([*No*], [*Kebutuhan*], [*Jumlah*], [*Harga Satuan*], [*Total*]),
    [1], [Kebutuhan pertama], [1], [Rp500.000], [Rp500.000],
    [2], [Kebutuhan kedua], [2], [Rp250.000], [Rp500.000],
    table.cell(colspan: 4, align: right)[*Total*], [*Rp1.000.000*],
  ),
  caption: [Rancangan anggaran biaya],
)

= Penutup

Tutup dengan harapan bahwa proposal ini dapat diterima dan dilaksanakan
sesuai rencana. Bila perlu, sebutkan luaran yang dijanjikan, misalnya laporan
akhir, prototipe, atau artikel.
