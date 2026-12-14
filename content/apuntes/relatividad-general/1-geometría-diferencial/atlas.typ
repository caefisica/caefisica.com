#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let hilo = (paint: tinta, thickness: 0.6pt)
  let flecha = (end: "stealth", fill: tinta, scale: 0.8)
  let relleno(color) = (fill: color.transparentize(70%), stroke: (paint: color, thickness: 0.9pt))
  let lente = (fill: tenue.transparentize(45%), stroke: (paint: tenue, thickness: 0.7pt))

  // la variedad
  catmull((0, 6.3), (1.6, 8.1), (4.4, 7.6), (7.3, 8.2), (8.4, 6.8), (7.2, 5.3), (3.8, 5.0), (1.0, 5.4), close: true, tension: 0.5, stroke: (paint: tinta, thickness: 0.9pt))
  content((0.9, 7.2), $cal(M)$)

  // abiertos u_beta y u_alpha, con su intersección
  circle((3.5, 6.6), radius: (1.35, 0.95), ..relleno(calido))
  circle((5.1, 6.6), radius: (1.35, 0.95), ..relleno(acento))
  circle((4.3, 6.6), radius: (0.55, 0.88), ..lente)
  content((2.8, 6.6), text(fill: calido)[$u_beta$])
  content((5.8, 6.6), text(fill: acento)[$u_alpha$])

  // cartas
  let carta(c, color, lado) = {
    circle(c, radius: (1.3, 1.0), ..relleno(color))
    circle((c.at(0) + lado * 0.6, c.at(1)), radius: (0.5, 0.8), ..lente)
    line((c.at(0) - 1.6, c.at(1) - 1.35), (c.at(0) + 1.6, c.at(1) - 1.35), stroke: hilo, mark: flecha)
    line((c.at(0) - 1.6, c.at(1) - 1.35), (c.at(0) - 1.6, c.at(1) + 1.4), stroke: hilo, mark: flecha)
  }
  carta((2.0, 1.8), calido, 1)
  carta((6.6, 1.8), acento, -1)

  // cartas: de la variedad al plano
  hobby((3.0, 5.6), (2.0, 4.2), (2.0, 2.9), stroke: hilo, mark: flecha)
  hobby((5.3, 5.6), (6.5, 4.2), (6.6, 2.9), stroke: hilo, mark: flecha)
  content((1.6, 4.2), $phi_beta$, anchor: "east")
  content((6.9, 4.2), $phi_alpha$, anchor: "west")

  // función de transición
  hobby((2.6, 2.7), (4.3, 3.6), (6.0, 2.7), stroke: (paint: tinta, thickness: 0.6pt, dash: "dashed"), mark: flecha)
  content((4.3, 3.8), $phi_alpha compose phi_beta^(-1)$, anchor: "south")
})
