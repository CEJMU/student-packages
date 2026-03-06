#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#let ce-background-en = image.with("resources/bg_en.svg")
#let ce-background-de = image.with("resources/bg_de.svg")
#let ce-watermark = image.with("resources/watermark.svg")
#let ce-logo-en = image.with("resources/logo_en.svg")
#let ce-logo-de = image.with("resources/logo_de.svg")
#let jmu-logo = image.with("resources/jmu.svg")

#let ce-colors = (
  gray: rgb("#D2D4D5"),
  white: rgb("#FFFFFF"),
  black: rgb("#000000"),
  blue: rgb("#1F5394"),
  green: rgb("#61ba33"),
  red: rgb("#ba3633"),
  orange: rgb("#f7931d"),
  note: rgb("FEEFD6"),
  // Terminal Buttons:
  terminal: rgb(38, 50, 56),
  button1: rgb(254, 94, 86),
  button2: rgb(254, 188, 45),
  button3: rgb(38, 202, 59),
  // Defaults:
  primary: rgb("#1F5394"),
  neutral-lightest: rgb("#ffffff"),
  neutral-darkest: rgb("#000000"),
)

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

#let _block(title: none, symbol: none, color: ce-colors.primary, body) = {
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
      radius: (top: 5pt),
      inset: (top: 0.4em, bottom: 0.3em, left: 0.5em, right: 0.5em),
      grid(
        columns: 2,
        gutter: 0.5em,
        align: horizon,
        symbol, text(fill: ce-colors.white, weight: "bold", title),
      ),
    ),

    block(
      fill: color.lighten(90%),
      width: 100%,
      radius: (bottom: 5pt),
      inset: 0.5em,
      body,
    ),
  )
}

#let tblock = _block.with(title: "Info", symbol: image("resources/info-circle-fill.svg"), color: ce-colors.blue)
#let eblock = _block.with(title: "Example", symbol: image("resources/caret-right-fill.svg"), color: ce-colors.green)
#let ablock = _block.with(
  title: "Alert",
  symbol: image("resources/exclamation-triangle-fill.svg"),
  color: ce-colors.red,
)

#let ce-style(body) = {
  // Global CE-wide styling
  set text(font: "Meta Pro", weight: "light", number-type: "lining")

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

  // Configure Tables:
  set table(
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

  show table.cell.where(y: 0): set text(ce-colors.white, weight: "bold")

  // Configure Code Blocks:
  show: codly-init.with()
  codly(zebra-fill: none, languages: codly-languages)

  body
}
