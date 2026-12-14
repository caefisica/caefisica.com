#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // In r* the cones have constant aperture: dt/dr* = ±1.
  let w = 0.9
  let y = 2.6
  for x in (2.2, 5.4) {
    let elipse(cy) = circle((x, cy), radius: (w, 0.14), fill: acento.transparentize(75%), stroke: (paint: acento, thickness: 0.7pt))
    line((x - w, y + w), (x + w, y - w), stroke: (paint: acento, thickness: 0.8pt))
    line((x + w, y + w), (x - w, y - w), stroke: (paint: acento, thickness: 0.8pt))
    elipse(y + w)
    elipse(y - w)
  }

  let eje = (paint: tinta, thickness: 0.6pt)
  line((-0.5, 0), (7.6, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((3.8, -0.4), (3.8, 5.0), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((7.6, -0.1), $r^*$, anchor: "north")
  content((3.7, 5.0), $t$, anchor: "east")

  line((1.4, -0.8), (-0.5, -0.8), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((1.55, -0.8), $r = 2 G M$, anchor: "west")
  content((1.55, -1.4), $r^* = -infinity$, anchor: "west")
})
