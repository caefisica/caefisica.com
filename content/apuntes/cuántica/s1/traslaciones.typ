#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Translating by aₓ then a_y, through B, ends at the same D as a_y then aₓ,
// through C.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (paint: tenue, thickness: 0.6pt)
  line((0, 0), (5.4, 0), stroke: eje, mark: (end: "stealth", fill: tenue))
  line((0, 0), (0, 4.6), stroke: eje, mark: (end: "stealth", fill: tenue))
  content((5.4, -0.1), $x$, anchor: "north")
  content((-0.1, 4.6), $y$, anchor: "east")

  let (a, b, c, d) = ((1, 0.8), (4.2, 0.8), (1, 3.8), (4.2, 3.8))
  let primero = (paint: acento, thickness: 1.2pt)
  let segundo = (paint: calido, thickness: 1.2pt)
  let flecha(color) = (end: "stealth", fill: color)
  line(a, b, stroke: primero, mark: flecha(acento))
  line(b, d, stroke: primero, mark: flecha(acento))
  line(a, c, stroke: segundo, mark: flecha(calido))
  line(c, d, stroke: segundo, mark: flecha(calido))

  for (punto, nombre, lado) in ((a, $A$, "north-east"), (b, $B$, "north-west"), (c, $C$, "south-east"), (d, $D$, "south-west")) {
    circle(punto, radius: 0.07, fill: tinta, stroke: none)
    content(punto, pad(4pt, nombre), anchor: lado)
  }
  content((2.6, 0.7), $a_x$, anchor: "north")
  content((4.3, 2.3), $a_y$, anchor: "west")
  content((0.9, 2.3), $a_y$, anchor: "east")
  content((2.6, 3.9), $a_x$, anchor: "south")
})
