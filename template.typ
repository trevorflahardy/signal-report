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

// Figure 1: mock screens of the student app and the employer portal.
// All labels come from the report; rates, dates, and codes are illustrative.
#let ui-font = ("Helvetica Neue", "Helvetica", "Liberation Sans", "DejaVu Sans")
#let ui-accent = rgb("#1a4f8b")
#let ui-muted = luma(110)

#let ui-chip(body, fill: luma(238)) = box(
  fill: fill, inset: (x: 4pt, y: 2pt), radius: 6pt, text(size: 6.5pt, body),
)

#let mock-screens() = {

  let phone = rect(
    width: 100%, radius: 10pt, stroke: 1.2pt + luma(60), inset: 9pt,
  )[
    #align(center, text(weight: "bold", size: 9.5pt, fill: ui-accent)[Signal])
    #v(2pt)
    #text(fill: ui-muted)[September signals]
    #h(1fr)
    #text(weight: "bold", fill: ui-accent)[2 of 3 left]
    #v(-2pt)
    #line(length: 100%, stroke: 0.5pt + luma(200))
    #text(weight: "bold")[Junior Software Engineer]\
    #text(fill: ui-muted)[Employer A, Tampa]
    #v(1pt)
    #rect(width: 100%, fill: luma(245), stroke: 0.6pt + luma(190), radius: 4pt, inset: 5pt)[
      One-time code for this job \
      #align(center, text(font: ("DejaVu Sans Mono",), size: 10pt, weight: "bold", tracking: 1.5pt)[K7Q4M2XP9D])
      #text(size: 6.5pt, fill: ui-muted)[Enter it in the "Signal code" question or the application email. It works once, for this job only.]
    ]
    #v(2pt)
    #text(weight: "bold")[Participating employers]
    #table(
      columns: (1fr, auto, auto),
      stroke: none, inset: (x: 2pt, y: 2.5pt), fill: none,
      align: (left, right, right),
      text(fill: ui-muted)[Employer], text(fill: ui-muted)[Reviewed], text(fill: ui-muted)[Median reply],
      [Employer A #ui-chip(fill: rgb("#dcebf7"))[10-day pledge]], [86%], [5 days],
      [Employer B], [71%], [9 days],
    )
    #v(1pt)
    #text(size: 6.5pt, fill: ui-muted)[Unused signals expire at the end of the month. A job closed without review? The app can swap its code for a new one.]
    #v(1pt)
    #text(size: 6.5pt, fill: ui-muted)[Signal does not check how an application was written. Each employer sets its own rules on AI use.]
  ]

  let portal = rect(
    width: 100%, radius: 4pt, stroke: 1.2pt + luma(60), inset: 0pt,
  )[
    #block(width: 100%, fill: luma(232), inset: (x: 7pt, y: 5pt), below: 0pt)[
      #text(weight: "bold")[Signal employer portal] #h(1fr) #text(fill: ui-muted)[Employer A]
    ]
    #block(inset: 8pt, above: 0pt)[
      #text(weight: "bold")[Check codes]: Junior Software Engineer
      #h(1fr) #ui-chip[Upload code column (.csv)]
      #v(2pt)
      #table(
        columns: (auto, 1fr, auto),
        stroke: (x, y) => (bottom: 0.4pt + luma(200)),
        inset: (x: 3pt, y: 3pt), fill: none,
        text(fill: ui-muted)[Code], text(fill: ui-muted)[Tag shown to the employer], text(fill: ui-muted)[Status],
        text(font: ("DejaVu Sans Mono",))[K7Q4M2XP9D], [Top choice: eligible Bellini student or recent graduate (status checked by USF); September], [Marked used],
        text(font: ("DejaVu Sans Mono",))[R2WD8HL5TN], [Top choice: eligible Bellini student or recent graduate (status checked by USF); September], [Marked used],
        text(font: ("DejaVu Sans Mono",))[M9TC3FZ6QB], text(fill: ui-muted)[Not a valid code for this job], [Rejected],
      )
      #v(3pt)
      #text(weight: "bold")[Outcome report] #h(1fr) #text(fill: ui-muted)[due every week]
      #v(1pt)
      #text(size: 6.8pt)[Pre-filled from the codes made for your jobs. For each code: reviewed by a person (yes or no), applicant matches tag (yes or no), first response date, interview (yes or no). Totals for unsignaled applications. Codes, dates, counts, and yes or no answers only, never names.]
      #v(2pt)
      #text(size: 6.8pt, fill: ui-muted)[Signal never labels an application as unsignaled. The participation agreement bars filtering out or skipping it.]
    ]
  ]

  figure(
    kind: image,
    supplement: [Figure],
    caption: [Mock screens of the student app (left) and the employer portal (right); rates, dates, and codes are illustrative],
    block(width: 100%, breakable: false)[
      #set text(font: ui-font, size: 7.5pt)
      #set par(first-line-indent: 0pt, leading: 0.45em, spacing: 0.6em, justify: false)
      #set align(left)
      #show table: set text(size: 7pt)
      #show table: set par(leading: 0.4em)
      #show table.cell.where(y: 0): set text(weight: "regular")
      #grid(columns: (1fr, 1.45fr), column-gutter: 12pt, align: top, phone, portal)
    ],
  )
}
