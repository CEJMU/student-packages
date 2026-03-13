#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *
#import "@preview/abbr:0.3.0"
#import "@ce/components:1.4.0": *

#let title-page(thesis-type, title, subtitle, author, date) = {
  // Set the title pages layout
  set page(
    number-align: center,
    background: context {
      if counter(page).get().first() == 1 {
        if text.lang == "de" [
          #ce-background-de()
        ] else [
          #ce-background-en()
        ]
      }
    },
  )

  // The page can contain a logo if you pass one with `logo: "logo.png"`.
  v(3cm)

  // Compose title page
  align(center, [
    #{
      let thesis-table = (
        "bachelor": "Bachelor Thesis",
        "master": "Master Thesis",
      )
      let thesis = thesis-table.at(thesis-type)
      text(size: 20pt, weight: "regular", thesis)
    }
    #v(1cm)

    // Title
    #text(2em, font: "Meta Pro", weight: "bold", title)

    // Subtitle
    #text(15pt, font: "Meta Pro", weight: "bold", subtitle)
    #v(0.5cm)

    // Author
    #text(20pt, weight: "regular", author)

    // Date
    #text(20pt, weight: "regular", date.display("[day].[month].[year]"))

    #v(8cm)

    //Publishers
    #text(20pt, weight: "regular", [Computer Engineering #sym.dash University of Würzburg])
  ])
  pagebreak()
}

#let abstract-page(abstract, zusammenfassung) = {
  context {
    if text.lang != "de" {
      heading(level: 3, numbering: none, outlined: false)[
        Abstract
      ]
      abstract
    }


    heading(level: 3, numbering: none, outlined: false)[
      Zusammenfassung
    ]
    zusammenfassung
  }
  pagebreak()
}

#let toc-page() = {
  context {
    // Table of contents styling

    show outline.entry: it => link(
      it.element.location(),
      it.indented(it.prefix(), if it.element.level == 1 {
        set text(font: "Meta Pro", weight: "bold")
        it.body()
        box(width: 1fr)
        it.page()
      } else {
        it.inner()
      }),
    )

    // Print table of contents
    outline(depth: 3, indent: auto)
  }

  pagebreak()
}

#let thesis(
  thesis-type: "bachelor",
  title: "Sample Title",
  subtitle: "Sample Subtitle",
  author: "Sample Author",
  date: datetime.today(),
  abstract: [Sample Abstract],
  zusammenfassung: [Beispielzusammenfassung],
  appendix: [],
  bibliography: none,
  body,
) = {
  // Set the CE-Style
  show: ce-style

  // Set the document's basic properties.
  set document(author: author, title: title)

  // Enable breaking tables withing figures across multiple pages
  show figure.where(kind: table): set block(breakable: true)

  // Enable breaking of code listings across multiple pages
  show figure.where(kind: raw): set block(breakable: true)

  // Global font setting
  set text(font: "Libertinus Serif", size: 12pt)

  // Don't line break in inline math
  show math.equation.where(block: false): box

  // Dont break figures and tables over multiple pages
  show figure: set block(breakable: false)
  show table: set block(breakable: false)

  // Floating figures
  set figure(placement: auto)

  // Abbreviations
  show: abbr.show-rule

  // Font setting for headings
  show heading: set text(
    font: "Meta Pro",
    weight: "bold",
    size: 1.5em,
    fill: ce-colors.blue,
  )

  // Spacing below headings
  show heading: set block(below: 1em)

  // Set numbering style of headings
  set heading(
    numbering: "1.1",
  )

  set par(justify: true)
  set page(numbering: "I")
  title-page(thesis-type, title, subtitle, author, date)
  {
    set page(margin: (left: 3.5cm, right: 3.5cm))
    abstract-page(abstract, zusammenfassung)
  }
  toc-page()

  // Include top-level section as page header on each additional page of the section
  set page(header: context {
    let matches = query(heading.where(depth: 1))
    let current = counter(page).get()
    let has-chapter = matches.any(m => counter(page).at(m.location()) == current)
    if not has-chapter {
      let current-chapter = matches.filter(m => counter(page).at(m.location()) < current).last()
      let current-chapter-body = current-chapter.body
      let numbering = current-chapter.numbering
      if numbering != none {
        let current-chapter-number = counter(heading).at(current-chapter.location()).first()
        [_ #current-chapter-number _ _ #current-chapter-body _]
      } else {
        [_ #current-chapter-body _]
      }
    }
  })

  // Include a pagebreak before every top-level section
  show heading.where(depth: 1): body => {
    pagebreak(weak: true)
    body
  }

  // Main body
  set page(numbering: "1")

  body

  set heading(numbering: "A.1")
  counter(heading).update(0)
  appendix
  
  set heading(numbering: none)
  show outline: set heading(outlined: true)

  abbr.list()

  outline(
    title: [List of Figures],
    target: figure.where(kind: image),
  )

  outline(
    title: [List of Tables],
    target: figure.where(kind: table),
  )

  outline(
    title: [List of Listings],
    target: figure.where(kind: raw),
  )

  bibliography
}
