#import "@preview/touying:0.8.0": *
#import "@ce/components:2.0.4": *

// Configure Header:
#let header(
  self,
  left-header: _ => grid.cell({
    set text(
      weight: "bold",
      size: 28pt,
      font: header-font
    )
    utils.display-current-heading(level: 2)
  }),
) = {
  set align(top)
  show: components.cell.with(
    fill: ce-colors.gray,
    height: 27.8mm,
  )
  grid(
    align: horizon,
    columns: (1fr, auto),
    rows: 1fr,
    inset: (x: 1cm, y: 0.4cm),
    {
      set align(left)
      utils.call-or-display(
        self,
        left-header,
      )
    },
    {
      utils.call-or-display(
        self,
        self.store.logos,
      )
    },
  )
}

#let footer(self) = {
  set align(horizon)
  show: components.cell.with(
    fill: ce-colors.gray,
    inset: (x: 1cm),
    height: 8mm,
  )
  set text(size: 11pt)
  {
    grid(
      rows: 8mm,
      columns: self.store.footer-columns,
      align: (left, right),
      utils.call-or-display(
        self,
        self.store.footer-left,
      ),
      utils.call-or-display(
        self,
        self.store.footer-right,
      ),
    )
  }
}

#let slide(title: auto, ..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()

  if title != auto {
    self.store.title = title
  }

  self = utils.merge-dicts(
    self,
    config-page(
      header: header,
      footer: footer,
    ),
  )
  touying-slide(self: self, ..args)
})

#let title-slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()

  // Configure Body:
  let body = {
    set align(center + horizon)
    let title = text(
      size: 28pt,
      fill: ce-colors.neutral-lightest,
      weight: "bold",
      font: header-font,
      info.title,
    )
    block(
      fill: ce-colors.primary,
      width: 100%,
      inset: 16pt,
      if info.subtitle != none {
        grid(
          rows: (auto, auto),
          gutter: 0.75cm,
          title,
          text(
            size: 20pt,
            fill: ce-colors.neutral-lightest,
            info.subtitle,
          ),
        )
      } else {
        title
      },
    )
    set text(fill: ce-colors.neutral-darkest)
    if info.author != none {
      v(1em)
      block(text(
        info.author,
      ))
    }
    if info.institution != none {
      block(text(
        info.institution,
      ))
    } else {
      v(1em)
    }
    if info.date != none {
      block(text(
        utils.display-info-date(self),
      ))
    }
  }

  self = utils.merge-dicts(
    self,
    config-page(
      header: header.with(left-header: jmu-logo(width: 6.642cm)), // Set like LaTeX
      footer: footer,
      background: image("bg.svg"),
    ),
  )

  touying-slide(self: self, body)
})

#let new-section-slide(self: none, body) = touying-slide-wrapper(self => {
  let main-body = {
    set text(
      size: 28pt,
      fill: ce-colors.white,
    )
    place(
      center + horizon,
      dy: -1.5cm,
      rect(
        fill: ce-colors.blue,
        width: 100%,
        inset: (y: 16pt),
        utils.display-current-heading(level: 1)
      )
    )
  }

  touying-slide(self: self, main-body)
})

#let focus-slide(body) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-page(
      fill: ce-colors.primary,
      margin: 1em,
    ),
  )
  set text(fill: ce-colors.white, size: 2em)
  touying-slide(self: self, align(horizon + center, body))
})

#let img-slide(picture, ..args) = touying-slide-wrapper(self => {
  self = utils.merge-dicts(
    self,
    config-page(
      background: place(bottom + center, picture),
      header: header,
      footer: footer,
    ),
  )

  touying-slide(self: self, ..args)
})

#let default-footer-left(self) = {
  let presenter = if "short-author" in self.info { self.info.short-author } else { self.info.author }
  let short-title = if self.info.short-title == auto { self.info.title } else { self.info.short-title }
  let venue = if "venue" in self.info { self.info.venue } else { none }

  let footer = [#short-title | #presenter]

  if venue != none {
    footer += [ | #venue]
  }

  footer
}

#let ce-theme(
  aspect-ratio: "16-9",
  footer-columns: (1fr, auto),
  footer-left: default-footer-left,
  footer-right: self => {
    context utils.slide-counter.display() + " / " + utils.last-slide-number
  },
  logos: ce-logo-en(width: 5.643cm), // Set like LaTeX
  ..args,
  body,
) = {
  show: ce-style

  show: touying-slides.with(
    config-page(
      paper: "presentation-" + aspect-ratio,
      margin: (top: 27.8mm + 8mm, bottom: 8mm + 3mm, x: 1cm, y: 1cm),
      footer: none,
      header: none,
    ),

    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
    ),

    // Config Store
    config-store(
      title: none,
      footer-columns: footer-columns,
      footer-left: footer-left,
      footer-right: footer-right,
      logos: logos,
    ),

    // Configure Colors:
    config-colors(
      primary: ce-colors.primary,
      neutral-lightest: ce-colors.neutral-lightest,
      neutral-darkest: ce-colors.neutral-darkest,
    ),

    config-methods(
      init: (self: none, body) => {
        // Configure Text:
        set text(size: 20pt)

        body
      },
      alert: (self: none, it) => text(fill: ce-colors.primary, it, weight: "bold"),
    ),
    ..args,
  )

  body
}
