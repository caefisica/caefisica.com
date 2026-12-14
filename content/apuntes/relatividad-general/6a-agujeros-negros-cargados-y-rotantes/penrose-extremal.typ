#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 2.4cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Extremal Reissner-Nordstrom, Q = GM = 1, horizon at r = 1.
  // Exterior (r > 1): r* = r + 2 ln(r - 1) - 1 / (r - 1), a full diamond.
  // Interior (r < 1): r* = r + 2 ln(1 - r) + 1 / (1 - r) - 1, which is 0 at r = 0 and grows
  // without bound toward the horizon, so the interior is a triangle with the wall at x = 0.
  let rext(r) = r + 2 * calc.ln(r - 1) - 1 / (r - 1)
  let rint(r) = r + 2 * calc.ln(1 - r) + 1 / (1 - r) - 1
  let pm(t, x) = {
    let u = calc.atan(t - x).rad()
    let v = calc.atan(t + x).rad()
    (v - u, v + u)
  }
  let p = calc.pi
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let borde = (paint: tinta, thickness: 1pt)
  let n = 100
  let eps = 0.0005
  let etiqueta(at, angle, body) = content(at, angle: angle, box(fill: fondo, inset: 1.5pt, text(size: 10pt, body)))
  let sweep(i) = -p / 2 + eps + (p - 2 * eps) * i / n

  for cy in (0, 2) {
    let pos(t, x) = {
      let (a, b) = pm(t, x)
      (1 + a / p, cy + b / p)
    }
    for t in (-2, -0.7, 0, 0.7, 2) {
      line(..range(n + 1).map(i => pos(t, calc.tan(sweep(i)))), stroke: guia)
    }
    for rho in (1.25, 1.6, 2, 3, 5) {
      line(..range(n + 1).map(i => pos(calc.tan(sweep(i)), rext(rho))), stroke: guia)
    }
  }
  // Interior triangle between the exteriors, centred at (0, 1).
  let tri(t, x) = {
    let (a, b) = pm(t, x)
    (a / p, 1 + b / p)
  }
  for t in (-2, -0.7, 0, 0.7, 2) {
    line(..range(n + 1).map(i => tri(t, calc.tan((p / 2 - eps) * i / n))), stroke: guia)
  }
  for rho in (0.3, 0.6, 0.8, 0.9) {
    line(..range(n + 1).map(i => tri(calc.tan(sweep(i)), rint(rho))), stroke: guia)
  }

  line((0, 0), (1, 1), (0, 2), close: true, fill: acento.transparentize(88%), stroke: none)
  for cy in (0, 2) {
    line((0, cy), (1, cy + 1), (2, cy), (1, cy - 1), close: true, stroke: borde)
  }
  line((0, 0), (1, 1), (0, 2), stroke: borde)
  zigzag(line((0, 0), (0, 2)), amplitude: 0.045, segment-length: 0.1, stroke: (paint: tinta, thickness: 0.8pt))

  for (x, y) in ((0, 0), (0, 2), (1, 1), (1, -1), (1, 3), (2, 0), (2, 2)) {
    circle((x, y), radius: 0.03, fill: tinta, stroke: none)
  }
  content((1.04, -1.05), $i^-$, anchor: "north-west")
  content((1.06, 1.04), $i^+$, anchor: "west")
  content((1.04, 3.05), $i^+$, anchor: "south-west")
  content((2.05, 0), $i^0$, anchor: "west")
  content((2.05, 2), $i^0$, anchor: "west")
  content((1.62, 0.62), angle: -45deg, $cal(I)^+$)
  content((1.62, -0.62), angle: 45deg, $cal(I)^-$)
  content((1.62, 2.62), angle: -45deg, $cal(I)^+$)
  content((1.62, 1.38), angle: 45deg, $cal(I)^-$)
  etiqueta((0.5, 0.5), 45deg, $r = G M$)
  etiqueta((0.5, 1.5), -45deg, $r = G M$)
  etiqueta((0.5, 2.5), 45deg, $r = G M$)
  content((-0.08, 1), angle: 90deg, text(size: 10pt)[$r = 0$], anchor: "south")
})
