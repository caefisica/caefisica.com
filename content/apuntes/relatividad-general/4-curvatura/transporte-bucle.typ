#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Orthographic view of the unit sphere from azimuth 45° and elevation 28°.
// The triangle A, B, N has its corners on the axes x, y and z, and its sides
// are great circles, so a vector carried along a side keeps its angle to the
// side and turns with the point about the normal of the circle.
#let (az, el) = (45deg, 28deg)
#let derecha = (-calc.sin(az), calc.cos(az), 0)
#let arriba = (-calc.sin(el) * calc.cos(az), -calc.sin(el) * calc.sin(az), calc.cos(el))
#let camara = (calc.cos(el) * calc.cos(az), calc.cos(el) * calc.sin(az), calc.sin(el))
#let punto(a, b) = a.at(0) * b.at(0) + a.at(1) * b.at(1) + a.at(2) * b.at(2)
#let vista(p) = (punto(p, derecha), punto(p, arriba))
#let suma(a, b) = (a.at(0) + b.at(0), a.at(1) + b.at(1), a.at(2) + b.at(2))
#let por(k, a) = (k * a.at(0), k * a.at(1), k * a.at(2))
#let cruz(a, b) = (
  a.at(1) * b.at(2) - a.at(2) * b.at(1),
  a.at(2) * b.at(0) - a.at(0) * b.at(2),
  a.at(0) * b.at(1) - a.at(1) * b.at(0),
)
// Rodrigues rotation of v by `ang` about the unit axis `eje`.
#let girar(v, eje, ang) = suma(
  suma(por(calc.cos(ang), v), por(calc.sin(ang), cruz(eje, v))),
  por(punto(eje, v) * (1 - calc.cos(ang)), eje),
)
#let (A, B, N) = ((1, 0, 0), (0, 1, 0), (0, 0, 1))
#let punto-visible(p) = punto(p, camara) > 0

// A vector carried around the closed loop A, B, N, A. It comes back to A
// turned by the angle α enclosed by the loop, here 90°.
#cetz.canvas(length: 3.4cm, {
  import cetz.draw: *

  let contorno = (paint: tinta, thickness: 0.9pt)
  circle((0, 0), radius: 1, fill: tenue.transparentize(88%), stroke: contorno)
  let ecuador(a) = girar(A, N, a)
  let tramos(desde, hasta) = range(0, 91).map(i => ecuador(desde + (hasta - desde) * i / 90))
  line(..tramos(-45deg, 135deg).map(vista), stroke: (paint: tenue, thickness: 0.6pt))
  line(..tramos(135deg, 315deg).map(vista), stroke: (paint: tenue, thickness: 0.5pt, dash: "dotted"))
  let flecha(desde, hasta, color) = line(
    vista(desde), vista(hasta),
    stroke: (paint: color, thickness: 1pt),
    mark: (end: "stealth", fill: color, scale: 0.7),
  )
  let lado(desde, eje, ang, color) = line(
    ..range(0, 31).map(i => vista(girar(desde, eje, ang * i / 30))),
    stroke: (paint: color, thickness: 1.3pt),
  )

  let L = 0.3
  let lados = ((A, cruz(A, B)), (B, cruz(B, N)), (N, cruz(N, A)))
  let v = B
  for (desde, eje) in lados {
    lado(desde, eje, 90deg, acento)
  }
  let inicial = v
  for (desde, eje) in lados {
    for k in range(0, 3) {
      let a = 90deg * k / 3
      flecha(girar(desde, eje, a), suma(girar(desde, eje, a), por(L, girar(v, eje, a))), acento)
    }
    v = girar(v, eje, 90deg)
  }
  flecha(A, suma(A, por(L, inicial)), tinta)
  flecha(A, suma(A, por(L, v)), calido)

  let barrido(t, r) = vista(suma(A, por(r, suma(por(calc.cos(t), inicial), por(calc.sin(t), v)))))
  line(..range(0, 21).map(i => barrido(90deg * i / 20, 0.2)), stroke: 0.7pt)
  content(barrido(45deg, 0.37), text(fill: calido, $alpha$))
  let (cx, cy) = vista(por(1 / calc.sqrt(3), (1, 1, 1)))
  arc((cx, cy), start: 40deg, stop: 330deg, radius: 0.17, anchor: "origin", stroke: (paint: tinta, thickness: 0.8pt), mark: (end: "stealth", fill: tinta, scale: 0.6))
  content(vista(A), $A$, anchor: "north-east", padding: 0.1)
  content(vista(B), $B$, anchor: "north-west", padding: 0.1)
  content(vista(N), $N$, anchor: "north-west", padding: 0.12)
})
