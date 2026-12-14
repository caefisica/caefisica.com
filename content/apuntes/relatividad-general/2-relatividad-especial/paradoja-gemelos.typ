#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Alice stays at x = 0 from A to C. Bob goes out to B′ and comes back to C.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (alto, medio, ancho) = (4.4, 2.2, 2.2)
  let eje = (paint: tenue, thickness: 0.8pt)
  let marca = (end: "stealth", fill: tenue)
  line((-2, 0), (4.4, 0), stroke: eje, mark: marca)
  line((-2, 0), (-2, 5.2), stroke: eje, mark: marca)
  content((4.4, 0), text(fill: tenue, $x$), anchor: "west", padding: 0.1)
  content((-2, 5.2), text(fill: tenue, $t$), anchor: "south", padding: 0.1)

  line((0, 0), (0, alto), stroke: (paint: tinta, thickness: 1.2pt))
  line((0, 0), (ancho, medio), (0, alto), stroke: (paint: calido, thickness: 1.2pt))
  circle((0, medio), radius: 0.07, fill: tinta, stroke: none)
  for (p, n, a) in (((0, 0), $A$, "north"), ((0, medio), $B$, "east"), ((0, alto), $C$, "south-east")) {
    circle(p, radius: 0.07, fill: tinta, stroke: none)
    content((rel: (0, if a == "north" { -0.1 } else { 0 }), to: p), n, anchor: a, padding: 0.12)
  }
  circle((ancho, medio), radius: 0.07, fill: calido, stroke: none)
  content((ancho, medio), text(fill: calido, $B'$), anchor: "west", padding: 0.15)

  line((0, -0.7), (ancho, -0.7), stroke: (paint: tinta, thickness: 0.6pt), mark: (start: "|", end: "|", scale: 0.6))
  content((ancho / 2, -0.8), $Delta x$, anchor: "north")
  content((-0.2, 3.3), $Delta tau^"Alice"$, anchor: "east")
})
