#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#let ce-background-en = image.with("resources/bg_en.svg")
#let ce-background-de = image.with("resources/bg_de.svg")
#let ce-watermark = image.with("resources/watermark.svg")
#let ce-logo-en = image.with("resources/logo_en.svg")
#let ce-logo-de = image.with("resources/logo_de.svg")
#let jmu-logo = image.with("resources/jmu.svg")
#let ce-chip = image.with("resources/ce-chip.svg")
#let header-font = "Inclusive Sans"
#let format-header = text.with(font: header-font)

#let ce-colors = (
  gray: rgb("#D2D4D5"),
  white: rgb("#FFFFFF"),
  black: rgb("#000000"),
  blue: rgb("#02246C"),
  green: rgb("#016E3A"),
  red: rgb("#EB6C5F"),
  orange: rgb("#EF861F"),
  note: rgb("#FEEFD6"),
  // Terminal Buttons:
  terminal: rgb(38, 50, 56),
  button1: rgb(254, 94, 86),
  button2: rgb(254, 188, 45),
  button3: rgb(38, 202, 59),
  // Defaults:
  primary: rgb("#02246C"),
  neutral-lightest: rgb("#FFFFFF"),
  neutral-darkest: rgb("#000000"),
)

#let primary-colors = (
  rgb("#00306f"),
  rgb("#5498ff"),
  rgb("#ed6a5b"),
  rgb("#f1ebdf"),
)

// Caution: might not be entirely accurate!
#let secondary-colors = (
  rgb("#821349"),
  rgb("#f14e83"),
  rgb("#907bcd"),
  rgb("#f6c21a"),
  rgb("#feeeb4"),
  rgb("#e1d0f5"),
  rgb("#b7d6d4"),
  rgb("#a0c1a9"),
  rgb("#15a291"),
)

#let faculty-color = rgb("#168494")
#let university-color = rgb("#02246C")

#let terminal(it) = {
  set raw(theme: "onedark.tmTheme")
  grid(
    columns: 1,
    gutter: -1pt,
    block(
      fill: ce-colors.terminal,
      width: 100%,
      inset: (top: 0.4em, bottom: 0.3em, left: 0.5em, right: 0.5em),
      radius: (top-left: 0.3em, top-right: 0.3em),
      grid(
        columns: (auto, auto, auto),
        inset: 0pt,
        gutter: 5pt,
        circle(
          fill: ce-colors.button1,
          width: 0.5em,
          height: 0.5em,
        ),
        circle(
          fill: ce-colors.button2,
          width: 0.5em,
          height: 0.5em,
        ),
        circle(
          fill: ce-colors.button3,
          width: 0.5em,
          height: 0.5em,
        ),
      ),
    ),
    block(
      fill: ce-colors.terminal,
      width: 100%,
      inset: (top: 0.5em, bottom: 0.5em, left: 0.5em, right: 0.5em),
      radius: (bottom-left: 0.3em, bottom-right: 0.3em),
      no-codly(text(fill: white, it)),
    ),
  )
}

#let wuebanner(width: 100%, height: 2em, body) = box(
  width: width,
  height: height,
  grid(
    columns: 3,
    align: center + horizon,
    image(height: 100%, "resources/banner-left.svg"),
    rect(width: 100%, height: 100%, fill: ce-colors.blue)[#text(fill: white, weight: "bold")[#heading(body)]],
    image(height: 100%, "resources/banner-right.svg"),
  ),
)

#let wueblock(title: none, symbol: none, color: ce-colors.primary, body) = {
  // TODO this currently overrides the marker symbol. is there a more clever way?
  show list: it => {
    for item in it.children [
      #box(square(width: 0.6em, fill: color)) #item.body \
    ]
  }

  grid(
    columns: 1,
    row-gutter: 0pt,
    block(
      fill: color,
      width: 100%,
      inset: (x: 0.5em, y: 0.3em),
      grid(
        columns: 2,
        column-gutter: if symbol != none { 0.5em } else { 0pt },
        align: horizon,
        symbol, text(fill: ce-colors.white, weight: "bold", title),
      ),
    ),
    block(
      fill: color.lighten(90%),
      width: 100%,
      inset: 0.5em,
      body,
    ),
  )
}

#let tblock = wueblock.with(title: "Info", symbol: image("resources/info-circle-fill.svg"), color: ce-colors.blue)
#let eblock = wueblock.with(title: "Example", symbol: image("resources/caret-right-fill.svg"), color: ce-colors.green)
#let ablock = wueblock.with(
  title: "Alert",
  symbol: image("resources/exclamation-triangle-fill.svg"),
  color: ce-colors.red,
)

#let ce-table = table.with(
  fill: (x, y) => (
    if y == 0 {
      ce-colors.blue
    } else {
      if calc.odd(y) {
        ce-colors.gray
      } else {
        ce-colors.gray.lighten(50%)
      }
    }
  ),
  stroke: none,
)

#let ce-header(..cells) = table.header(
  ..cells.pos().map(c => table.cell(text(fill: white, weight: "bold", c))),
)

#let ce-style(body) = {
  // Global CE-wide styling
  set text(font: "Source Sans 3", weight: "light")
  show math.equation: set text(font: "STIX Two Math")

  set smartquote(quotes: "»«")

  // Position caption for tables above content
  show (
    figure.where(
      kind: table,
    )
  ): set figure.caption(position: top)

  // Configure Lists:
  set list(
    marker: (
      // TODO: Make it aligned to the middle of the line ... ?
      square(width: 0.6em, fill: ce-colors.primary),
      square(width: 0.6em, fill: ce-colors.gray),
      text(fill: ce-colors.black, [--]),
    ),
  )

  // Configure Enums:
  set enum(
    numbering: (..n) => {
      n = n.pos()
      let level = n.len()
      if level == 1 {
        numbering("1.", ..n)
      } else if level == 2 {
        numbering("a.", ..n.slice(1))
      } else if level == 3 {
        numbering("I.", ..n.slice(2))
      } else {
        numbering("1.", ..n)
      }
    },
    full: true,
  )

  // Configure Code Blocks:
  show: codly-init.with()
  codly(zebra-fill: none, languages: codly-languages)

  body
}
