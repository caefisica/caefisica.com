#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A point (q, p) fixes the state, so one trajectory passes through each point
// and two trajectories never meet.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (6, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((6, -0.1), $q$, anchor: "north")
  content((-0.1, 5), $p$, anchor: "east")

  let trazo = (paint: acento, thickness: 1pt)
  let flecha = (end: "stealth", fill: acento, scale: 0.8)
  hobby((0.8, 3.4), (2.2, 4.3), (3.8, 4.5), stroke: trazo, mark: flecha)
  hobby((1.0, 1.7), (2.6, 2.6), (4.4, 3.1), stroke: trazo, mark: flecha)
  hobby((1.8, 0.5), (3.4, 1.2), (5.2, 1.8), stroke: trazo, mark: flecha)
  circle((2.6, 2.6), radius: 0.09, fill: calido, stroke: none)
})
