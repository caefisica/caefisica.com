#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Two masses M and m fall the same way in a cabin at rest on the Earth and in
// a cabin accelerated in empty space.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let grueso = (paint: tinta, thickness: 1pt)
  let flecha(a, b, color: tinta, ancho: 0.8pt) = line(a, b, stroke: (paint: color, thickness: ancho), mark: (end: "stealth", fill: color))

  let cabina(x) = {
    rect((x, 0), (x + 3, 3.6), stroke: grueso)
    for (dx, r, nombre) in ((0.9, 0.2, $M$), (2.0, 0.13, $m$)) {
      circle((x + dx, 2.1), radius: r, fill: tenue, stroke: none)
      content((x + dx, 2.1 + r + 0.1), nombre, anchor: "south")
      flecha((x + dx, 2.1 - r - 0.05), (x + dx, 1.1))
    }
  }

  rect((-0.4, -0.8), (3.4, 0), fill: tenue.transparentize(75%), stroke: grueso)
  cabina(0)
  content((1.5, -0.4), [Tierra])
  flecha((-1.1, 3.0), (-1.1, 0.8), color: acento, ancho: 1.2pt)
  content((-1.3, 1.9), text(fill: acento, $arrow(g)$), anchor: "east")

  cabina(6)
  content((7.5, -0.4), [Espacio vacío])
  flecha((5.2, 0.8), (5.2, 3.0), color: calido, ancho: 1.2pt)
  content((5.0, 1.9), text(fill: calido, $arrow(a)$), anchor: "east")
  flecha((7.5, 3.8), (7.5, 4.8), color: calido, ancho: 2pt)
})
