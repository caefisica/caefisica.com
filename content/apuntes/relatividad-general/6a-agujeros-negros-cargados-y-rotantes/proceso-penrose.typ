#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.1cm, {
  import cetz.draw: *

  // Ecuatorial view: the ergosphere surrounds the horizon and touches it only
  // at the poles, so in this plane the horizon sits strictly inside.
  circle((0, 0), radius: (2.6, 2.2), fill: calido.transparentize(75%), stroke: (paint: calido, thickness: 0.9pt))
  circle((0, 0), radius: 1.3, fill: tinta.transparentize(80%), stroke: (paint: tinta, thickness: 1.2pt))

  let flecha(a, b, color) = line(a, b, stroke: (paint: color, thickness: 1.2pt), mark: (end: "stealth", fill: color))
  let corte = (1.2, 1.4)
  flecha((4.2, 3.0), corte, tinta)
  flecha(corte, (0.55, 1.1), acento)
  flecha(corte, (4.4, 0.4), calido)
  circle(corte, radius: 0.06, fill: tinta, stroke: none)

  content((2.9, 2.3), $P$, anchor: "south-east", padding: 0.1)
  content((0.85, 1.3), $P_1$, anchor: "south-east", padding: 0.1)
  content((3.4, 0.75), $P_2$, anchor: "north", padding: 0.1)

  content((0, 0), text(size: 10pt)[horizonte])
  line((-3.6, -2.2), (-1.9, -1.4), stroke: (paint: tenue, thickness: 0.6pt), mark: (end: "stealth", fill: tenue))
  content((-3.6, -2.2), text(size: 10pt)[ergosfera], anchor: "north", padding: 0.1)
  content((4.4, 0.4), text(size: 10pt)[partícula \ que escapa], anchor: "west", padding: 0.1)
})
