#import "@ce/components:2.0.4": *

#show: ce-style

#ce-logo-en(width: 10em)

= CE-Style

This is a demonstration of the CE-Style.

1234567890

"Dies hier ist ein Zitat"

#set par(justify: true)
#lorem(100)

== Bullet Lists

Normal list.
- Text
- Level 1
  - Level 2
    - Level 3
- ...

Multiple lines.
- This list item spans multiple
  lines because it is indented.

== Enumerations

+ Level 1
  + Level 2
+ Level 1
+ Level 1
  + Level 2
    + Level 3

#pagebreak()

== Tables

#ce-table(
  columns: (1fr, auto, auto),
  ce-header(
    [Substance],
    [Subcritical °C],
    [Supercritical °C],
  ),
  [Hydrochloric Acid],
  [12.0], [92.1],
  [Sodium Myreth Sulfate],
  [16.6], [104],
  [Potassium Hydroxide],
  table.cell(colspan: 2, align: center)[24.7],
)

== Blocks

#tblock(title: [Information Block])[#lorem(20)]

#eblock()[Foo]

#ablock[
  - Die Aufzählungsfarbe
  - passt sich
  - dem Hintergrund an
]

== Source Code

#figure(
  ```rust
  fn main() {
      println!("Hello World!");
  }
  ```,
  caption: [Source code blocks are automatically styled.],
)

== Terminal

#terminal[```bash
cat file.txt | grep "Eiersalat"
```]
