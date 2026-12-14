#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The two dashed curves are variations of the solid one that keep p and q fixed.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (p, q) = ((0, 0), (8, 2.6))
  let fina = (paint: tenue, thickness: 0.8pt, dash: "dashed")
  hobby(p, (2, 1.0), (4, 1.3), (6, 1.6), q, stroke: (paint: tinta, thickness: 1.2pt))
  hobby(p, (2, 1.5), (4, 1.85), (6, 2.3), q, stroke: fina)
  hobby(p, (2, 0.4), (4, 0.6), (6, 1.2), q, stroke: fina)
  circle(p, radius: 0.1, fill: tinta, stroke: none)
  circle(q, radius: 0.1, fill: tinta, stroke: none)
  content(p, $p$, anchor: "north-east", padding: 0.15)
  content(q, $q$, anchor: "west", padding: 0.15)
  content((4, 1.3), $x^mu (lambda)$, anchor: "north", padding: 0.2)
  content((3.0, 2.4), text(fill: tenue, $x^mu (lambda) + delta x^mu (lambda)$), anchor: "south-west")
})
