#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.2cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Kruskal (X, T) with 2GM = 1, compressed by the arctangent of T - X and
  // T + X. Both singularities land on horizontal lines.
  let penrose(x, t) = {
    let u = calc.atan(t - x).rad()
    let v = calc.atan(t + x).rad()
    (v - u, v + u)
  }
  let p = calc.pi
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let borde = (paint: tinta, thickness: 1pt)
  let n = 120

  // Exterior: X = sqrt(r - 1) e^(r/2) cosh(tau), T = sqrt(r - 1) e^(r/2) sinh(tau).
  for s in (1, -1) {
    for rho in (1.2, 1.7, 2.6, 4.5) {
      let a = calc.sqrt(rho - 1) * calc.exp(rho / 2)
      let pts = range(n + 1).map(i => {
        let tau = -6 + 12 * i / n
        penrose(s * a * calc.cosh(tau), a * calc.sinh(tau))
      })
      line(..pts, stroke: guia)
    }
    for tau in (-1.6, -0.7, 0, 0.7, 1.6) {
      let pts = range(n + 1).map(i => {
        let rho = 1 + 0.0001 + 11 * calc.pow(i / n, 2)
        let a = calc.sqrt(rho - 1) * calc.exp(rho / 2)
        penrose(s * a * calc.cosh(tau), a * calc.sinh(tau))
      })
      line(..pts, stroke: guia)
    }
  }

  let h = p / 2
  line((0, 0), (-h, h), (h, h), close: true, fill: acento.transparentize(85%), stroke: none)
  line((0, 0), (-h, -h), (h, -h), close: true, fill: acento.transparentize(85%), stroke: none)
  line((-p, 0), (-h, h), (0, 0), (-h, -h), close: true, stroke: borde)
  line((p, 0), (h, h), (0, 0), (h, -h), close: true, stroke: borde)
  line((-h, h), (h, h), stroke: none)
  for s in (1, -1) {
    zigzag(line((-h, s * h), (h, s * h)), amplitude: 0.1, segment-length: 0.17, stroke: (paint: tinta, thickness: 0.8pt))
  }
  line((-h, h), (0, 0), (h, h), stroke: borde)
  line((-h, -h), (0, 0), (h, -h), stroke: borde)

  for (x, y) in ((h, h), (h, -h), (-h, h), (-h, -h), (p, 0), (-p, 0)) {
    circle((x, y), radius: 0.06, fill: tinta, stroke: none)
  }
  content((h + 0.12, h + 0.12), $i^+$, anchor: "south-west")
  content((-h - 0.12, h + 0.12), $i^+$, anchor: "south-east")
  content((h + 0.12, -h - 0.12), $i^-$, anchor: "north-west")
  content((-h - 0.12, -h - 0.12), $i^-$, anchor: "north-east")
  content((p + 0.12, 0), $i^0$, anchor: "west")
  content((-p - 0.12, 0), $i^0$, anchor: "east")
  content((3 * h / 2 + 0.3, h / 2 + 0.3), angle: -45deg, $cal(I)^+$)
  content((3 * h / 2 + 0.3, -h / 2 - 0.3), angle: 45deg, $cal(I)^-$)
  content((-3 * h / 2 - 0.3, h / 2 + 0.3), angle: 45deg, $cal(I)^+$)
  content((-3 * h / 2 - 0.3, -h / 2 - 0.3), angle: -45deg, $cal(I)^-$)
  content((h / 2 + 0.28, h / 2 - 0.28), angle: 45deg, box(fill: fondo, inset: 1pt, $cal(H)^+$))
  content((h / 2 + 0.28, -h / 2 + 0.28), angle: -45deg, box(fill: fondo, inset: 1pt, $cal(H)^-$))
  content((-h / 2 - 0.28, h / 2 - 0.28), angle: -45deg, box(fill: fondo, inset: 1pt, text(size: 10pt)[$r = 2 G M$]))
  content((0, h + 0.35), text(size: 10pt)[$r = 0$ \ $overline(U) + overline(V) = pi / 2$], anchor: "south")
  content((0, -h - 0.35), text(size: 10pt)[$overline(U) + overline(V) = -pi / 2$ \ $r = 0$], anchor: "north")
})
