// ============================================================
// Template Proposal Kegiatan Magang (format terukur dari
// Proposal_Magang_Gusti_Ahmad.pdf, 9 halaman, Google Docs).
// Semua ukuran hasil pengukuran langsung dari PDF aslinya,
// rinciannya di FORMAT.md.
//
// Cara pakai: ganti variabel di bawah, tulis isi tiap bab,
// lalu compile: typst compile main.typ
// ============================================================

#let instansi = "Nama Instansi Tempat Magang"
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let program-studi = "Teknik Informatika"
#let fakultas = "Sains dan Teknologi"
#let tahun-akademik = "2026/2027"
#let kota-tanggal = "Ponorogo, 27 Juli 2026"
#let kaprodi = ("Nama Ketua Program Studi, S.ST., M.T.", "NIDN. 0000000000")
#let pembimbing = ("Nama Dosen Pembimbing, S.Kom., M.T.", "NIDN. 0000000000")
#let telepon = "08xxxxxxxxxx"
#let email = "nama@student.cs.unida.gontor.ac.id"
#let alamat-instansi = "Alamat lengkap instansi tempat magang."
#let periode-magang = "4 (empat) bulan, terhitung mulai tanggal 1 September 2026 sampai dengan 31 Desember 2026"

// ---------- Format terukur ----------
// A4, margin 72pt semua sisi, Times New Roman 12pt,
// jarak antarbaris 20,7pt, indentasi baris pertama 36pt.
#set page(paper: "a4", margin: 72pt, numbering: "1", number-align: bottom + center)
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 12pt, lang: "id")
#set par(justify: true, leading: 12.9pt, spacing: 20.6pt, first-line-indent: (amount: 36pt, all: true))
// Nomor halaman tengah bawah ukuran 10pt.
#set page(footer: context align(center, text(size: 10pt, counter(page).display())))

// Judul bab tebal 12pt di tengah "BAB I PENDAHULUAN",
// subbab tebal 12pt rata kiri "1.1 Latar Belakang".
#set heading(numbering: (..nums) => {
  if nums.len() == 1 { "BAB " + numbering("I", nums.at(0)) }
  else { nums.pos().map(str).join(".") }
})
#show heading: set text(size: 12pt, weight: "bold")
#show heading.where(level: 1): it => {
  pagebreak(weak: true)
  align(center, block(above: 0pt, below: 0pt, it)) + v(15pt)
}
#show heading.where(level: 2): it => block(above: 14pt, below: 0pt, it) + v(17pt)
#let judul-depan(teks) = {
  pagebreak(weak: true)
  align(center, heading(level: 1, numbering: none, outlined: true)[#teks]) + v(2pt)
}

// Daftar isi: semua entri Times New Roman 12pt biasa,
// jarak antarentri 25,7pt, subbab menjorok 9,8pt.
#show outline.entry: set text(size: 12pt)
#show outline.entry: set block(spacing: 17.7pt)
#set outline(indent: n => if n == 0 { 0pt } else { 9.8pt })

// Daftar bernomor: nomor di x=90pt, teks menggantung di x=108pt.
#set enum(indent: 18pt, body-indent: 9pt, spacing: 12.9pt)

// Tabel jadwal: garis hitam, kepala tabel tebal berlatar abu-abu,
// lebar kolom 53pt, 113pt, dan sisanya.
#show table.cell.where(y: 0): set text(weight: "bold")
#set table(stroke: 0.7pt + black, inset: (x: 6pt, y: 5pt))

// Tabel identitas: label tebal, titik dua, nilai.
// Baris berjarak 21,3pt.
#let tabel-identitas(baris) = grid(
  columns: (135pt, 12pt, 1fr),
  row-gutter: 13.5pt,
  ..baris.map(((label, nilai)) => (
    pad(left: 5.2pt, text(weight: "bold")[#label]),
    [:],
    [#nilai],
  )).flatten(),
)

// ---------- Sampul (tanpa nomor halaman) ----------
#page(numbering: none, footer: none)[
  #set par(justify: false, first-line-indent: 0pt, leading: 7.9pt, spacing: 12pt)
  #align(center)[
    #v(14pt)
    #text(size: 16pt, weight: "bold")[PROPOSAL KEGIATAN MAGANG]
    #v(2pt)
    di
    #v(2pt)
    #text(size: 14pt, weight: "bold")[#instansi]
    #v(40pt)
    #image("logo-unida.png", width: 181.5pt)
    #v(8pt)
    Diajukan oleh: \
    #text(weight: "bold")[#nama] \
    NIM. #nim
    #v(90pt)
    #text(weight: "bold")[
      PROGRAM STUDI #upper(program-studi) \
      FAKULTAS #upper(fakultas) \
      UNIVERSITAS DARUSSALAM (UNIDA) GONTOR \
      TAHUN AKADEMIK #tahun-akademik
    ]
  ]
]

