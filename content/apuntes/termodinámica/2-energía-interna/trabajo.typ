#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Any quasistatic path from V₀ to V: the work is the area under p(V).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p(v) = 3.2 + 1.1 * calc.sin(v * 1.15rad)
  let (v0, v1) = (1.2, 5.6)
  let curva = range(0, 61).map(i => {
    let v = v0 + (v1 - v0) * i / 60
    (v, p(v))
  })

  line((v0, 0), ..curva, (v1, 0), close: true, fill: acento.transparentize(75%), stroke: none)
  line(..curva, stroke: (paint: acento, thickness: 1.2pt), mark: (end: "stealth", fill: acento))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (6.6, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.4), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((6.6, -0.1), $V$, anchor: "north")
  content((-0.1, 5.4), $p$, anchor: "east")

  let guia = (paint: tenue, thickness: 0.5pt, dash: "dotted")
  for (v, nombre) in ((v0, $V_0$), (v1, $V$)) {
    line((v, 0), (v, p(v)), stroke: guia)
    content((v, -0.1), nombre, anchor: "north")
  }
  content(((v0 + v1) / 2, 1.2), $W = integral_(V_0)^V p dif V$)
})
