#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let r = 1.8
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let punto(p) = circle(p, radius: 0.07, fill: tinta, stroke: none)

  // esfera
  circle((0, 0), radius: r, fill: acento.transparentize(85%), stroke: (paint: acento, thickness: 0.9pt))
  arc((0, 0), start: 180deg, stop: 360deg, radius: (r, 0.55), anchor: "origin", stroke: (paint: acento, thickness: 0.7pt))
  arc((0, 0), start: 180deg, stop: 0deg, radius: (r, 0.55), anchor: "origin", stroke: (paint: acento, thickness: 0.7pt, dash: "dashed"))

  // plano ecuatorial
  line((-2.5, -0.75), (4.3, -0.75), (5.1, 0.85), (-1.7, 0.85), close: true, fill: tenue.transparentize(80%), stroke: (paint: tenue, thickness: 0.7pt))
  content((4.4, 0.45), $RR^n$, anchor: "east")

  // proyección desde el polo norte
  let (n, c, x, p) = ((0, r), (0, 0), (1.5, 0.995), (3.35, 0))
  line(c, n, stroke: guia)
  line(c, p, stroke: guia)
  line(n, p, stroke: (paint: calido, thickness: 1pt))
  for q in (n, c, x, p) { punto(q) }

  content((rel: (0, 0.1), to: n), $N$, anchor: "south")
  content((rel: (0.1, 0.1), to: x), $x$, anchor: "south-west")
  content((rel: (-0.1, -0.1), to: c), $C$, anchor: "north-east")
  content((rel: (0, -0.12), to: p), $phi^(-)(x)$, anchor: "north")
  content((-2.0, 2.1), $S^n$, anchor: "east")
  content((-0.8, 1.0), $u^+$)
  content((-0.8, -1.2), $u^-$)
})
