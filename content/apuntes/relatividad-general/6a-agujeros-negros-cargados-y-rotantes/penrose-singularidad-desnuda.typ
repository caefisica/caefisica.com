#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Reissner-Nordstrom with Q^2 = 2 (GM)^2 has no horizon: f = (r^2 - 2r + 2) / r^2 > 0.
  // Tortoise coordinate with r*(0) = 0: r* = r + ln(r^2 - 2r + 2) - ln 2.
  let rstar(r) = r + calc.ln(r * r - 2 * r + 2) - calc.ln(2)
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
    line(..range(n + 1).map(i => pm(t, calc.tan((p / 2 - eps) * i / n))), stroke: guia)
  }
  let curva(rho) = range(n + 1).map(i => {
    let s = -p / 2 + eps + (p - 2 * eps) * i / n
    pm(calc.tan(s), rstar(rho))
  })
  for rho in (0.5, 1, 4, 10) {
    line(..curva(rho), stroke: (paint: tenue, thickness: 0.6pt))
  }
  line(..curva(2), stroke: (paint: acento, thickness: 1.2pt))
  content((0.75, -0.2), box(fill: fondo, inset: 2pt, text(fill: acento, size: 10pt)[trayectoria \ tipo tiempo]))

  line((0, -p), (p, 0), (0, p), stroke: (paint: tinta, thickness: 1pt))
  zigzag(line((0, -p), (0, p)), amplitude: 0.08, segment-length: 0.16, stroke: (paint: tinta, thickness: 0.8pt))

  for (x, y) in ((0, p), (0, -p), (p, 0)) {
    circle((x, y), radius: 0.06, fill: tinta, stroke: none)
  }
  content((0, p), $i^+$, anchor: "south", padding: 0.12)
  content((0, -p), $i^-$, anchor: "north", padding: 0.12)
  content((p, 0), $i^0$, anchor: "west", padding: 0.12)
  content((p / 2 + 0.3, p / 2 + 0.3), angle: -45deg, $cal(I)^+$)
  content((p / 2 + 0.3, -p / 2 - 0.3), angle: 45deg, $cal(I)^-$)
  content((-0.3, 0), angle: 90deg, $r = 0$)
})
