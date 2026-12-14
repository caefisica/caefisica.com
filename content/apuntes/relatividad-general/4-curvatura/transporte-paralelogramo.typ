#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// V is carried from the origin to the opposite corner along A then B (blue)
// and along B then A (red). The two results differ by δV (exaggerated).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let a = (4.4, 1.1)
  let b = (1.1, 2.2)
  let esquina = (a.at(0) + b.at(0), a.at(1) + b.at(1))
  let flecha(desde, hasta, color, ancho: 1pt) = line(
    desde, hasta,
    stroke: (paint: color, thickness: ancho),
    mark: (end: "stealth", fill: color, scale: 0.8),
  )
  let mas(p, d) = (p.at(0) + d.at(0), p.at(1) + d.at(1))

  flecha((0, 0), a, acento)
  flecha(a, esquina, acento)
  flecha((0, 0), b, calido)
  flecha(b, esquina, calido)
  flecha((0, 0), (1.4, 0.8), tinta)
  flecha(esquina, mas(esquina, (1.6, 0.5)), acento, ancho: 1.3pt)
  flecha(esquina, mas(esquina, (1.1, 1.1)), calido, ancho: 1.3pt)

  content((2.2, 0.4), text(fill: acento, $A^rho$), anchor: "north")
  content((a.at(0) + 0.65, 2.0), text(fill: acento, $B^sigma$), anchor: "west", padding: 0.1)
  content((0.4, 0.5), $V^mu$, anchor: "south-west", padding: 0.1)
  content(mas(esquina, (1.6, 0.5)), text(fill: acento, $V^mu_((1))$), anchor: "west", padding: 0.12)
  content(mas(esquina, (1.1, 1.1)), text(fill: calido, $V^mu_((2))$), anchor: "south-west", padding: 0.1)
})
