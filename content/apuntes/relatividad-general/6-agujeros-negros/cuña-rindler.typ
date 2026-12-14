#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Rindler wedge X > |T|. rho = const are hyperbolas X^2 - T^2 = rho^2,
  // t = const are rays T = X tanh(tau).
  let L = 4.0
  let diag = (paint: tinta, thickness: 1pt)
  line((-L, -L), (L, L), stroke: diag)
  line((-L, L), (L, -L), stroke: diag)
  line((-L, 0), (L, 0), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))
  line((0, -L), (0, L), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))
  content((L, 0), $X$, anchor: "west", padding: 0.1)
  content((0, L), $T$, anchor: "south", padding: 0.1)

  for rho in (0.8, 1.5, 2.2, 2.9) {
    let pts = ()
    for i in range(-40, 41) {
      let T = i / 40 * L
      let X = calc.sqrt(rho * rho + T * T)
      if X <= L and calc.abs(T) <= L { pts.push((X, T)) }
    }
    line(..pts, stroke: (paint: calido, thickness: 0.9pt))
  }
  for tau in (-1.2, -0.6, -0.25, 0, 0.25, 0.6, 1.2) {
    let k = calc.tanh(tau)
    line((0, 0), (L, L * k), stroke: (paint: acento, thickness: 0.9pt))
  }

  content((L * 0.62, L * 0.62 + 0.35), angle: 45deg, text(size: 10pt)[$t = +infinity$], anchor: "south")
  content((L * 0.62, -L * 0.62 - 0.35), angle: -45deg, text(size: 10pt)[$t = -infinity$], anchor: "north")
  content((-L * 0.55, L * 0.55 + 0.3), angle: -45deg, text(size: 10pt)[$rho = 0$ ($r = 2 G M$)], anchor: "south")
  content((L + 0.2, 1.4), text(fill: acento, size: 10pt)[$t = "cte"$], anchor: "west")
  content((L + 0.2, -1.4), text(fill: calido, size: 10pt)[$rho = "cte"$], anchor: "west")
})
