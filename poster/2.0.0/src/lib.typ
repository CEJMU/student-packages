#import "@ce/components:2.0.0": ce-colors, ce-logo-en, ce-style, ce-watermark, jmu-logo

#let header-content(title) = {
  grid(
    columns: (1fr, 2fr, 1fr),
    rows: 1fr,
    align: center,
    grid.cell(align: left + horizon, jmu-logo()),
    grid.cell(align: horizon, title),
    grid.cell(align: right + horizon, ce-logo-en()),
  )
}

#let header-bar(title) = {
  rect(fill: rgb("d1d3d4"), height: 12cm, width: 100%, inset: (
    left: 2cm,
    right: 2cm,
    top: 1cm,
    bottom: 1cm,
  ))[#header-content(title)]
}

#let footer-bar(footer-content) = {
  rect(
    fill: rgb("d1d3d4"),
    height: 3cm,
    width: 100%,
  )[
    #set align(center + horizon)
    #footer-content
  ]
}

#let ce-poster(title, paper: "a0", header: header-content, footer: [], body) = [
  #show: ce-style
  #let font-size-table = ("a0": 48pt, "a1": 34pt)
  #let margin-table = (
    "a0": (left: 2cm, right: 2cm, top: 15cm, bottom: 4cm),
    "a1": (left: 2cm, right: 2cm, top: 14cm, bottom: 3cm),
  )
  #set text(size: font-size-table.at(paper))
  #set page(paper: paper, margin: margin-table.at(paper), background: {
    {
      set image(width: 175%)
      place(bottom + right, ce-watermark(), dx: 70%, dy: 20%)
    }
    place(top + right, grid(
      rows: (8cm, 8cm),
      columns: 1,
      jmu-logo(),
    ))
    place(top, header-bar(title))
    place(bottom, footer-bar(footer))
  })

  #body
]

//More practicable variant of creating a grid of content
//Copyright: SRA Leibniz Universität Hannover
#let side-by-side(columns: none, gutter: 1em, ..bodies) = {
  let bodies = bodies.pos()
  let columns = if columns == none {
    (1fr,) * bodies.len()
  } else {
    columns
  }
  if columns.len() != bodies.len() {
    panic("number of columns must match number of content arguments")
  }

  grid(columns: columns, gutter: gutter, ..bodies)
}
