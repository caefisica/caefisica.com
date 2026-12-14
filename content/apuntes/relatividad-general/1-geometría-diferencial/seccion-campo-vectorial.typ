#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let flecha = (end: "stealth", fill: tinta, scale: 0.9)
  let trazo = (paint: tinta, thickness: 0.7pt)

  content((0, 2.4), $T cal(M)$)
  content((0, 0), $cal(M)$)
  line((0, 1.8), (0, 0.6), stroke: trazo, mark: flecha)
  content((0.15, 1.2), $pi$, anchor: "west")
  hobby((-0.5, 0.2), (-1.3, 1.2), (-0.6, 2.3), stroke: trazo, mark: flecha)
  content((-1.45, 1.2), $X$, anchor: "east")
})
