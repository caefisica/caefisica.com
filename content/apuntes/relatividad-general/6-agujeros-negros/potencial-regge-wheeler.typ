#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // V(r) = (1 - 1/r)(l(l+1)/r^2 + 1/r^3), r in units of 2GM, V in units of 1/(2GM)^2.
  let V(l, r) = (1 - 1 / r) * (l * (l + 1) / (r * r) + 1 / (r * r * r))
  let sx = 0.75
  let sy = 2.3
  let rmax = 10
  let vmax = 2.0
  let eje = (paint: tinta, thickness: 0.6pt)

  line((0, 0), (rmax * sx + 0.3, 0), stroke: eje, mark: (end: "stealth", fill: tinta))
  line((0, 0), (0, vmax * sy + 0.3), stroke: eje, mark: (end: "stealth", fill: tinta))
  content((rmax * sx + 0.3, 0), $r slash (2 G M)$, anchor: "west", padding: 0.1)
  content((0, vmax * sy + 0.3), $V(r)$, anchor: "south", padding: 0.1)
  line((sx, 0), (sx, vmax * sy), stroke: (paint: tenue, thickness: 0.5pt, dash: "dashed"))
  for r in (1, 2, 4, 6, 8, 10) {
    line((r * sx, 0), (r * sx, -0.1), stroke: eje)
  }
  for r in (1, 2, 4, 6, 8, 10) {
    content((r * sx, -0.1), text(size: 10pt)[#r], anchor: "north", padding: 0.08)
  }

  let estilos = (
    (1, acento, none),
    (2, calido, "dashed"),
    (3, tinta, "dotted"),
  )
  for (l, color, dash) in estilos {
    let pts = range(0, 181).map(i => {
      let r = 1 + (rmax - 1) * i / 180
      (r * sx, V(l, r) * sy)
    })
    line(..pts, stroke: (paint: color, thickness: 1.1pt, dash: dash))
  }

  let lx = rmax * sx - 3.2
  for (i, (l, color, dash)) in estilos.enumerate() {
    let y = vmax * sy - 0.2 - i * 0.55
    line((lx, y), (lx + 0.8, y), stroke: (paint: color, thickness: 1.1pt, dash: dash))
    content((lx + 0.95, y), text(size: 10pt)[$l = #l$], anchor: "west")
  }
})
