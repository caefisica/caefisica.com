#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Ingoing Eddington-Finkelstein (r, v), with 2GM as the unit of r and v.
  // Ingoing light is v = const. Outgoing light has dv/dr = 2/f, f = 1 - 1/r,
  // so the future cone is spanned by (-1, 0) and (f, 2).
  let escala = 3.4
  let v0 = 3.0
  let largo = 1.25
  for r in (0.4, 1, 2.2) {
    let f = 1 - 1 / r
    let x0 = escala * r
    let n = calc.sqrt(f * f + 4)
    let saliente = (largo * f / n, largo * 2 / n)
    let (a, b) = ((x0 - largo, v0), (x0 + saliente.at(0), v0 + saliente.at(1)))
    let (c, d) = ((x0 + largo, v0), (x0 - saliente.at(0), v0 - saliente.at(1)))
    let relleno = acento.transparentize(70%)
    let borde = (paint: acento, thickness: 0.8pt)
    line((x0, v0), a, b, close: true, fill: relleno, stroke: borde)
    line((x0, v0), c, d, close: true, fill: relleno, stroke: borde)
    circle((x0, v0), radius: 0.06, fill: tinta, stroke: none)
  }

  line((0, v0), (9.0, v0), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))
  content((9.0, v0), $v = "cte"$, anchor: "west", padding: 0.1)

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, -0.8), (0, 5.4), stroke: 1.2pt)
  line((escala, -0.8), (escala, 5.4), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((-0.4, -0.8), (8.2, -0.8), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((escala, 5.4), $v$, anchor: "south", padding: 0.1)
  content((8.2, -0.8), $r$, anchor: "west", padding: 0.1)
  content((0, -0.9), $r = 0$, anchor: "north")
  content((escala, -0.9), $r = 2 G M$, anchor: "north")
})
