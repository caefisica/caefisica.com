#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.45cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Reissner-Nordstrom with GM = 1 and Q^2 = 3/4: r+ = 3/2, r- = 1/2.
  // Exterior tortoise coordinate: r* = r + (9/4) ln(r - r+) - (1/4) ln(r - r-).
  // Each exterior is a diamond of half-diagonal 1 in the lattice, centred at (+-1, 4k).
  let rstar(r) = r + 2.25 * calc.ln(r - 1.5) - 0.25 * calc.ln(r - 0.5)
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

  for (cx, cy) in ((1, 0), (-1, 0), (1, 4), (-1, 4)) {
    let sx = if cx > 0 { 1 } else { -1 }
    let pos(t, x) = {
      let (a, b) = pm(t, x)
      (cx + sx * a / p, cy + b / p)
    }
    for t in (-2, -0.7, 0, 0.7, 2) {
      line(..range(n + 1).map(i => pos(t, calc.tan(-p / 2 + eps + (p - 2 * eps) * i / n))), stroke: guia)
    }
    for rho in (1.7, 2.1, 3, 6) {
      line(..range(n + 1).map(i => pos(calc.tan(-p / 2 + eps + (p - 2 * eps) * i / n), rstar(rho))), stroke: guia)
    }
  }

  // Regions III (r < r-): triangles bounded by the timelike singularity.
  for sx in (1, -1) {
    line((sx, 1), (0, 2), (sx, 3), close: true, fill: acento.transparentize(85%), stroke: none)
  }
  // Regions II (r- < r < r+).
  for cy in (1, 3) {
    line((0, cy - 1), (1, cy), (0, cy + 1), (-1, cy), close: true, fill: acento.transparentize(92%), stroke: none)
  }

  // Exterior and horizon edges.
  for (cx, cy) in ((1, 0), (-1, 0), (1, 4), (-1, 4)) {
    line((cx - 1, cy), (cx, cy + 1), (cx + 1, cy), (cx, cy - 1), close: true, stroke: borde)
  }
  for cy in (1, 3) {
    line((0, cy - 1), (1, cy), (0, cy + 1), (-1, cy), close: true, stroke: borde)
  }
  for sx in (1, -1) {
    line((sx, 1), (0, 2), (sx, 3), stroke: borde)
    zigzag(line((sx, 1), (sx, 3)), amplitude: 0.07, segment-length: 0.15, stroke: (paint: tinta, thickness: 0.8pt))
  }

  // A timelike worldline crossing both horizons.
  hobby((0.85, -0.5), (0.5, 0.9), (0.35, 2.2), (0, 3.2), (-0.7, 4.3), stroke: (paint: calido, thickness: 1.1pt), mark: (end: "stealth", fill: calido))

  for (x, y) in ((1, 1), (-1, 1), (1, -1), (-1, -1), (1, 3), (-1, 3), (1, 5), (-1, 5), (2, 0), (-2, 0), (2, 4), (-2, 4)) {
    circle((x, y), radius: 0.045, fill: tinta, stroke: none)
  }
  content((1.1, -1.12), $i^-$, anchor: "north-west")
  content((1.1, 1.12), $i^+$, anchor: "south-west")
  content((2.1, 0), $i^0$, anchor: "west")
  content((-2.1, 0), $i^0$, anchor: "east")
  content((1.62, 0.62), angle: -45deg, $cal(I)^+$)
  content((1.62, -0.62), angle: 45deg, $cal(I)^-$)
  content((-1.62, 0.62), angle: 45deg, $cal(I)^+$)
  content((-1.62, -0.62), angle: -45deg, $cal(I)^-$)

  for sx in (1, -1) {
    etiqueta((sx * 0.5, 0.5), sx * 45deg, $r_+$)
    etiqueta((sx * 0.5, 1.5), -sx * 45deg, $r_-$)
    etiqueta((sx * 0.5, 2.5), sx * 45deg, $r_-$)
    etiqueta((sx * 0.5, 3.5), -sx * 45deg, $r_+$)
    content((sx * 1.28, 2), angle: 90deg, text(size: 10pt)[$r = 0$])
  }
  content((0, 1), text(size: 10pt)[II])
  content((0, 3), text(size: 10pt)[II])
  content((0.7, 2), text(size: 10pt)[III])
  content((-0.7, 2), text(size: 10pt)[III])
})
