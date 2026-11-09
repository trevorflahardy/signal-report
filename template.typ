// Page, type, and block styles for the Team 12 Signal proposal.
// MLA 9 conventions (Times, 12 pt, double spacing, half-inch indents,
// hanging Works Cited) laid out on the professor's proposal template.

#let serif = ("Times New Roman", "TeX Gyre Termes", "Liberation Serif")
#let rule-color = luma(165)
#let header-fill = luma(232)

#let report(
  title: none,
  short-title: none,
  authors: (),
  body,
) = {
  set document(title: title, author: authors)
  set text(font: serif, size: 12pt, lang: "en", region: "us")
  set page(
    paper: "us-letter",
    margin: 1in,
    header: context {
      let n = counter(page).get().first()
      if n > 1 {
        set text(size: 12pt)
        align(right)[#short-title #counter(page).display()]
      }
    },
    header-ascent: 0.5in - 12pt,
  )

  // Double spacing. Typst's leading is the gap between lines, so 1.5em
  // gives roughly Word's "double" for 12 pt Times.
  set par(
    leading: 1.5em,
    spacing: 1.5em,
    first-line-indent: (amount: 0.5in, all: true),
    justify: false,
  )

  // Headings: bold, then bold, then bold italic, then italic.
  set heading(numbering: none)
  show heading: set text(size: 12pt, weight: "bold")
  show heading: set block(above: 1.5em, below: 1.5em, sticky: true)
  show heading.where(level: 1): set text(size: 14pt)
  show heading.where(level: 3): set text(style: "italic")
  show heading.where(level: 4): set text(weight: "regular", style: "italic")

  // Tables: caption above (MLA), single-spaced 10 pt cells, light rules,
  // a shaded header row that repeats when a table crosses a page.
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): set align(left)
  show figure.caption: it => block(width: 100%, below: 0.7em, sticky: true)[
    #set par(first-line-indent: 0pt, leading: 0.65em)
    #set align(left)
    #strong[#it.supplement #context it.counter.display(it.numbering)]#it.separator#emph(it.body)
  ]
  set figure(gap: 0.6em)
  set table(
    inset: (x: 5pt, y: 4.5pt),
    fill: (x, y) => if y == 0 { header-fill },
    stroke: (x, y) => (
      top: if y == 0 { 0.9pt + black } else { 0.4pt + rule-color },
      bottom: 0.9pt + black,
    ),
    align: left + top,
  )
  show table: set text(size: 10pt)
  set table.cell(breakable: false)
  show table: set par(leading: 0.5em, spacing: 0.7em, first-line-indent: 0pt)
  show table.cell.where(y: 0): set text(weight: "bold")

  show link: set text(fill: rgb("#1a4f8b"))
  show outline.entry.where(level: 1): set text(weight: "bold")

  body
}

// Title page laid out with the fields the proposal template asks for.
#let title-page(
  title: none,
  date: none,
  course: none,
  instructor: none,
  problem: none,
  solution: none,
  members: none,
  group: none,
) = {
  set par(first-line-indent: 0pt, leading: 0.9em, spacing: 1.1em)
  v(1.2in)
  // Break a "Name: subtitle" title into two lines.
  let (head, sub) = if type(title) == str and title.contains(": ") {
    let parts = title.split(": ")
    (parts.first() , parts.slice(1).join(": "))
  } else { (title, none) }
  align(center)[
    #text(size: 24pt, weight: "bold")[#head]
    #if sub != none [
      #v(0.15in)
      #text(size: 15pt)[#sub]
    ]
    #v(0.4in)
    #text(size: 12pt)[#group]
  ]
  v(0.7in)
  let field(label, value) = block(below: 1.1em)[#strong[#label:] #value]
  block(inset: (x: 0.25in))[
    #field("Proposal title", title)
    #field("Date", date)
    #field("Course number and section", course)
    #field("Course instructor", instructor)
    #field("Problem addressed", problem)
    #field("Proposed solution", solution)
    #field("Group members", members)
    #field("Group number", group)
  ]
  pagebreak()
}

#let contents() = {
  set par(first-line-indent: 0pt, leading: 0.8em)
  outline(title: [Table of Contents], depth: 4, indent: 1.5em)
  pagebreak()
}

// Notes and source lines that sit under a table.
#let table-note(body) = block(above: 0.6em, below: 1.4em, width: 100%)[
  #set text(size: 10pt)
  #set par(first-line-indent: 0pt, leading: 0.55em)
  #body
]

// Works Cited: centered heading (kept in the outline), hanging indents.
#let works-cited(body) = {
  pagebreak(weak: true)
  show heading.where(level: 1): set align(center)
  set par(first-line-indent: 0pt, hanging-indent: 0.5in)
  body
}
