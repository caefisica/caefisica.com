#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (r, e) = (2, 0.45)
  let (abajo, interfase, arriba) = (0, 2.2, 5)
  let borde = (paint: tinta, thickness: 0.8pt)

  // The liquid fills the cylinder up to the interface.
  merge-path(close: true, fill: acento.transparentize(75%), stroke: none, {
    arc((r, abajo), start: 0deg, stop: -180deg, radius: (r, e))
    line((-r, abajo), (-r, interfase))
    arc((-r, interfase), start: 180deg, stop: 360deg, radius: (r, e))
  })
  circle((0, interfase), radius: (r, e), stroke: (paint: acento, thickness: 0.8pt))

  // Vapor molecules sit far apart above the interface.
  let puntos = (
    (-1.3, 3.2), (-0.6, 3.9), (0.2, 3.3), (1.1, 4.1), (1.5, 3.0), (-1.6, 4.3),
    (0.6, 4.6), (-0.2, 4.5), (-1.0, 2.8), (0.9, 3.5), (0.1, 2.8), (-0.7, 3.4),
  )
  for punto in puntos { circle(punto, radius: 0.06, fill: tinta, stroke: none) }

  line((-r, abajo), (-r, arriba), stroke: borde)
  line((r, abajo), (r, arriba), stroke: borde)
  circle((0, arriba), radius: (r, e), stroke: borde)
  arc((r, abajo), start: 0deg, stop: -180deg, radius: (r, e), stroke: borde)
  arc((r, abajo), start: 0deg, stop: 180deg, radius: (r, e), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))

  let guia = (paint: tenue, thickness: 0.5pt)
  for (y, nombre) in ((3.9, [vapor]), (interfase, [interfase]), (1.0, [líquido])) {
    line((r + 0.3, y), (r + 1.2, y), stroke: guia)
    content((r + 1.35, y), nombre, anchor: "west")
  }
})
