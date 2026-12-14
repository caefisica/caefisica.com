#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// F(u) = 0.3u² − 0.6u + 1.8. At u = 4 the slope is v = 1.8 and the tangent
// cuts the vertical axis at −G = F − uv = −3.
#cetz.canvas(length: 0.8cm, {
  import cetz.draw: *

  let f(u) = 0.3 * u * u - 0.6 * u + 1.8
  let (u0, v, g) = (4, 1.8, 3)
  let c = (u0, f(u0))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((-1.5, 0), (6.8, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, -4.4), (0, 7.4), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((6.8, -0.1), $u$, anchor: "north")
  content((-0.1, 7.4), $F$, anchor: "east")

  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  line((0, -g), (u0, -g), (u0, f(u0)), stroke: guia)

  let tangente(u) = (u, f(u0) + v * (u - u0))
  line(tangente(-0.6), tangente(6.2), stroke: (paint: calido, thickness: 1pt))
  line(..range(0, 41).map(i => {
    let u = -1.2 + 7.6 * i / 40
    (u, f(u))
  }), stroke: (paint: acento, thickness: 1.3pt))
  content((6.4, f(6.4)), $F = F(u)$, anchor: "south-east")

  arc((0, -g), start: 0deg, stop: calc.atan(v), radius: 1.1, anchor: "origin", stroke: (paint: tinta, thickness: 0.5pt))
  content((1.6, -g + 0.45), $sigma$)

  for (punto, nombre, lado) in ((c, $C$, "south-east"), ((0, -g), $A$, "south-east"), ((u0, -g), $B$, "north-west")) {
    circle(punto, radius: 0.08, fill: tinta, stroke: none)
    content((rel: (0, 0), to: punto), pad(4pt, nombre), anchor: lado)
  }
  content((u0 / 2, -g - 0.15), $u$, anchor: "north")

  // The vertical leg BC measures F + G: F above the axis, G below it.
  let cota = (paint: tinta, thickness: 0.5pt)
  line((u0 + 0.5, 0), (u0 + 0.5, f(u0)), stroke: cota, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.6))
  line((u0 + 0.5, -g), (u0 + 0.5, 0), stroke: cota, mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.6))
  content((u0 + 0.65, f(u0) / 2), $F(u)$, anchor: "west")
  content((u0 + 0.65, -g / 2), $G(v)$, anchor: "west")
})
