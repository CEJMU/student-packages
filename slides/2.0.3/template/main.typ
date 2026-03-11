#import "@ce/slides:2.0.3" : *
#import "@preview/codly:1.3.0": *
#import "@preview/codly-languages:0.1.1": *

#show: ce-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Name der Tollen Vorlesung],
    short-title: [NdTV],                // optional
    subtitle: [über ein tolles Thema],  // optional
    author: [Prof. Dr. Matthias Jung],  // optional
    short-author: [Matthias Jung],      // optional
    date: datetime.today(),             // optional
    venue: [SoSe 2025]                  // optional
  ),
)
#title-slide()

= This is a subsection

== Listen und Numerierungen

Ein Itemize macht man einfach mit `-`

- #lorem(20)
  - #lorem(10)
    - #lorem(20)

Die Nummerierung macht man einfach mit `+`

+ #lorem(20)
+ #lorem(10)
  + #lorem(20)

== Tabellen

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

== Slide Columns

#slide(composer: (1fr, auto))[
  Erste Column mit breite
][
  Second column.
]

== Columns im code

#grid(
  columns: (30%, 70%),
  gutter: 1em,
  lorem(20),
  lorem(30),
)

#lorem(80)

== Blocks

#tblock(title: [Block Title])[#lorem(20)]

#eblock()[Foo] 

#ablock[
  - Die Aufzählungsfarbe
  - passt sich
  - dem Hintergrund an
]

== Columns and Blocks

#grid(
  columns: (30%, 70%),
  gutter: 1em,
  eblock[
    - Die Aufzählungsfarbe 
    - passt sich
    - dem Hintergrund an
  ],
  lorem(30),
)

$ a + c = integral_(0)^(infinity) a dot b d t  $

== Code und Terminal

```cpp
#include <iostream>                        

int main(){                                // Hauptfunktion
    std::cout << "Hallo, du schöne Welt!"; // Ausgabe eines Textes
}
```

#terminal[```bash
cat file.txt | grep "Eiersalat"
```]

== Focus
#focus-slide(lorem(20))

== Image Slide
#img-slide(rect(fill: gradient.radial(..color.map.rainbow), width: 100%, height: 100%))

== Animationen

- Text 1 #pause 
- Text 2 #meanwhile
- Text 3 #pause

Eiersalat