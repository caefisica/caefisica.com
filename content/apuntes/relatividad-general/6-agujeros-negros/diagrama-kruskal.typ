#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.25cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Kruskal-Szekeres (X, T) with 2GM = 1. Exterior: X^2 - T^2 = (r - 1) e^r,
  // T / X = tanh(tau). The singularity r = 0 is T^2 - X^2 = 1.
  let side = 2.9
  let trace(f, a, b, n: 120) = range(n + 1).map(i => f(a + (b - a) * i / n))
  let etiqueta(at, body, angle: 0deg) = content(at, angle: angle, box(fill: fondo, inset: 2pt, body))

  line((-side - 0.3, 0), (side + 0.4, 0), stroke: (paint: tenue, thickness: 0.5pt), mark: (end: "stealth", fill: tenue))
  line((0, -side - 0.3), (0, side + 0.4), stroke: (paint: tenue, thickness: 0.5pt), mark: (end: "stealth", fill: tenue))
  content((side + 0.4, 0), $X$, anchor: "west", padding: 0.08)
  content((0, side + 0.4), $T$, anchor: "south", padding: 0.08)

  for tau in (-1.2, -0.6, -0.25, 0.25, 0.6, 1.2) {
    let k = calc.tanh(tau)
    line((-side, -side * k), (side, side * k), stroke: (paint: acento, thickness: 0.8pt))
  }
  for rho in (1.15, 1.5, 1.8) {
    let c = calc.sqrt((rho - 1) * calc.exp(rho))
    for s in (1, -1) {
      let pts = trace(T => (s * calc.sqrt(c * c + T * T), T), -side, side).filter(p => calc.abs(p.at(0)) <= side)
      line(..pts, stroke: (paint: calido, thickness: 0.8pt))
    }
  }

  for s in (1, -1) {
    line((-side, -s * side), (side, s * side), stroke: (paint: tinta, thickness: 1.4pt))
    let reach = calc.sqrt(side * side - 1)
    zigzag(
      line(..trace(x => (x, s * calc.sqrt(1 + x * x)), -reach, reach)),
      amplitude: 0.09,
      segment-length: 0.16,
      stroke: (paint: tinta, thickness: 0.8pt),
    )
  }

  etiqueta((1.9, 0.0), text(size: 11pt)[I])
  etiqueta((0, 1.25), text(size: 11pt)[II])
  etiqueta((0, -1.25), text(size: 11pt)[III])
  etiqueta((-1.9, 0.0), text(size: 11pt)[IV])
  content((-side, side), $U$, anchor: "south-east", padding: 0.08)
  content((side, side), $V$, anchor: "south-west", padding: 0.08)
  etiqueta((-1.7, 1.7), angle: -45deg, text(size: 10pt)[$r = 2 G M$])
  etiqueta((1.7, 1.7), angle: 45deg, text(size: 10pt)[$t = +infinity$])
  etiqueta((1.7, -1.7), angle: -45deg, text(size: 10pt)[$t = -infinity$])
  etiqueta((0, 1.9), text(size: 10pt)[$r = 0$])
  content((side + 0.1, 1.0), text(fill: acento, size: 10pt)[$t = "cte"$], anchor: "west")
  content((side + 0.1, -1.0), text(fill: calido, size: 10pt)[$r = "cte"$], anchor: "west")
})
