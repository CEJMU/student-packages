#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#let ce-background-en = image("resources/bg_en.svg")
#let ce-background-de = image("resources/bg_de.svg")
#let ce-watermark = image("resources/watermark.svg")
#let ce-logo-en = image("resources/logo_en.svg")
#let ce-logo-de = image("resources/logo_de.svg")
#let jmu-logo = image("resources/jmu.svg")

#let ce-style(body) = {
  // Global CE-wide styling
  set text(font: "Meta Pro", weight: "light", number-type: "lining")

  // Position caption for tables ans listings above content
  show (
    figure
      .where(
        kind: table,
      )
      .or(
        figure.where(
          kind: raw,
        ),
      )
  ): set figure.caption(position: top)

  // Code Blocks
  show: codly-init.with()
  codly(zebra-fill: none, languages: codly-languages)

  body
}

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
