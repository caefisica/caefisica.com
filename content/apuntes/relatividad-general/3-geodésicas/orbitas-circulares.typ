#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Circular orbits r_c±(L) = (L² ± √(L⁴ − 12 L²)) / 2 in units G M = 1, on a
// logarithmic radius axis.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, alto, dx) = (7.6, 4.6, 0.76)
  let y(r) = alto * (calc.log(r, base: 10) + 0.3) / 2.4
  let l0 = calc.sqrt(12)
  let ramas(signo) = range(0, 61).map(i => {
    let l = l0 + (10 - l0) * calc.pow(i / 60, 2)
    (l * dx, y((l * l + signo * calc.sqrt(calc.max(0, calc.pow(l, 4) - 12 * l * l))) / 2))
  })

  let guia = (paint: tenue, thickness: 0.5pt, dash: "dashed")
  line((l0 * dx, 0), (l0 * dx, alto), stroke: guia)
  for r in (6, 3) {
    line((0, y(r)), (ancho, y(r)), stroke: guia)
    content((1.0, y(r) + 0.05), text(fill: tenue, $#r G M$), anchor: "south-west")
  }
  content((l0 * dx - 0.1, alto - 0.05), $sqrt(12)$, anchor: "north-east")

  rect((0, 0), (ancho, alto), stroke: (paint: tinta, thickness: 0.8pt))
  for r in (1, 5, 10, 50, 100) {
    line((0, y(r)), (0.12, y(r)), stroke: 0.8pt)
    content((-0.1, y(r)), [#r], anchor: "east")
  }
  for l in range(0, 11, step: 2) {
    line((l * dx, 0), (l * dx, 0.12), stroke: 0.8pt)
    content((l * dx, -0.1), [#l], anchor: "north")
  }
  content((ancho / 2, -0.8), $L slash (G M)$, anchor: "north")
  content((-0.9, alto / 2), $r_(c,plus.minus) slash (G M)$, anchor: "east")

  line(..ramas(1), stroke: (paint: acento, thickness: 1.2pt))
  line(..ramas(-1), stroke: (paint: calido, thickness: 1.2pt))
  content((6.2, 4.0), text(fill: acento, $r_(c,+)$), anchor: "south-east")
  content((6.0, y(3.3) - 0.25), text(fill: calido, $r_(c,-)$), anchor: "north")
})
