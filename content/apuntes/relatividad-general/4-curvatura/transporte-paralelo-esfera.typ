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

// The vector V starts at A pointing toward N. Along A to N it stays tangent to
// the meridian; along A to B to N it ends turned by 90°.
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
  let eje-ab = cruz(A, B)
  let eje-bn = cruz(B, N)
  let eje-an = cruz(A, N)
  let v0 = N

  // path 1: A to B along the equator, then B to N along the meridian.
  lado(A, eje-ab, 90deg, acento)
  lado(B, eje-bn, 90deg, acento)
  for k in range(0, 4) {
    let a = 90deg * k / 3
    flecha(girar(A, eje-ab, a), suma(girar(A, eje-ab, a), por(L, girar(v0, eje-ab, a))), acento)
  }
  let vb = girar(v0, eje-ab, 90deg)
  for k in range(1, 3) {
    let a = 90deg * k / 3
    flecha(girar(B, eje-bn, a), suma(girar(B, eje-bn, a), por(L, girar(vb, eje-bn, a))), acento)
  }
  let v1 = girar(vb, eje-bn, 90deg)

  // path 2: A to N along its meridian.
  lado(A, eje-an, 90deg, calido)
  for k in range(1, 3) {
    let a = 90deg * k / 3
    flecha(girar(A, eje-an, a), suma(girar(A, eje-an, a), por(L, girar(v0, eje-an, a))), calido)
  }
  let v2 = girar(v0, eje-an, 90deg)

  flecha(A, suma(A, por(L, v0)), tinta)
  flecha(N, suma(N, por(L, v1)), acento)
  flecha(N, suma(N, por(L, v2)), calido)

  content(vista(A), $A$, anchor: "north-east", padding: 0.1)
  content(vista(B), $B$, anchor: "north-west", padding: 0.1)
  content(vista(suma(N, por(L, v1))), text(fill: acento, $V_((1))$), anchor: "south-east", padding: 0.08)
  content(vista(suma(N, por(L, v2))), text(fill: calido, $V_((2))$), anchor: "south-west", padding: 0.08)
})
