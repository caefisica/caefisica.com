#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.1cm, {
  import cetz.draw: *

  // Compactification of Minkowski 1+1: u = atan(t - x), v = atan(t + x),
  // drawn at (v - u, v + u). Light still moves at 45 degrees.
  let pm(t, x) = {
    let u = calc.atan(t - x).rad()
    let v = calc.atan(t + x).rad()
    (v - u, v + u)
  }
  let p = calc.pi
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")
  let n = 100
  let eps = 0.0005

  for t in (-3, -1.2, -0.4, 0, 0.4, 1.2, 3) {
    let pts = range(n + 1).map(i => {
      let s = -p / 2 + eps + (p - 2 * eps) * i / n
      pm(t, calc.tan(s))
    })
    line(..pts, stroke: guia)
  }
  for x in (-3, -1.2, -0.4, 0.4, 1.2, 3) {
    let pts = range(n + 1).map(i => {
      let s = -p / 2 + eps + (p - 2 * eps) * i / n
      pm(calc.tan(s), x)
    })
    line(..pts, stroke: guia)
  }

  line((-p, 0), (0, p), (p, 0), (0, -p), close: true, stroke: (paint: tinta, thickness: 1pt))
  for (x, y) in ((0, p), (0, -p), (p, 0), (-p, 0)) {
    circle((x, y), radius: 0.06, fill: tinta, stroke: none)
  }

  content((0, p), $i^+$, anchor: "south", padding: 0.12)
  content((0, -p), $i^-$, anchor: "north", padding: 0.12)
  content((p, 0), $i^0$, anchor: "west", padding: 0.12)
  content((-p, 0), $i^0$, anchor: "east", padding: 0.12)
  content((p / 2 + 0.3, p / 2 + 0.3), angle: -45deg, $cal(I)^+$)
  content((-p / 2 - 0.3, p / 2 + 0.3), angle: 45deg, $cal(I)^+$)
  content((p / 2 + 0.3, -p / 2 - 0.3), angle: 45deg, $cal(I)^-$)
  content((-p / 2 - 0.3, -p / 2 - 0.3), angle: -45deg, $cal(I)^-$)
})
