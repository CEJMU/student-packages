#import "@ce/components:1.3.0": ce-colors, ce-logo-en, ce-style, ce-watermark, jmu-logo

#let header(title) = {
  rect(fill: rgb("d1d3d4"), height: 14cm, width: 100%, inset: (left: 2cm, right: 2cm, top: 1cm, bottom: 1cm))[
    #grid(
      columns: (22%, 56%, 22%),
      rows: 1fr,
      align: center,
      grid.cell(align: left + horizon, jmu-logo()),
      grid.cell(align: horizon, title),
      grid.cell(align: right + horizon, ce-logo-en()),
    )
  ]
}

#let footer_bar(footer) = {
  rect(
    fill: rgb("d1d3d4"),
    height: 3cm,
    width: 100%,
  )[
    #set align(center + horizon)
    #footer
  ]
}

#let ce-poster(title, footer, body) = [
  #show: ce-style
  #set text(size: 48pt)
  #set page(paper: "a0", columns: 2, margin: (left: 2cm, right: 2cm, top: 18cm, bottom: 4cm), background: {
    {
      set image(width: 175%)
      place(bottom + right, ce-watermark(), dx: 70%, dy: 20%)
    }
    place(top + right, grid(
      rows: (8cm, 8cm),
      columns: 1,
      jmu-logo(),
    ))
    place(top, header(title))
    place(bottom, footer_bar(footer))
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
