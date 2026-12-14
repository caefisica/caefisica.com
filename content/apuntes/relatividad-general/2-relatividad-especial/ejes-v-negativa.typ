#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The axes of S′ for v = -0.51 (c = 1): the ct′ axis has slope 1/v and the x′
// axis slope v, so both close on the light line as |v| grows.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let v = -0.51
  let largo = 2.6
  let eje(a, b, color, extremo) = line(a, b, stroke: (paint: color, thickness: 0.9pt), mark: extremo)

  line((-largo, -largo), (largo, largo), stroke: (paint: calido, thickness: 0.7pt, dash: "dashed"))
  line((-largo, largo), (largo, -largo), stroke: (paint: calido, thickness: 0.7pt, dash: "dashed"))
  eje((-largo, 0), (largo, 0), tenue, (end: "stealth", fill: tenue))
  eje((0, -largo), (0, largo), tenue, (end: "stealth", fill: tenue))
  content((largo, 0), text(fill: tenue, $x$), anchor: "west", padding: 0.1)
  content((0, largo), text(fill: tenue, $c t$), anchor: "south", padding: 0.1)

  let k = largo / calc.max(1, calc.abs(v)) * 0.9
  let tp = (k * v, k)
  let xp = (k, k * v)
  eje((-tp.at(0), -tp.at(1)), tp, acento, (end: "stealth", fill: acento))
  eje((-xp.at(0), -xp.at(1)), xp, acento, (end: "stealth", fill: acento))
  content((rel: (0, 0.1), to: tp), text(fill: acento, $c t'$), anchor: "south-east")
  content((rel: (0.1, 0), to: xp), text(fill: acento, $x'$), anchor: "west")
  content((0, largo + 0.9), $v = -0","51 c$)
})
