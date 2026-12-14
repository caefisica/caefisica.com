#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p = (3, 1.2)

  // variedad
  hobby((-0.4, 0.3), (2.6, -0.6), (6.6, 0.3), (7.0, 2.2), (3.8, 3.0), (-0.2, 2.2), close: true, fill: acento.transparentize(85%), stroke: (paint: acento, thickness: 0.9pt))
  content((6.4, 0.2), text(fill: acento)[$cal(M)$])

  // plano tangente
  line((0.3, -0.2), (4.3, 1.0), (5.7, 2.6), (1.7, 1.4), close: true, fill: tenue.transparentize(75%), stroke: (paint: tenue, thickness: 0.7pt))
  content((2.4, 2.3), $T_p cal(M)$)

  // dos curvas con la misma velocidad en p
  hobby((0.9, 0.5), p, (5.3, 2.0), stroke: (paint: acento, thickness: 1.1pt))
  hobby((1.1, 1.3), (2.0, 1.0), p, (4.1, 1.75), (5.0, 1.45), stroke: (paint: calido, thickness: 1.1pt))
  content((0.8, 0.45), text(fill: acento)[$gamma_1$], anchor: "east")
  content((5.1, 1.35), text(fill: calido)[$gamma_2$], anchor: "north-west")

  // vector tangente
  line(p, (4.6, 1.65), stroke: (paint: tinta, thickness: 1.2pt), mark: (end: "stealth", fill: tinta, scale: 0.9))
  circle(p, radius: 0.07, fill: tinta, stroke: none)
  content((rel: (-0.1, -0.12), to: p), $p$, anchor: "north-east")
  content((4.1, 1.15), $v$, anchor: "north")
})
