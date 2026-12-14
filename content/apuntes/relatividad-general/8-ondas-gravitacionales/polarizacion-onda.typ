#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Ring of eight test particles at seven successive times for the + mode:
// x → x (1 + ε), y → y (1 − ε) with ε = 0, −h, 0, +h, 0, −h, 0.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (radio, paso, h) = (0.55, 1.7, 0.3)
  let fases = (0, -1, 0, 1, 0, -1, 0)
  for (i, f) in fases.enumerate() {
    let c = (1.2 + i * paso, 0)
    let e = f * h
    let rx = radio * (1 + e)
    let ry = radio * (1 - e)
    circle(c, radius: (rx, ry), stroke: (paint: acento, thickness: 0.9pt))
    circle(c, radius: 0.04, fill: tinta, stroke: none)
    for k in range(8) {
      let t = k * 45deg
      circle((c.at(0) + rx * calc.cos(t), c.at(1) + ry * calc.sin(t)), radius: 0.06, fill: tinta, stroke: none)
    }
  }
  let marca = (end: "stealth", fill: tenue)
  line((-0.3, -1.1), (-0.3, 1.2), stroke: (paint: tenue, thickness: 0.8pt), mark: marca)
  line((-0.3, -1.1), (0.4, -1.1), stroke: (paint: tenue, thickness: 0.8pt), mark: marca)
  content((-0.3, 1.2), text(fill: tenue, $y$), anchor: "south", padding: 0.1)
  content((0.4, -1.1), text(fill: tenue, $x$), anchor: "west", padding: 0.1)
  line((1.2, -1.5), (1.2 + 6 * paso, -1.5), stroke: (paint: tenue, thickness: 0.8pt), mark: marca)
  content((1.2 + 6 * paso, -1.5), text(fill: tenue, $t$), anchor: "west", padding: 0.1)
})
