#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // The two families of null geodesics through one event: v = const
  // (ingoing, r^-) and the outgoing one (r^+).
  let w = 1.5
  let h = 3
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  for cy in (0, 2 * h) {
    circle((0, cy), radius: (w, 0.25), stroke: guia)
  }
  line((-w, 0), (w, 2 * h), stroke: (paint: calido, thickness: 1.2pt), mark: (end: "stealth", fill: calido, scale: 1.1))
  line((w, 0), (-w, 2 * h), stroke: (paint: acento, thickness: 1.2pt), mark: (end: "stealth", fill: acento, scale: 1.1))
  content((w + 0.15, 2 * h + 0.1), text(fill: calido)[$r^+$], anchor: "south-west")
  content((-w - 0.15, 2 * h + 0.1), text(fill: acento)[$r^-$], anchor: "south-east")
})
