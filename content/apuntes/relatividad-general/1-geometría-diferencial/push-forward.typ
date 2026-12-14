#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let vector(a, b, color) = line(a, b, stroke: (paint: color, thickness: 1.3pt), mark: (end: "stealth", fill: color, scale: 0.9))
  let punto(p) = circle(p, radius: 0.07, fill: tinta, stroke: none)
  let plano(c, color) = {
    let (x, y) = c
    line((x - 1.5, y - 0.8), (x + 0.9, y - 1.0), (x + 1.6, y + 0.8), (x - 0.8, y + 1.0), close: true, fill: color.transparentize(75%), stroke: (paint: color, thickness: 0.7pt))
  }

  // M
  hobby((-0.9, 1.3), (0.8, 2.1), (2.8, 1.6), (2.4, -0.1), (0.4, -0.9), (-0.6, 0.0), close: true, stroke: (paint: tinta, thickness: 0.9pt))
  content((-0.7, 0.2), $cal(M)$)
  let p = (1.0, 0.6)
  plano(p, acento)
  vector(p, (0.0, 1.2), acento)
  punto(p)
  content((rel: (0.1, -0.1), to: p), $p$, anchor: "north-west")
  content((0.0, 1.3), text(fill: acento)[$X_p$], anchor: "south-east")
  content((2.0, 0.0), box(fill: fondo, inset: 1pt, text(fill: acento)[$T_p cal(M)$]), anchor: "west")

  // flecha f
  hobby((3.0, 1.6), (4.2, 2.1), (5.4, 1.6), stroke: (paint: tinta, thickness: 0.7pt), mark: (end: "stealth", fill: tinta, scale: 0.9))
  content((4.2, 2.2), $f$, anchor: "south")

  // N
  circle((8.0, 0.6), radius: 1.9, stroke: (paint: tinta, thickness: 0.9pt))
  content((10.0, 0.6), $cal(N)$, anchor: "west")
  let q = (7.6, 0.6)
  plano(q, calido)
  vector(q, (8.5, 1.3), calido)
  punto(q)
  content((rel: (-0.1, -0.1), to: q), $f(p)$, anchor: "north-east")
  content((8.5, 1.3), box(fill: fondo, inset: 1pt, text(fill: calido)[$f_* X_p$]), anchor: "south-west")
  content((8.6, -0.3), box(fill: fondo, inset: 1pt, text(fill: calido)[$T_(f(p)) cal(N)$]), anchor: "north-west")
})
