// ============================================================
// Template Proposal Skripsi (format terukur dari
// Proposal_Skripsi_Gusti_Ahmad_Muttahid_Bilhaq.pdf, 55 halaman,
// Google Docs). Semua ukuran hasil pengukuran langsung dari PDF
// aslinya, rinciannya di FORMAT.md.
//
// Cara pakai: ganti variabel di bawah, tulis isi tiap bagian,
// lalu compile: typst compile main.typ
//
// Format dan struktur bawaan mengikuti Buku Panduan Skripsi FST
// yang resmi: bahasa Inggris, margin kiri dan atas 4 cm kanan dan
// bawah 3 cm, spasi 2, jarak antarparagraf 6pt, sitasi Chicago
// footnote, struktur BAB I sampai BAB III. Format PDF acuan berbeda
// (bahasa Indonesia, spasi tunggal, sitasi APA, bagian 1 sampai 7);
// ubah sesuai-panduan menjadi false hanya untuk margin, spasi, dan
// gaya daftar pustaka versi acuan. Perbandingan lengkap ada di
// FORMAT.md.
// ============================================================

#let sesuai-panduan = true
#let judul = [THESIS PROPOSAL TITLE WRITTEN IN CAPITAL LETTERS]
#let nama = "Nama Mahasiswa"
#let nim = "4320xxxxxxxx"
#let tanggal-uji = "April 28, 2026"
#let penguji-1 = ("Name of Examiner I, M.Kom.", "NIY. ")
#let penguji-2 = ("Name of Examiner II, M.Kom.", "NIY. ")
#let kaprodi = ("Name of Head of Study Program, S.ST., M.T.", "NIY. 000000")
#let tahun = "2026"

// ---------- Format terukur ----------
// A4, margin kiri 113,4pt (4 cm), kanan 82,7pt, atas 85pt (3 cm).
// Times New Roman 12pt, spasi tunggal 13,8pt, jarak antarparagraf
// 23,8pt, indentasi baris pertama 36pt.
#set page(paper: "a4", margin: if sesuai-panduan { (left: 4cm, right: 3cm, top: 4cm, bottom: 3cm) } else { (left: 113.4pt, right: 85.7pt, top: 85pt, bottom: 72pt) })
#set text(font: ("Times New Roman", "Liberation Serif", "Linux Libertine O"), size: 12pt, lang: "en")
#set par(justify: true, leading: if sesuai-panduan { 19.8pt } else { 5.5pt }, spacing: if sesuai-panduan { 23.5pt } else { 15.4pt }, first-line-indent: (amount: 36pt, all: true))

// Judul bagian tebal 12pt: "1. Latar Belakang Masalah",
// "6.1. Penelitian Terdahulu", "6.2.1 Landasan Teori".
#set heading(numbering: (..nums) => {
  if nums.len() == 1 { "CHAPTER " + numbering("I", nums.at(0)) }
  else { nums.pos().map(str).join(".") }
})
#show heading: set text(size: 12pt, weight: "bold")
#show heading.where(level: 1): it => {
  counter(figure.where(kind: table)).update(0)
  counter(figure.where(kind: image)).update(0)
  if it.numbering != none { pagebreak(weak: true) }
  align(center, block(above: 0pt, below: 0pt, upper(it))) + v(15.5pt)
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
    #text(weight: "bold")[APPROVAL SHEET] \
    #text(weight: "bold")[THESIS PROPOSAL]
    #v(20pt)
    #text(weight: "bold")[#judul]
    #v(24pt)
    Submitted by: \
    #text(weight: "bold")[#nama] \
    #text(weight: "bold")[NIM: #nim]
    #v(12pt)
    Has been approved and examined on \
    #tanggal-uji
    #v(12pt)
    Approved by,
  ]
  #v(24pt)
  #grid(columns: (1fr, 1fr), column-gutter: 20pt,
    [Examiner I, #v(72pt) #penguji-1.at(0) \ #penguji-1.at(1)],
    [Examiner II, #v(72pt) #penguji-2.at(0) \ #penguji-2.at(1)],
  )
  #v(28pt)
  #align(center)[
    Acknowledged by, \
    Head of Informatics Engineering \
    Study Program
    #v(64pt)
    #kaprodi.at(0) \
    #kaprodi.at(1)
  ]
]

// ---------- Daftar isi ----------
// Sesuai panduan: halaman judul, lembar pengesahan proposal,
// daftar isi, BAB I, BAB II, BAB III, daftar pustaka, lampiran.
#judul-depan[TABLE OF CONTENTS]
#v(-8pt)
#outline(title: none, depth: 2)

