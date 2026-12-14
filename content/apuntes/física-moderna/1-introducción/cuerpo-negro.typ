#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// A ray that enters the hole reflects off the inner wall, each chord turning
// by the same angle, and almost never finds the hole again: the cavity
// absorbs it.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (pared, interior, orificio) = (2.6, 2.1, 0.22)
  circle((0, 0), radius: pared, fill: tinta.transparentize(15%), stroke: none)
  circle((0, 0), radius: interior, fill: fondo, stroke: none)
  rect((interior - 0.1, -orificio), (pared + 0.1, orificio), fill: fondo, stroke: none)

  let en(grados) = (interior * calc.cos(grados * 1deg), interior * calc.sin(grados * 1deg))
  let paso = 143
  let rebotes = range(0, 7).map(i => en(i * paso))
  // The incoming ray runs along the first chord, extended out through the hole.
  let (x0, y0) = en(0)
  let (x1, y1) = en(paso)
  let entrada = (x0 - 0.55 * (x1 - x0), y0 - 0.55 * (y1 - y0))
  let rayo = (paint: calido, thickness: 0.8pt)
  line(entrada, ..rebotes, stroke: rayo)
  line(entrada, (x0 - 0.3 * (x1 - x0), y0 - 0.3 * (y1 - y0)), stroke: rayo, mark: (end: "stealth", fill: calido))

  let guia = (paint: tenue, thickness: 0.5pt)
  line((pared + 0.05, -0.35), (pared + 0.9, -1.1), stroke: guia)
  content((rel: (0.1, 0)), [orificio], anchor: "west")
  line((-1.8, -1.95), (-2.6, -2.7), stroke: guia)
  content((rel: (-0.1, 0)), [pared], anchor: "east")
})
