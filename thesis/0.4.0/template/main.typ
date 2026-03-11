#import "@ce/thesis:0.4.0": thesis
#import "@ce/components:1.2.0": *
#import "@preview/abbr:0.3.0"
#import "appendix.typ"

#abbr.load("abbreviations.csv")

#let abstract = lorem(200);
#let zusammenfassung = lorem(200);

#show: thesis.with(
  thesis-type: "bachelor",
  title: lorem(5),
  subtitle: lorem(10),
  author: "Max Mustermann",
  date: datetime.today(),
  abstract: abstract,
  zusammenfassung: zusammenfassung,
  appendix: include "appendix.typ",
  bibliography: bibliography("library.bib", style: "ieee")
)

= Introduction
#lorem(600)@jun_17@junhei_16
#figure(
  rect(width: 5cm, height: 2cm, fill: blue),
  caption: "Sample Figure",
)

= Related Work
#lorem(1000)

= Implementation
Here, we use @PDE:pla, to derive useful formulas.
I have a proof for this @PDE, but there is not enough space in this thesis to write it.

== Subsection 1
#eblock(title: [Example 1])[#lorem(10)]

== Subsection 2
Lists:
- Level 0
  - Level 1
    - Level 2

Enumerations:
+ Level 0
  + Level 1
    + Level 2
  + Level 1

= Evaluation
#figure(
  table(
    columns: (auto, auto),
    table.header([*Column 1*], [*Column 2*]),
    $ x $, lorem(10),
    $ y $, lorem(5),
  ),
  caption: "Sample Table",
)

== Subsection
#figure(
  ```rust
  fn main() {
      println!("Hello, world!");
  }
  ```,
  caption: [Sample Listing],
)

= Conclusion
#lorem(500)
