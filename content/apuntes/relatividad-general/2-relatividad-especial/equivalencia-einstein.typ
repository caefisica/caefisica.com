#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Left: two bodies fall toward the centre of the Earth, so they approach each
// other. Right: in the freely falling frame only that tidal approach remains.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let grueso = (paint: tinta, thickness: 1pt)
  let flecha(a, b) = line(a, b, stroke: (paint: tinta, thickness: 0.8pt), mark: (end: "stealth", fill: tinta))

  circle((0, 0), radius: 2.2, fill: tenue.transparentize(75%), stroke: grueso)
  content((1.7, -2.2), [Tierra], anchor: "west")
  circle((0, 0), radius: 0.06, fill: tinta, stroke: none)

  rect((-1.4, 3.4), (1.4, 4.2), stroke: grueso)
  let radio = 2.2
  for lado in (-1, 1) {
    let cuerpo = (lado * 0.9, 3.8)
    let largo = calc.norm(..cuerpo)
    let u = (-cuerpo.at(0) / largo, -cuerpo.at(1) / largo)
    let punto(d) = (cuerpo.at(0) + d * u.at(0), cuerpo.at(1) + d * u.at(1))
    circle(cuerpo, radius: 0.12, fill: acento, stroke: none)
    flecha(punto(0.2), punto(0.9))
    line(punto(0.9), punto(largo - radio), stroke: (paint: tenue, thickness: 0.5pt))
  }

  rect((4.4, 3.4), (7.8, 4.2), stroke: grueso)
  circle((5.0, 3.8), radius: 0.12, fill: acento, stroke: none)
  circle((7.2, 3.8), radius: 0.12, fill: acento, stroke: none)
  flecha((5.2, 3.8), (5.9, 3.8))
  flecha((7.0, 3.8), (6.3, 3.8))
  content((6.1, 2.8), [Sistema en caída libre])
})
