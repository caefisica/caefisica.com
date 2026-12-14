#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Spherical collapse drawn as a perspective sketch. Each sphere S^2 is an ellipse.
  let R = 1.3
  let tenue-fino = (paint: tenue, thickness: 0.6pt)
  let dashed = (paint: tenue, thickness: 0.7pt, dash: "dashed")
  let etiqueta(at, body, angle: 0deg) = content(at, angle: angle, box(fill: fondo, inset: 2pt, text(size: 10pt, body)))

  // Cauchy surface C^3.
  line((-3.6, -0.7), (3.1, -0.7), (3.6, 0.5), (-3.1, 0.5), close: true, fill: tenue.transparentize(88%), stroke: tenue-fino)
  content((-2.5, -0.1), $C^3$)

  // Matter cone from the base of the star to the trapped surface S^2.
  line((-1.9, -0.1), (-R, 2.65), stroke: (paint: tinta, thickness: 0.9pt))
  line((1.9, -0.1), (R, 2.65), stroke: (paint: tinta, thickness: 0.9pt))
  circle((0, -0.1), radius: (1.9, 0.3), stroke: (paint: tinta, thickness: 0.9pt))
  etiqueta((0, 1.1), [materia])

  // Cylinder r = 2m.
  line((-R, 0.1), (-R, 2.65), stroke: dashed)
  line((R, 0.1), (R, 2.65), stroke: dashed)
  line((-R, 2.65), (-R, 6.0), stroke: dashed)
  line((R, 2.65), (R, 6.0), stroke: dashed)
  circle((0, 6.0), radius: (R, 0.25), stroke: dashed)
  let semi(a, b) = range(0, 41).map(i => {
    let th = a + (b - a) * i / 40
    (R * calc.cos(th), 2.65 + 0.25 * calc.sin(th))
  })
  line(..semi(calc.pi, 2 * calc.pi), stroke: (paint: tinta, thickness: 1.4pt))
  line(..semi(0, calc.pi), stroke: dashed)

  // Region F^4 above S^2, bounded by B^3, and the singularity.
  hobby((-R, 2.65), (-1.0, 3.5), (0, 4.15), (1.0, 3.5), (R, 2.65), fill: acento.transparentize(70%), stroke: (paint: acento, thickness: 0.9pt))
  line((0, 4.15), (0, 6.0), stroke: (paint: tinta, thickness: 2pt))
  content((-0.35, 5.1), angle: 90deg, text(size: 10pt)[singularidad], anchor: "south")
  content((0, 3.3), $F^4$)
  line((2.1, 2.95), (1.2, 2.95), stroke: (paint: tenue, thickness: 0.6pt), mark: (end: "stealth", fill: tenue))
  content((2.1, 2.95), $B^3$, anchor: "west", padding: 0.08)
  content((1.6, 2.2), text(size: 10pt)[$S^2 (= T^2)$], anchor: "west")

  // Null lines v = const, which reach the cylinder.
  for y0 in (2.0, 2.9, 3.7) {
    line((-3.4, y0), (-R, y0 + 3.4 - R), stroke: (paint: acento, thickness: 0.7pt))
  }
  for y0 in (2.3, 3.2, 4.0) {
    line((3.4, y0), (R, y0 + 3.4 - R), stroke: (paint: acento, thickness: 0.7pt))
  }
  etiqueta((-3.0, 2.4), $v = "cte"$, angle: 45deg)
  etiqueta((3.0, 4.4), $v = "cte"$, angle: -45deg)

  // Outside observer.
  hobby((-3.2, 0.8), (-3.1, 2.5), (-3.2, 4.2), (-3.5, 5.9), stroke: (paint: calido, thickness: 1.1pt), mark: (end: "stealth", fill: calido))
  content((-3.5, 6.1), text(size: 10pt)[observador \ externo], anchor: "south")
  content((-2.3, 1.3), $M^4_+$)

  line((4.2, 3.6), (4.2, 5.0), stroke: tenue-fino, mark: (end: "stealth", fill: tenue))
  content((4.35, 4.3), text(size: 10pt)[tiempo], anchor: "west")

  content((-R, -0.95), text(size: 10pt)[$r = 2 m$], anchor: "north")
  content((0, -0.95), text(size: 10pt)[$r = 0$], anchor: "north")
  content((R, -0.95), text(size: 10pt)[$r = 2 m$], anchor: "north")
})
