#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Trajectories with different velocities pass through one point of
// configuration space, so the curves cross there.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (6, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((6, -0.1), $q_1$, anchor: "north")
  content((-0.1, 5), $q_2$, anchor: "east")

  let centro = (3, 2.5)
  let trazo = (paint: acento, thickness: 1pt)
  for (inicio, fin) in (
    ((0.8, 1.0), (5.2, 4.0)),
    ((1.0, 4.2), (4.8, 0.9)),
    ((0.6, 2.9), (5.4, 2.2)),
    ((2.2, 0.5), (3.4, 4.6)),
  ) {
    hobby(inicio, centro, fin, stroke: trazo)
  }
  circle(centro, radius: 0.09, fill: calido, stroke: none)
})
