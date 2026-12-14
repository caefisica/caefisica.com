#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The cone is drawn in perspective: its two ellipses are the sections at
// ±t, and the vectors start at the event p.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto, fondo-elipse) = (2.2, 2.4, 0.6)
  let fino = (paint: tinta, thickness: 0.8pt)
  let relleno = acento.transparentize(88%)
  circle((0, alto), radius: (ancho, fondo-elipse), fill: relleno, stroke: fino)
  circle((0, -alto), radius: (ancho, fondo-elipse), fill: relleno, stroke: fino)
  line((-ancho, alto), (ancho, -alto), stroke: fino)
  line((ancho, alto), (-ancho, -alto), stroke: fino)
  circle((0, 0), radius: 0.06, fill: tinta, stroke: none)
  content((-0.3, 0), $p$, anchor: "east")

  let vector(fin, nombre, ancla, desplazo) = {
    line((0, 0), fin, stroke: (paint: calido, thickness: 1pt), mark: (end: "stealth", fill: calido))
    content((rel: desplazo, to: fin), text(fill: calido, nombre), anchor: ancla)
  }
  vector((-0.7, 2.1), [tipo tiempo], "south-west", (0.2, 0.15))
  vector((1.3, 1.4), [nulo], "west", (0.15, 0))
  vector((2.9, 0.5), [tipo espacio], "west", (0.1, 0))
})
