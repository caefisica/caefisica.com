#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.35cm, {
  import cetz.draw: *

  // Minkowski 3+1 in the half plane r >= 0: u = atan(t - r), v = atan(t + r),
  // drawn at (v - u, v + u).
  let pm(t, r) = {
    let u = calc.atan(t - r).rad()
    let v = calc.atan(t + r).rad()
    (v - u, v + u)
  }
  let p = calc.pi
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let n = 100
  let eps = 0.0005

  for t in (-3, -1.2, -0.4, 0, 0.4, 1.2, 3) {
    let pts = range(n + 1).map(i => pm(t, calc.tan((p / 2 - eps) * i / n)))
    line(..pts, stroke: guia)
  }
  for r in (0.4, 1.2, 3) {
    let pts = range(n + 1).map(i => {
      let s = -p / 2 + eps + (p - 2 * eps) * i / n
      pm(calc.tan(s), r)
    })
    line(..pts, stroke: guia)
  }

  line((0, -p), (p, 0), (0, p), stroke: (paint: tinta, thickness: 1pt))
  line((0, -p), (0, p), stroke: (paint: tinta, thickness: 1pt))

  // A light ray comes in from past null infinity, crosses r = 0 and leaves.
  line((1.2, -1.94), (0, -0.74), (1.94, 1.2), stroke: (paint: acento, thickness: 1.2pt), mark: (end: "stealth", fill: acento))

  for (x, y) in ((0, p), (0, -p), (p, 0)) {
    circle((x, y), radius: 0.06, fill: tinta, stroke: none)
  }
  content((0, p), $i^+$, anchor: "south", padding: 0.12)
  content((0, -p), $i^-$, anchor: "north", padding: 0.12)
  content((p, 0), $i^0$, anchor: "west", padding: 0.12)
  content((p / 2 + 0.3, p / 2 + 0.3), angle: -45deg, $cal(I)^+$)
  content((p / 2 + 0.3, -p / 2 - 0.3), angle: 45deg, $cal(I)^-$)
  content((0, 0), box(fill: fondo, inset: 2pt, $r = 0$), angle: 90deg)
})
