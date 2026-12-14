#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Light cones of the Schwarzschild metric: dt/dr = ±1/(1 - 2GM/r), so the
  // half-width of a cone of height h is h (1 - 2GM/r). The horizon is at x = 2.
  let horizonte = 2
  let alto = 1.1
  let cono(r) = {
    let x = horizonte * r
    let w = alto * (1 - 1 / r)
    let y = 2.6
    let elipse(cy) = circle((x, cy), radius: (w, 0.12), fill: acento.transparentize(75%), stroke: (paint: acento, thickness: 0.7pt))
    line((x - w, y + alto), (x + w, y - alto), stroke: (paint: acento, thickness: 0.8pt))
    line((x + w, y + alto), (x - w, y - alto), stroke: (paint: acento, thickness: 0.8pt))
    elipse(y + alto)
    elipse(y - alto)
  }
  for r in (1.35, 2, 3.2) { cono(r) }

  line((horizonte, 0), (horizonte, 5.2), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (8, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.2), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((8, -0.1), $r$, anchor: "north")
  content((-0.1, 5.2), $t$, anchor: "east")
  content((horizonte, -0.1), $2 G M$, anchor: "north")
})
