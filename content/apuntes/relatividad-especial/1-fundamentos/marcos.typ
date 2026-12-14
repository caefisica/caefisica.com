#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// S′ moves at V along x. The object rests in S at distance x from its origin
// and x′ from the origin of S′.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let objeto = 7
  let marco(origen, color, nombre) = {
    let ancho = (paint: color, thickness: 0.9pt)
    let punta = (end: "stealth", fill: color)
    line(origen, (rel: (0, 2.6)), stroke: ancho, mark: punta)
    content((rel: (-0.1, 0)), nombre, anchor: "east")
    line(origen, (rel: (3.8, 0), to: origen), stroke: ancho, mark: punta)
  }
  marco((0, 0), acento, text(fill: acento, $S$))
  marco((1.6, 1.8), calido, text(fill: calido, $S'$))
  line((1.6, 3.7), (rel: (1.3, 0)), stroke: (paint: calido, thickness: 0.9pt), mark: (end: "stealth", fill: calido))
  content((rel: (0.1, 0)), text(fill: calido, $V$), anchor: "west")

  line((objeto, -1.1), (objeto, 4.6), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))
  circle((objeto, 0), radius: 0.16, fill: tinta, stroke: none)

  let cota(y, desde, color, nombre) = {
    line((desde, y), (objeto, y), stroke: (paint: color, thickness: 0.6pt, dash: "dashed"), mark: (start: "|", end: "|", scale: 0.6))
    content(((desde + objeto) / 2, y - 0.1), text(fill: color, nombre), anchor: "north")
  }
  cota(-0.5, 0, acento, $x$)
  cota(1.3, 1.6, calido, $x'$)
})
