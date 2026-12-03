// Page, type, and block styles for the Team 12 Signal proposal.
// Typography follows the CNT 4419 class-notes book (Crimson Pro body,
// Source Sans 3 headings, one accent color) laid out as a US-letter
// academic report on the professor's proposal template. Fonts are
// vendored under fonts/; build with `--font-path fonts`.

#let serif = ("Crimson Pro", "Times New Roman")
#let sans = ("Source Sans 3", "Helvetica Neue", "Helvetica")
#let accent = rgb("#0E7FB8")
#let rule-color = luma(175)
#let header-fill = rgb("#EAF3F9")

#let report(
  title: none,
  short-title: none,
  authors: (),
  body,
) = {
  set document(title: title, author: authors)
  set text(font: serif, size: 12pt, lang: "en", region: "us")

  // 1 in top and bottom, 1.2 in sides: a 6.1 in column holds about 75
  // characters of 12 pt Crimson Pro, close to the book's measure.
  set page(
    paper: "us-letter",
    margin: (top: 1in, bottom: 1in, x: 1.2in),
    header-ascent: 14pt,
    // Title page: thin full-bleed accent strip on the top edge, as on the
    // book's chapter openers.
    background: context if counter(page).get().first() == 1 {
      place(top, block(width: 100%, height: 6mm, fill: accent))
    },
    header: context {
      let here-page = counter(page).get().first()
      if here-page == 1 { return [] }
      // Running label: the most recent top-level section on or before this
      // page (the book's "Chapter N · Title" strip, minus the number).
      let sections = query(heading.where(level: 1).before(here()))
      let on-page = query(heading.where(level: 1)).filter(
        h => h.location().page() == here().page(),
      )
      let current = if on-page.len() > 0 { on-page.first() } else if sections.len() > 0 { sections.last() } else { none }
      let label = if current == none { short-title } else { current.body }
      set text(font: sans, size: 8.5pt, weight: "semibold", fill: accent)
      grid(
        columns: (1fr, auto),
        align: (left + bottom, right + bottom),
        text(tracking: 0.1em)[#smallcaps[#short-title] #h(0.4em)·#h(0.4em) #smallcaps[#label]],
        text(size: 9pt)[#here-page],
      )
      v(3pt, weak: true)
      line(length: 100%, stroke: 0.5pt + accent)
    },
  )

  // Book spacing: open leading, small first-line indent (skipped after
  // headings), justified text.
  set par(leading: 0.85em, first-line-indent: 1.2em, justify: true)

  // Headings: sans, unnumbered (the section names come from the
  // professor's template). Size steps roughly 1.25× per level.
  set heading(numbering: none)
  show heading: set text(font: sans, hyphenate: false)
  show heading: set par(justify: false, leading: 0.45em, first-line-indent: 0pt)
  show heading.where(level: 1): it => block(above: 2.2em, below: 1.1em, sticky: true, {
    set text(size: 20pt, weight: "bold", fill: black)
    it.body
    v(0.35em, weak: true)
    line(length: 2.2em, stroke: 2pt + accent)
  })
  show heading.where(level: 2): set text(size: 15pt, weight: "semibold")
  show heading.where(level: 2): set block(above: 1.8em, below: 0.75em, sticky: true)
  show heading.where(level: 3): set text(size: 12.5pt, weight: "semibold", style: "italic", fill: accent)
  show heading.where(level: 3): set block(above: 1.4em, below: 1.15em, sticky: true)
  show heading.where(level: 4): set text(size: 11pt, weight: "semibold")
  show heading.where(level: 4): set block(above: 1.2em, below: 1.25em, sticky: true)

  // Tables: caption above, sans header row on a pale accent tint, light
  // inner rules, heavier top and bottom rules. Header repeats on page breaks.
  show figure.where(kind: table): set figure.caption(position: top)
  show figure.where(kind: table): set block(breakable: true)
  show figure.where(kind: table): set align(left)
  show figure.caption: it => block(width: 100%, below: 0.7em, sticky: true)[
    #set par(first-line-indent: 0pt, leading: 0.6em, justify: false)
    #set align(left)
    #text(font: sans, size: 10.5pt, weight: "semibold", fill: accent)[#it.supplement #context it.counter.display(it.numbering)]#h(0.6em)#emph(it.body)
  ]
  set figure(gap: 0.6em)
  show figure: set block(above: 1.6em, below: 1.6em)
  set table(
    inset: (x: 5pt, y: 4.5pt),
    fill: (x, y) => if y == 0 { header-fill },
    stroke: (x, y) => (
      top: if y == 0 { 0.9pt + black } else { 0.4pt + rule-color },
      bottom: 0.9pt + black,
    ),
    align: left + top,
  )
  show table: set text(size: 10.5pt)
  set table.cell(breakable: false)
  show table: set par(leading: 0.5em, spacing: 0.7em, first-line-indent: 0pt, justify: false)
  show table.cell.where(y: 0): set text(font: sans, size: 9.5pt, weight: "semibold")

  show raw: set text(font: "DejaVu Sans Mono", size: 0.9em)
  show link: set text(fill: accent)
  // Cross-references to tables and figures take the link color; citations
  // (refs with no element) stay black.
  show ref: it => if it.element != none { text(fill: accent, it) } else { it }

  // Table of contents in the heading face.
  show outline.entry: set text(font: sans, size: 10.5pt)
  show outline.entry.where(level: 1): it => {
    v(0.7em, weak: true)
    text(weight: "semibold", size: 11.5pt, it)
  }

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
  set par(first-line-indent: 0pt, leading: 0.7em, spacing: 1em, justify: false)
  // Break a "Name: subtitle" title into two lines.
  let (head, sub) = if type(title) == str and title.contains(": ") {
    let parts = title.split(": ")
    (parts.first(), parts.slice(1).join(": "))
  } else { (title, none) }

  v(0.9in)
  text(font: sans, size: 11pt, weight: "semibold", tracking: 0.12em, fill: accent)[#smallcaps[#group]]
  v(0.5em)
  text(font: sans, size: 40pt, weight: "bold")[#head]
  if sub != none {
    v(0.45em)
    block(width: 88%, text(size: 17pt, style: "italic")[#sub])
  }
  v(0.4in)
  line(length: 100%, stroke: 0.5pt + accent)
  v(0.25in)

  let label(body) = text(font: sans, size: 9pt, weight: "semibold", tracking: 0.1em, fill: accent)[#upper(body)]
  grid(
    columns: (1.55in, 1fr),
    column-gutter: 0.2in,
    row-gutter: 1.05em,
    label[Proposal title], title,
    label[Date], date,
    label[Course], course,
    label[Instructor], instructor,
    label[Problem addressed], problem,
    label[Proposed solution], solution,
    label[Group members], members,
    label[Group number], group,
  )
  pagebreak()
}

#let contents() = {
  set par(first-line-indent: 0pt, leading: 0.6em, justify: false)
  outline(title: [Table of Contents], depth: 4, indent: 1.4em)
  pagebreak()
}

// Notes and source lines that sit under a table.
#let table-note(body) = block(above: 0.6em, below: 1.4em, width: 100%)[
  #set text(size: 10pt)
  #set par(first-line-indent: 0pt, leading: 0.55em, justify: false)
  #body
]

// References: centered heading (kept in the outline), IEEE numbered list.
// The list itself comes from refs.yml through bibliography().
#let references(body) = {
  pagebreak(weak: true)
  show heading.where(level: 1): set align(center)
  set par(first-line-indent: 0pt, justify: false)
  body
}

// Figure 1: mock screens of the student app and the employer portal.
// All labels come from the report; rates, dates, and codes are illustrative.
#let ui-font = sans
#let ui-accent = accent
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
      [Employer A #ui-chip(fill: header-fill)[10-day pledge]], [86%], [5 days],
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
