#import "@ce/poster:1.2.0": ce-poster
#import "@ce/components:1.3.0": wueblock

#let title = [
  #grid(
    rows: 2,
    gutter: 1cm,
    [
      = Extraordinary poster title
      Many cooperating universities\
      and other collaborators],
  )
]

#show: ce-poster.with(title, [Footer])

= This is my poster.
#set par(justify: true)

#lorem(100)

== We can use WueBlocks
#wueblock(title: lorem(5))[
  #lorem(15) \
  - Bullet Point
]

== #lorem(5)
#lorem(400)

=== Conlusiono
#lorem(15)
