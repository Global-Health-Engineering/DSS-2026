// A0 portrait poster for Quarto (format: ghe-poster-typst).
// The document's YAML fills the header, takeaway and footer; the body is
// markdown, laid out with the divs that poster.lua turns into the functions
// below (.cols/.col, .panel, .note, .decision, .flow, .steps/.step/.aside).

// ---- Colours and spacing ----------------------------------------------------
#let navy = rgb("#0f2a4a")
#let accent = rgb("#257de0")
#let ink = rgb("#191919")
#let ink2 = rgb("#666666")
#let tint = rgb("#f2f5f9")
#let hair = rgb("#c9d1dc")
#let gap = 11mm

// ---- Building blocks used by the body ---------------------------------------

// Plot captions and other small print: where each plot's limitation goes
#let note(body) = block(above: 4mm, below: 5mm, text(size: 22pt, fill: ink2, body))

// The decision a finding informs: a pale blue box with an accent bar on the
// left; bold text inside (the label) takes the accent colour
#let decision(body) = block(width: 100%, above: 5mm, below: 6mm, fill: rgb("#e9f2fc"),
  stroke: (left: 2.5mm + accent), inset: (left: 9mm, right: 7mm, y: 5.5mm), {
    show strong: set text(fill: rgb("#1a5fb4"))
    body
  })

// Tinted panel across the full width
#let panel(body) = block(width: 100%, fill: tint, inset: 13mm, above: gap, below: gap, body)

// Columns side by side; tinted: each column becomes a tinted panel
#let poster-cols(columns: (1fr, 1fr), tinted: false, ..cells) = block(
  above: if tinted { gap } else { 0.85em },
  below: if tinted { gap } else { 0.85em },
  grid(
    columns: columns,
    column-gutter: if tinted { gap } else { 26mm },
    inset: if tinted { 13mm } else { 0mm },
    fill: if tinted { tint } else { none },
    ..cells,
  ),
)

// A thin rule between plots (markdown: ---)
#let horizontalrule = block(above: 16mm, below: 18mm, line(length: 100%, stroke: 1.2pt + hair))

// Flow diagram: sources -> hub -> outputs
// sources is a list of groups, each a (label, items) pair; an empty label
// draws the items without a heading. join adds a dashed box under the hub
// that names what links the sources.
#let chip(body) = box(width: 100%, inset: (x: 5mm, y: 4.5mm), fill: white,
  stroke: 1.2pt + hair, radius: 2mm, align(center, text(size: 25pt, body)))
#let flow-arrow = text(size: 54pt, fill: ink2, sym.arrow.r)
#let flow-group(group) = {
  let (label, items) = group
  let cells = items.map(chip)
  if label != "" {
    cells.insert(0, align(left, text(size: 22pt, weight: "bold", fill: ink2, label)))
  }
  stack(spacing: 3mm, ..cells)
}
#let flow(sources: (), hub: "", hub-note: "", outputs: (), join: (), join-label: "") = {
  let hub-box = box(width: 100%, fill: navy, inset: (x: 6mm, y: 12mm), radius: 2mm,
    align(center, text(fill: white)[#text(size: 34pt, weight: "bold", hub) \ #text(size: 24pt, hub-note)]))
  let join-box = box(width: 100%, inset: (x: 5mm, y: 4.5mm), radius: 2mm,
    stroke: (paint: ink2, thickness: 1.2pt, dash: "dashed"),
    text(size: 25pt)[#text(fill: ink2, join-label) \ #text(weight: "bold", join.join(" · "))])
  block(above: 8mm, grid(
    columns: (1fr, 19mm, 1.1fr, 19mm, 1fr), column-gutter: 5mm, align: center + horizon,
    stack(spacing: 6mm, ..sources.map(flow-group)),
    flow-arrow,
    if join.len() > 0 { stack(spacing: 5mm, hub-box, join-box) } else { hub-box },
    flow-arrow,
    stack(spacing: 3mm, ..outputs.map(chip)),
  ))
}

// Numbered steps in a row, with an optional narrow column at the end (aside)
#let poster-step(n, title, body) = [
  #box(width: 17mm, height: 17mm, radius: 50%, fill: accent,
    align(center + horizon, text(size: 30pt, weight: "bold", fill: white, n)))
  #v(1mm)
  #text(weight: "bold", title)

  #text(size: 25pt, body)
]
#let poster-steps(aside: false, ..cells) = {
  let n = cells.pos().len()
  let cols = if aside { (1fr,) * (n - 1) + (82mm,) } else { (1fr,) * n }
  grid(columns: cols, column-gutter: 11mm, ..cells)
}

// ---- The poster --------------------------------------------------------------
#let poster(
  title: none,
  authors: (),
  event: none,
  takeaway: none,
  logos: (),
  contact: none,
  footer-note: none,
  font: ("Helvetica Neue", "Arial"),
  fontsize: 29pt,
  body,
) = {
  set page(paper: "a0", margin: (x: 28mm, y: 26mm), numbering: none)
  set text(font: font, size: fontsize, fill: ink, hyphenate: false, lang: "en")
  set par(justify: false, leading: 0.6em, spacing: 0.85em)

  // Section titles (#) and finding titles (##)
  show heading.where(level: 1): it => block(above: gap, below: 8mm,
    text(size: 46pt, weight: "bold", fill: navy, it.body))
  show heading.where(level: 2): it => block(above: 0pt, below: 5mm,
    text(size: 33pt, weight: "bold", fill: ink, it.body))

  // Header: title, authors and affiliations on the left, logos on the right
  // An author without an affiliation gets no superscript
  let affiliations = authors.map(a => a.affiliation).filter(a => a != none).dedup()
  grid(columns: (1fr, auto), column-gutter: 16mm, align: (left + horizon, right + horizon),
    [
      #text(size: 80pt, weight: "bold", fill: navy, par(leading: 0.28em, title))
      #v(1mm)
      #text(size: 34pt, authors.map(a => if a.affiliation == none { a.name } else [#a.name#super[#(affiliations.position(x => x == a.affiliation) + 1)]]).join(", ")) \
      #text(size: 25pt, fill: ink2, {
        affiliations.enumerate().map(((i, a)) => [#super[#(i + 1)]#a]).join([ · ])
        if event != none [ · #event]
      })
    ],
    stack(spacing: 2mm, ..logos.map(l => image(l.path, width: l.width, height: l.height))),
  )

  // The one-sentence takeaway
  if takeaway != none {
    block(width: 100%, fill: navy, inset: (x: 16mm, y: 12mm), above: gap - 4mm, below: gap - 4mm,
      text(size: 46pt, weight: "medium", fill: white, takeaway))
  }

  body

  // Footer, pushed to the bottom of the page
  v(1fr)
  line(length: 100%, stroke: 1.2pt + hair)
  v(-3mm)
  grid(columns: (1fr, auto),
    text(size: 22pt, fill: ink2, contact),
    text(size: 22pt, fill: ink2, footer-note),
  )
}
