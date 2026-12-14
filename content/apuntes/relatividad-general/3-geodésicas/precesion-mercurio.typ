#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Each ellipse has the Sun at a focus. Its perihelion direction advances by
// a fixed angle per orbit (exaggerated).
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (semilatus, e) = (1.2, 0.6)
  let (inicio, paso) = (-60deg, 18deg)
  let orbita(w) = range(0, 181).map(i => {
    let t = i * 2deg
    let r = semilatus / (1 + e * calc.cos(t))
    (r * calc.cos(t + w), r * calc.sin(t + w))
  })

  for k in range(0, 6) {
    let w = inicio + k * paso
    line((0, 0), (2.6 * calc.cos(w), 2.6 * calc.sin(w)), stroke: (paint: tenue, thickness: 0.4pt))
    let ultima = k == 5
    line(..orbita(w), close: true, stroke: if ultima {
      (paint: acento, thickness: 1.4pt)
    } else {
      (paint: tenue, thickness: 0.6pt)
    })
  }
  let q = inicio + 5 * paso
  let peri = semilatus / (1 + e)
  circle((peri * calc.cos(q), peri * calc.sin(q)), radius: 0.1, fill: tinta, stroke: none)
  circle((0, 0), radius: 0.3, fill: calido, stroke: none)
  content((0, -0.3), [Sol], anchor: "north")

  arc((0, 0), start: inicio, stop: q, radius: 2.4, anchor: "origin", stroke: (paint: tinta, thickness: 0.9pt), mark: (end: "stealth", fill: tinta))
  let m = inicio + 2.5 * paso
  content((2.6 * calc.cos(m), 2.6 * calc.sin(m)), [precesión], anchor: "west")
})
