#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (na, nb) = (5, 3)
  let paso = 0.8
  let alto(n) = (n - 1) * paso
  let pa(i) = (0, alto(na) / 2 - i * paso)
  let pb(j) = (3.2, alto(nb) / 2 - j * paso)

  circle((0, 0), radius: (0.75, alto(na) / 2 + 0.7), stroke: (paint: tenue, thickness: 0.9pt))
  circle((3.2, 0), radius: (0.75, alto(nb) / 2 + 0.7), stroke: (paint: tenue, thickness: 0.9pt))
  content((0, alto(na) / 2 + 1.05), $X$, anchor: "south")
  content((3.2, alto(nb) / 2 + 1.05), $Y$, anchor: "south")

  for (i, j) in ((0, 2), (1, 0), (2, 1), (3, 0), (4, 2)) {
    let (p, q) = (pa(i), pb(j))
    let d = (q.at(0) - p.at(0), q.at(1) - p.at(1))
    let l = calc.sqrt(d.at(0) * d.at(0) + d.at(1) * d.at(1))
    let u = (d.at(0) / l, d.at(1) / l)
    line(
      (p.at(0) + 0.12 * u.at(0), p.at(1) + 0.12 * u.at(1)),
      (q.at(0) - 0.14 * u.at(0), q.at(1) - 0.14 * u.at(1)),
      stroke: (paint: acento, thickness: 0.8pt),
      mark: (end: "stealth", fill: acento, scale: 0.8),
    )
  }
  for i in range(na) { circle(pa(i), radius: 0.07, fill: tinta, stroke: none) }
  for j in range(nb) { circle(pb(j), radius: 0.07, fill: tinta, stroke: none) }
})
