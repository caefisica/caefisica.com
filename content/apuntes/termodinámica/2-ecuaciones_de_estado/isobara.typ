#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// V = c₂T: the isobar is a line that extrapolates to the origin.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let pendiente = 0.8
  let (t0, tf) = (2, 5.5)
  line((0, 0), (t0, pendiente * t0), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))
  line((t0, pendiente * t0), (6.2, pendiente * 6.2), stroke: (paint: acento, thickness: 1.2pt))

  let eje = (paint: tinta, thickness: 0.6pt)
  line((0, 0), (7, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, 5.6), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((7, -0.1), $T$, anchor: "north")
  content((-0.1, 5.6), $V$, anchor: "east")

  let guia = (paint: tenue, thickness: 0.5pt, dash: "dotted")
  for (t, sub) in ((t0, $0$), (tf, $f$)) {
    let v = pendiente * t
    line((t, 0), (t, v), (0, v), stroke: guia)
    circle((t, v), radius: 0.06, fill: tinta, stroke: none)
    content((t, -0.1), $T_#sub$, anchor: "north")
    content((-0.1, v), $V_#sub$, anchor: "east")
  }
  content((4.4, 2.2), [isobara ($p$ constante)], anchor: "west")
})
