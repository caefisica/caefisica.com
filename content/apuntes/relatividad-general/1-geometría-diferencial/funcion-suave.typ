#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let hilo = (paint: tinta, thickness: 0.6pt)
  let flecha = (end: "stealth", fill: tinta, scale: 0.8)
  let relleno(color) = (fill: color.transparentize(70%), stroke: (paint: color, thickness: 0.9pt))

  // variedades M y N con un abierto marcado
  let variedad(c, color, nombre) = {
    let (x, y) = c
    catmull((x - 1.8, y + 0.1), (x - 0.9, y + 0.9), (x + 0.4, y + 0.7), (x + 1.8, y + 0.8), (x + 1.6, y - 0.4), (x + 0.2, y - 0.9), (x - 1.2, y - 0.5), close: true, tension: 0.5, stroke: (paint: tinta, thickness: 0.9pt))
    circle((x - 0.1, y), radius: (0.6, 0.4), ..relleno(color))
    content((x + 1.4, y + 1.05), nombre)
  }
  variedad((0, 5.6), acento, $cal(M)$)
  variedad((7.5, 5.6), calido, $cal(N)$)
  line((2.0, 5.6), (5.6, 5.6), stroke: hilo, mark: flecha)
  content((3.8, 5.8), $f$, anchor: "south")

  // cartas
  line((0, 4.3), (0, 2.5), stroke: hilo, mark: flecha)
  line((7.5, 4.3), (7.5, 2.5), stroke: hilo, mark: flecha)
  content((0.15, 3.4), $phi$, anchor: "west")
  content((7.65, 3.4), $psi$, anchor: "west")

  // espacios de coordenadas
  let plano(c, color, nombre) = {
    let (x, y) = c
    catmull((x - 1.0, y + 0.1), (x - 0.4, y + 0.7), (x + 0.6, y + 0.6), (x + 1.0, y), (x + 0.5, y - 0.6), (x - 0.5, y - 0.5), close: true, tension: 0.5, ..relleno(color))
    line((x - 1.6, y - 1.0), (x + 1.6, y - 1.0), stroke: hilo, mark: flecha)
    line((x - 1.6, y - 1.0), (x - 1.6, y + 1.0), stroke: hilo, mark: flecha)
    content((x - 1.7, y + 0.8), nombre, anchor: "east")
  }
  plano((0, 1.2), acento, $RR^m$)
  plano((7.5, 1.2), calido, $RR^n$)
  line((1.3, 1.2), (5.7, 1.2), stroke: hilo, mark: flecha)
  content((3.5, 1.4), $psi compose f compose phi^(-1)$, anchor: "south")
})
