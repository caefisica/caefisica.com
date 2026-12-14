#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let pts = ((0, 1.2), (0.6, 2.3), (2.0, 2.6), (3.3, 2.0), (4.0, 1.4), (3.7, 0.3), (2.3, -0.2), (0.8, 0.0))
  catmull(..pts, close: true, tension: 0.5, fill: acento.transparentize(80%), stroke: (paint: acento, thickness: 1.3pt))
  content((2.0, 1.2), $D$)

  // orientación antihoraria sobre la frontera
  line((1.5, -0.12), (2.5, -0.17), stroke: (paint: calido, thickness: 1.3pt), mark: (end: "stealth", fill: calido, scale: 1))
  content((3.5, 2.5), text(fill: acento)[$partial D$], anchor: "west")
})
