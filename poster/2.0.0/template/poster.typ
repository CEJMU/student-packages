#import "@ce/poster:2.0.0": ce-poster, side-by-side
#import "@ce/components:2.0.0": ce-colors, wuebanner, wueblock

#set par(justify: true)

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

#show: ce-poster.with(title, footer: [Footer])

#wuebanner[Motivation]

#lorem(100)

=== We can use WueBlocks!
#side-by-side[
  #wueblock(title: lorem(5))[
    #lorem(15) \
    - Bullet Point
  ]
][#wueblock(title: lorem(5))[
  #lorem(25) \
]]

#wuebanner[Evaluation]
== Setup
#lorem(100)
== Results
#lorem(200)

#wuebanner[Conclusion]
#lorem(30)