// ---------- Isi: nomor halaman arab mulai 1, tengah bawah ----------
#pagebreak()
#set page(numbering: "1", number-align: bottom + center)
#counter(page).update(1)
#counter(heading).update(0)

= Introduction
== Background of the Problem
Write the background of the problem in formal English, in passive
sentences, and refer to the writer as "the writer" instead of the
first person. Begin with a general explanation of the chosen topic,
then narrow it down to the gap between the facts and the expected
condition, in substance, method, or performance, until the problem
to be solved is clear. Cite previous works with Chicago footnote
style, for example a cited source @penulis2024contoh.

== Problem Statement
Based on the background above, the problem statement of this
research is formulated in question form as follows:
+ What is the first research question?
+ What is the second research question?

== Purpose of the Research
Based on the problem statement above, the purposes of this research
are as follows:
+ The first purpose of the research.
+ The second purpose of the research.

== Significance of the Research
Explain the usefulness of the research results, both for the
development of science and for practical purposes.

= Literature Review and Theoretical Framework
== Theoretical Framework
Describe the theories that form the basis of this research, complete
with citations of their sources.

=== First Theory
Describe the first theory and its relevance to this research.

=== Second Theory
Describe the second theory and its relevance to this research.

== Previous Research
Describe relevant previous research one by one, then summarize the
comparison in a table. A wide table is placed on a landscape page.

#page(flipped: true, margin: (left: 85pt, right: 85pt, top: 85pt, bottom: 72pt))[
  #figure(
    table(
      columns: (28pt, 70pt, 100pt, 85pt, 100pt, 95pt, 125pt),
      align: (center + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon, left + horizon),
      table.header([No], [Author (Year)], [Title], [Method], [Result], [Similarity to This Research], [Difference from This Research]),
      [1], [Author (2024)], [Title of previous research], [Method used], [Research result], [Similarity to this research], [Difference from this research],
      [2], [Author (2025)], [Title of previous research], [Method used], [Research result], [Similarity to this research], [Difference from this research],
    ),
    caption: [Table 2.1 Comparison of Previous Research],
  )
]

== Conceptual Framework
Describe the conceptual framework that connects the theories and
previous research above with the solution proposed in this research.

== Hypothesis
State the hypothesis of this research, if the research design uses
one. Remove this section if it does not.

= Research Methodology
== Research Approach
State the type of research approach used and the reason for choosing
it.

== Research Object
Describe the object of this research, including where and when the
research is conducted. The research schedule is presented in the
following table.

#figure(
  table(
    columns: (28pt, 1fr, 45pt, 45pt, 45pt, 45pt, 45pt),
    align: (center + horizon, left + horizon, center + horizon, center + horizon, center + horizon, center + horizon, center + horizon),
    table.header([No], [Research Stage], [May 2026], [Jun 2026], [Jul 2026], [Aug 2026], [Sep 2026]),
    [1], [Literature study and system requirements analysis], [✔], [], [], [], [],
    [2], [System design], [], [✔], [], [], [],
    [3], [System implementation], [], [], [✔], [✔], [],
    [4], [System testing and evaluation], [], [], [], [✔], [],
    [5], [Data analysis and report writing], [], [], [], [], [✔],
  ),
  caption: [Table 3.1 Research Schedule],
)

== Data Sources
Describe the data sources used, both primary and secondary, and the
tools and materials needed in this research.

== Data Collection
Describe how the data is collected, for example through observation,
interviews, questionnaires, or system logging.

#figure(
  rect(width: 100%, height: 160pt, stroke: 0.7pt + luma(170))[
    #align(center + horizon)[Place the research stages diagram here]
  ],
  caption: [Figure 3.1 Research Stages],
)

== Data Analysis
Describe how the collected data is analyzed and how the results are
evaluated against the purposes of the research.

// ---------- Daftar pustaka Chicago footnote ----------
#judul-depan(outlined: true)[BIBLIOGRAPHY]
#v(8pt)
#set par(first-line-indent: 0pt, hanging-indent: 36pt, spacing: if sesuai-panduan { 23.5pt } else { 15.4pt })
#bibliography("refs.bib", title: none, style: if sesuai-panduan { "chicago-notes" } else { "apa" }, full: true)

// ---------- Lampiran ----------
#judul-depan(outlined: true)[APPENDIX]
#set par(first-line-indent: 0pt)
#text(weight: "bold")[Appendix 1.] \
Title of the first appendix
#v(12pt)
#rect(width: 100%, height: 320pt, stroke: 0.7pt + luma(170))[
  #align(center + horizon)[Place the appendix document here]
]
