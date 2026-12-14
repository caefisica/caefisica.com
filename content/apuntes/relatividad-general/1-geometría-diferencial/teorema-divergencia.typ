#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let pts = ((0, 1.6), (0.8, 2.8), (2.4, 3.0), (3.6, 2.5), (4.2, 1.4), (3.4, 0.4), (2.2, 0.9), (1.0, 0.0))
  catmull(..pts, close: true, tension: 0.5, fill: acento.transparentize(80%), stroke: (paint: calido, thickness: 1.5pt))
  content((2.1, 1.8), text(fill: acento)[$cal(M)$])
  content((4.3, 2.6), text(fill: calido)[$S$], anchor: "west")

  // flujo hacia afuera de la superficie
  let flechas = (((0.8, 2.8), (0.4, 3.4)), ((2.4, 3.0), (2.5, 3.7)), ((3.6, 2.5), (4.2, 3.0)), ((4.2, 1.4), (4.9, 1.4)), ((3.4, 0.4), (3.8, -0.2)), ((1.0, 0.0), (0.7, -0.6)), ((0, 1.6), (-0.7, 1.6)))
  for (a, b) in flechas {
    line(a, b, stroke: (paint: tinta, thickness: 0.9pt), mark: (end: "stealth", fill: tinta, scale: 0.7))
  }
})