// ---------- Halaman pengesahan (halaman 1) ----------
#counter(page).update(1)
#judul-depan[HALAMAN PENGESAHAN]
#set par(first-line-indent: 0pt)
Proposal Kegiatan Magang Mandiri di #instansi atas nama:
#v(14pt)
#tabel-identitas((
  ("Nama", nama),
  ("NIM", nim),
  ("Program Studi", program-studi),
  ("Fakultas", fakultas),
))
#v(8pt)
telah diperiksa dan disetujui untuk diajukan kepada #instansi.
#v(10pt)
#align(right)[#kota-tanggal]
#v(18pt)
#grid(columns: (1fr, 1fr), column-gutter: 30pt,
  align(center)[Ketua Program Studi #program-studi #v(62pt) #text(weight: "bold")[#kaprodi.at(0)] \ #kaprodi.at(1)],
  align(center)[Dosen Pembimbing Magang #v(62pt) #text(weight: "bold")[#pembimbing.at(0)] \ #pembimbing.at(1)],
)
#set par(first-line-indent: (amount: 36pt, all: true))

// ---------- Kata pengantar (halaman 2) ----------
#judul-depan[KATA PENGANTAR]
Puji syukur saya panjatkan kepada Allah SWT atas segala rahmat dan
kesempatan yang diberikan, sehingga Proposal Magang ini dapat saya
selesaikan.

Proposal ini saya susun sebagai bagian dari permohonan untuk
melaksanakan magang mandiri di #instansi, sekaligus sebagai pemenuhan
salah satu syarat akademik pada Program Studi #program-studi, Fakultas
#fakultas, Universitas Darussalam (UNIDA) Gontor. Di dalamnya saya
menjabarkan latar belakang, tujuan, serta rencana kerja yang akan
dijalankan selama masa magang.

Saya menyadari proposal ini masih jauh dari sempurna, sehingga masukan
dan arahan dari pihak-pihak terkait sangat saya harapkan. Semoga
kegiatan magang ini dapat memberikan manfaat bagi semua pihak.

#v(22pt)
#align(right)[
  #set par(justify: false, first-line-indent: 0pt)
  #kota-tanggal
  #v(24pt)
  #text(weight: "bold")[#nama]
]

// ---------- Daftar isi (halaman 3) ----------
#judul-depan[DAFTAR ISI]
#v(-16pt)
#outline(title: none, depth: 2)

// ---------- Isi: nomor halaman mulai lagi dari 1 ----------
#pagebreak()
#counter(page).update(1)
#counter(heading).update(0)

= PENDAHULUAN
== Latar Belakang
Tuliskan latar belakang pemilihan instansi dan alasan magang ini
relevan dengan bidang ilmu yang dipelajari. Paragraf pertama dan
seterusnya menjorok 36pt seperti format aslinya.

Paragraf kedua berisi ketertarikan dan pengalaman yang menjadi dasar
pengajuan magang, serta harapan yang ingin dicapai.

== Tujuan Kegiatan
#set par(first-line-indent: 0pt)
Kegiatan magang mandiri ini bertujuan untuk:
#set par(first-line-indent: (amount: 36pt, all: true))
+ Tujuan pertama kegiatan magang.
+ Tujuan kedua kegiatan magang.
+ Tujuan ketiga kegiatan magang.

== Manfaat Kegiatan
+ Bagi Mahasiswa: manfaat yang diperoleh mahasiswa.
+ Bagi Instansi: manfaat yang diperoleh instansi tempat magang.
+ Bagi UNIDA Gontor: manfaat yang diperoleh universitas.

== Target Luaran (Output)
Tuliskan luaran akhir yang dihasilkan dari kegiatan magang ini,
misalnya laporan kajian atau laporan akhir magang.

= METODOLOGI DAN RENCANA KERJA
== Lokasi Pelaksanaan Magang
Kegiatan magang ini direncanakan dilaksanakan di #instansi, beralamat
di #alamat-instansi

== Waktu Pelaksanaan Magang
Magang direncanakan berlangsung selama #periode-magang.

== Identitas Peserta Magang
#tabel-identitas((
  ("Nama", nama),
  ("NIM", nim),
  ("Program Studi", program-studi),
  ("Fakultas", fakultas),
  ("Universitas", "Universitas Darussalam (UNIDA) Gontor"),
  ("No. Telepon/HP", telepon),
  ("Email", email),
))

== Lingkup Materi Magang
Tuliskan lingkup materi dan tugas yang akan dijalankan selama magang,
termasuk kesiapan ditempatkan sesuai kebutuhan instansi.

== Jadwal Kegiatan Magang
#table(
  columns: (53pt, 113pt, 1fr),
  fill: (_, y) => if y == 0 { rgb(217, 217, 217) },
  align: (center + horizon, left + horizon, left + horizon),
  table.header([Bulan], [Periode], align(center)[Kegiatan]),
  [1], [September 2026], [Adaptasi lingkungan kerja dan orientasi penempatan.],
  [2], [Oktober 2026], [Pelaksanaan tugas harian dan observasi alur kerja.],
  [3], [November 2026], [Analisis data hasil observasi dan pengumpulan bahan kajian.],
  [4], [Desember 2026], [Penyusunan laporan akhir magang.],
)

= PENUTUP
Demikian proposal ini saya susun sebagai bagian dari permohonan untuk
melaksanakan Magang di #instansi. Saya berkomitmen untuk mematuhi
seluruh peraturan dan jam kerja yang ditetapkan oleh instansi selama
masa magang berlangsung.

Besar harapan saya agar permohonan ini dapat dipertimbangkan dan
disetujui. Atas perhatian dan kesempatan yang diberikan, saya
sampaikan terima kasih.

#v(34pt)
#align(right)[
  #set par(justify: false, first-line-indent: 0pt)
  #kota-tanggal
  #v(56pt)
  #text(weight: "bold")[#nama] \
  NIM. #nim
]
