#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (a, b) = ((1.4, 4.4), (5, 0.9))
  let flecha(color) = (end: "stealth", fill: color, scale: 1.1)

  // The irreversible leg is not a sequence of equilibrium states, so it is
  // drawn dashed: it has no well-defined p and V along the way.
  bezier(a, b, (4.6, 4.4), (5.2, 2.2), stroke: (paint: calido, thickness: 1.2pt, dash: "dashed"), mark: flecha(calido))
  bezier(b, a, (1.4, 0.7), (0.9, 2.4), stroke: (paint: acento, thickness: 1.2pt), mark: flecha(acento))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (6.4, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.2), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((6.4, -0.1), $V$, anchor: "north")
  content((-0.1, 5.2), $p$, anchor: "east")

  for (punto, nombre, desvio, lado) in ((a, $A$, (-0.15, 0.1), "south-east"), (b, $B$, (0.15, -0.1), "north-west")) {
    circle(punto, radius: 0.06, fill: tinta, stroke: none)
    content((rel: desvio, to: punto), nombre, anchor: lado)
  }
  content((4.9, 3.9), text(fill: calido)[irreversible], anchor: "west")
  content((1.7, 2.3), text(fill: acento)[reversible], anchor: "west")
})
