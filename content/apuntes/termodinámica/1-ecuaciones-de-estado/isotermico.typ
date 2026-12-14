#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let p(v) = 6 / v
  let (va, vb) = (1.6, 4)
  let curva(a, b) = range(0, 41).map(i => {
    let v = a + (b - a) * i / 40
    (v, p(v))
  })

  // The work is the area under the isotherm from A to B.
  line((va, 0), ..curva(va, vb), (vb, 0), close: true, fill: acento.transparentize(75%), stroke: none)
  line(..curva(1, 6.5), stroke: (paint: acento, thickness: 1.2pt))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (7, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 6.6), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((7, -0.1), $V$, anchor: "north")
  content((-0.1, 6.6), $p$, anchor: "east")

  let guia = (paint: tenue, thickness: 0.5pt, dash: "dotted")
  for (v, nombre, volumen) in ((va, $A$, $V_A$), (vb, $B$, $V_B$)) {
    line((v, 0), (v, p(v)), stroke: guia)
    circle((v, p(v)), radius: 0.06, fill: tinta, stroke: none)
    content((v + 0.12, p(v) + 0.12), nombre, anchor: "south-west")
    content((v, -0.1), volumen, anchor: "north")
  }
  content(((va + vb) / 2, 0.8), $W_(A -> B)$)
  content((4.6, 2.6), $p = (n R T) / V$, anchor: "west")
})
