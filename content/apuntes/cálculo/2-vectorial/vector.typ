#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.5cm, {
  import cetz.draw: *
  import cetz.decorations: brace

  let angulo = 24deg
  let en(t) = (t * calc.cos(angulo), t * calc.sin(angulo))
  let (inicio, punta) = (en(1.4), en(5.6))

  // The line that holds the vector is its direction.
  line(en(0), en(7), stroke: (paint: calido, thickness: 0.8pt))
  line(inicio, punta, stroke: (paint: acento, thickness: 1.6pt), mark: (
    end: "stealth",
    fill: acento,
    scale: 1.3,
  ))
  circle(inicio, radius: 0.09, fill: acento, stroke: none)

  let normal = (-calc.sin(angulo), calc.cos(angulo))
  let sobre(t, d) = (en(t).at(0) + d * normal.at(0), en(t).at(1) + d * normal.at(1))
  brace(sobre(1.4, 0.2), sobre(5.6, 0.2), amplitude: 0.3, stroke: (
    paint: tinta,
    thickness: 0.5pt,
  ))
  content(sobre(3.5, 0.95), [Módulo], angle: angulo)

  let guia = (paint: tenue, thickness: 0.5pt)
  line(en(0.5), (rel: (-0.2, 0.9)), stroke: guia)
  content((rel: (0, 0.1)), [Dirección], anchor: "south")
  line(en(5.3), (rel: (0.45, -0.85)), stroke: guia)
  content((rel: (0, -0.1)), [Sentido], anchor: "north")
  line(inicio, (rel: (0.4, -1.3)), stroke: guia)
  content((rel: (0, -0.1)), [Punto de aplicación], anchor: "north")
})
