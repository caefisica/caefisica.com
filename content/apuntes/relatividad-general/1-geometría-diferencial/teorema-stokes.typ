#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (rx, ry, h) = (2.2, 0.6, 1.9)

  // superficie: casquete sobre la curva frontera
  merge-path(fill: acento.transparentize(80%), stroke: none, {
    arc((0, 0), start: 180deg, stop: 360deg, radius: (rx, ry), anchor: "origin")
    arc((0, 0), start: 0deg, stop: 180deg, radius: (rx, h), anchor: "origin")
  })
  arc((0, 0), start: 0deg, stop: 180deg, radius: (rx, h), anchor: "origin", stroke: (paint: acento, thickness: 0.9pt))
  arc((0, 0), start: 0deg, stop: 180deg, radius: (rx, ry), anchor: "origin", stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"))

  // frontera orientada
  arc((0, 0), start: 180deg, stop: 360deg, radius: (rx, ry), anchor: "origin", stroke: (paint: calido, thickness: 1.5pt))
  line((0.0, -ry), (0.6, -ry + 0.005), stroke: (paint: calido, thickness: 1.5pt), mark: (end: "stealth", fill: calido, scale: 1))

  // normal
  line((0, 0.9), (0, 2.5), stroke: (paint: tinta, thickness: 1pt), mark: (end: "stealth", fill: tinta, scale: 0.9))
  content((0.12, 2.4), $n$, anchor: "west")
  content((-0.9, 1.0), text(fill: acento)[$cal(M)$])
  content((1.6, -0.85), text(fill: calido)[$partial cal(M)$], anchor: "north-west")
})
