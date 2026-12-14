#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 2.6cm, {
  import cetz.draw: *

  // Kerr with GM = 1 and a = 0.8, in Boyer-Lindquist coordinates cut along the axis:
  // x = sqrt(r^2 + a^2) sin(theta), z = r cos(theta).
  let a = 0.8
  let w = calc.sqrt(1 - a * a)
  let rmas = 1 + w
  let rmenos = 1 - w
  let n = 120
  let seccion(r) = range(n + 1).map(i => {
    let th = 2 * calc.pi * i / n
    (calc.sqrt(r * r + a * a) * calc.sin(th), r * calc.cos(th))
  })
  let ergo = range(n + 1).map(i => {
    let th = 2 * calc.pi * i / n
    let r = 1 + calc.sqrt(1 - a * a * calc.cos(th) * calc.cos(th))
    (calc.sqrt(r * r + a * a) * calc.sin(th), r * calc.cos(th))
  })
  let trazo = (paint: tinta, thickness: 0.9pt)

  line(..ergo, close: true, fill: calido.transparentize(70%), stroke: (paint: calido, thickness: 0.9pt))
  line(..seccion(rmas), close: true, fill: fondo, stroke: (paint: acento, thickness: 1pt))
  line(..seccion(rmenos), close: true, fill: acento.transparentize(75%), stroke: (paint: acento, thickness: 1pt, dash: "dashed"))
  line((-a, 0), (a, 0), stroke: (paint: tinta, thickness: 1.6pt))
  circle((-a, 0), radius: 0.025, fill: tinta, stroke: none)
  circle((a, 0), radius: 0.025, fill: tinta, stroke: none)
  line((0, -1.8), (0, 1.8), stroke: (paint: tenue, thickness: 0.5pt, dash: "dotted"))
  content((0, 1.8), $z$, anchor: "south", padding: 0.08)

  let nota(desde, hasta, cuerpo, anchor) = {
    line(desde, hasta, stroke: (paint: tenue, thickness: 0.6pt))
    content(hasta, text(size: 10pt, cuerpo), anchor: anchor, padding: 0.08)
  }
  nota((1.68, 1.08), (2.4, 1.5), [superficie \ estacionaria límite], "west")
  nota((1.466, -0.918), (2.4, -1.3), [horizonte externo $r_+$], "west")
  nota((-0.733, -0.229), (-2.4, -1.3), [horizonte interno $r_-$], "east")
  nota((-1.97, 0.0), (-2.4, 0.9), [ergosfera], "east")
  nota((0.4, 0.0), (0.4, -1.75), [singularidad anular $r = 0$], "north")
})
