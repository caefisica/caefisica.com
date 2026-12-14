#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// Subscript is the sign of det Λ, superscript the direction of time.
#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let flecha(desde, hasta, nombre, lado) = {
    line(desde, hasta, stroke: (paint: tinta, thickness: 0.9pt), mark: (end: "stealth", fill: tinta))
    content((rel: lado, to: (desde, 50%, hasta)), nombre)
  }
  content((0, 3), text(fill: acento, size: 18pt, $bb(L)_+^arrow.t$), name: "arriba")
  content((-3, 0.2), text(size: 18pt, $bb(L)_(-)^arrow.t$), name: "izq")
  content((0, -1.7), text(size: 18pt, $bb(L)_(-)^arrow.b$), name: "centro")
  content((3, 0.2), text(size: 18pt, $bb(L)_(+)^arrow.b$), name: "der")
  flecha((-0.7, 2.5), (-2.6, 0.9), $bb(P)$, (-0.35, 0.3))
  flecha((0, 2.3), (0, -0.7), $bb(P) dot bb(T)$, (0.75, 0))
  flecha((0.7, 2.5), (2.6, 0.9), $bb(T)$, (0.35, 0.3))
})
