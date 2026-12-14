#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Oblique view of the past light cone of the event P = (t, x). It meets the
// source region Σ, drawn as a cylinder, at the retarded time t_r.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let (ancho, fondo-elipse) = (2.2, 0.6)
  let (base, ápice) = (0.0, 3.6)
  let fino = (paint: tinta, thickness: 0.8pt)
  let guia = (paint: tenue, thickness: 0.6pt, dash: "dashed")

  // axes at the lower left, with x pointing toward the viewer.
  let o = (-3.4, -0.9)
  let eje(d, nombre, ancla) = {
    line(o, (o.at(0) + d.at(0), o.at(1) + d.at(1)), stroke: (paint: tenue, thickness: 0.8pt), mark: (end: "stealth", fill: tenue))
    content((o.at(0) + d.at(0), o.at(1) + d.at(1)), text(fill: tenue, nombre), anchor: ancla, padding: 0.1)
  }
  eje((0, 2.2), $t$, "south")
  eje((1.9, 0), $y$, "west")
  eje((-0.9, -0.7), $x$, "north-east")

  // the cone, with the section at t_r as an ellipse.
  circle((0, base), radius: (ancho, fondo-elipse), fill: acento.transparentize(85%), stroke: fino)
  line((-ancho, base), (0, ápice), (ancho, base), stroke: fino)
  circle((0, ápice), radius: 0.07, fill: tinta, stroke: none)
  content((0, ápice), $P = (t, arrow(x))$, anchor: "south-east", padding: 0.15)

  // the cylinder of the edge of Σ.
  let (cx, r) = (1.2, 0.4)
  let (bajo, alto) = (-1.0, 4.4)
  circle((cx, alto), radius: (r, 0.14), fill: calido.transparentize(80%), stroke: fino)
  line((cx - r, alto), (cx - r, bajo), stroke: fino)
  line((cx + r, alto), (cx + r, bajo), stroke: fino)
  content((cx + r + 0.15, alto + 0.1), text(fill: calido, $partial Sigma$), anchor: "west")

  // the event of the source on the cone.
  let q = (cx, -fondo-elipse * calc.sqrt(1 - calc.pow(cx / ancho, 2)))
  circle(q, radius: 0.08, fill: calido, stroke: none)
  content(q, text(fill: calido, $(t_r, arrow(y))$), anchor: "east", padding: 0.55)
  line((-ancho - 0.05, base), (o.at(0), base), stroke: guia)
  line((o.at(0) - 0.1, base), (o.at(0) + 0.1, base), stroke: fino)
  content((o.at(0) - 0.15, base), $t_r$, anchor: "east")
})
