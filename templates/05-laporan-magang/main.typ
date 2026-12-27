// ============================================================
// Template Laporan Magang / PKL
// Termasuk lembar pengesahan dan logbook harian di lampiran.
// Belum ada PDF acuan, format umum yang diseragamkan dengan
// template lain di repo ini. Rinciannya di FORMAT.md.
// Sesuaikan dengan panduan magang fakultas bila sudah ada.
// Compile: typst compile main.typ
// ============================================================

#let judul = "Laporan Praktik Kerja Lapangan di Nama Instansi"
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let program-studi = "Teknik Informatika"
#let fakultas = "Fakultas Sains dan Teknologi"
#let universitas = "Universitas Darussalam Gontor"
#let instansi = "Nama Instansi Tempat Magang"
#let periode = "Maret sampai Agustus 2027"
#let dosen-pembimbing = "Nama Dosen Pembimbing"
#let pembimbing-lapangan = "Nama Pembimbing Lapangan"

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
    #text(size: 14pt, weight: "bold")[LAPORAN MAGANG]
    #v(0.6cm)
    #text(size: 14pt, weight: "bold")[#upper(judul)]
    #v(1cm)
    Periode #periode
    #v(1cm)
    #image("logo-unida.png", height: 4cm)
    #v(1cm)
    #table(
      columns: (auto, auto), stroke: none, align: left,
      [Nama], [: #nama],
      [NIM], [: #nim],
      [Program Studi], [: #program-studi],
      [Instansi], [: #instansi],
    )
    #v(2.5cm)
    #text(weight: "bold")[#upper(program-studi)] \
    #text(weight: "bold")[#upper(fakultas)] \
    #text(weight: "bold")[#upper(universitas)] \
    #text(weight: "bold")[2027]
  ]
]
#counter(page).update(1)

// ---------- Lembar pengesahan ----------
#align(center)[#text(weight: "bold")[LEMBAR PENGESAHAN]]
#v(0.8cm)

Laporan magang ini telah diperiksa dan disahkan sebagai salah satu syarat
penyelesaian mata kuliah magang pada Program Studi #program-studi,
#fakultas, #universitas.

#v(1.5cm)
#table(
  columns: (1fr, 1fr), stroke: none, align: left,
  [Dosen Pembimbing], [Pembimbing Lapangan],
  [#v(2.2cm)], [],
  [(#dosen-pembimbing)], [(#pembimbing-lapangan)],
)
#pagebreak()

#outline(title: [DAFTAR ISI], indent: auto)
#pagebreak()
#counter(page).update(1)
#counter(heading).update(0)

// ---------- Isi ----------
= PENDAHULUAN

== Latar Belakang

Jelaskan alasan memilih instansi ini dan kaitan kegiatan magang dengan bidang
ilmu yang dipelajari di kampus.

== Tujuan Magang

+ Tujuan pertama, misalnya menerapkan ilmu yang dipelajari di perkuliahan.
+ Tujuan kedua, misalnya memahami budaya dan alur kerja di instansi.

== Waktu dan Tempat Pelaksanaan

Magang dilaksanakan di #instansi pada periode #periode. Tuliskan alamat
instansi dan jam kerja yang berlaku selama magang.

= PROFIL INSTANSI

Jelaskan profil instansi secara singkat: sejarah, bidang usaha atau layanan,
struktur organisasi, dan divisi tempat magang dilaksanakan.

= PELAKSANAAN MAGANG

== Tugas dan Tanggung Jawab

Uraikan tugas yang diberikan selama magang. Tuliskan per proyek atau per
tugas besar, bukan per hari, karena rincian harian sudah ada di logbook
lampiran.

== Hasil yang Dicapai

Jelaskan hasil kerja yang selesai, disertai gambar atau tangkapan layar
seperlunya.

#figure(
  rect(width: 85%, height: 5cm, stroke: 0.5pt + luma(160))[
    #align(center + horizon)[Tempel dokumentasi hasil kerja di sini]
  ],
  caption: [Dokumentasi hasil kerja selama magang],
)

== Kendala dan Solusi

Tuliskan kendala yang ditemui selama magang dan cara mengatasinya. Bagian ini
menunjukkan proses belajar, jadi tidak perlu ditutupi.

= PENUTUP

== Kesimpulan

Rangkum pengalaman dan capaian selama magang dalam satu atau dua paragraf.

== Saran

Berikan saran untuk instansi, kampus, dan mahasiswa yang akan magang
berikutnya.

#pagebreak()
#heading(numbering: none)[LAMPIRAN: LOGBOOK HARIAN]
#v(0.5cm)

#text(size: 10pt)[
  #table(
    columns: (auto, auto, 1fr, auto),
    stroke: 0.7pt + black,
    table.header([*No*], [*Tanggal*], [*Kegiatan*], [*Paraf*]),
    [1], [2 Maret 2027], [Perkenalan dan orientasi instansi], [],
    [2], [3 Maret 2027], [Mempelajari alur kerja divisi], [],
    [3], [], [], [],
    [4], [], [], [],
    [5], [], [], [],
  )
]
