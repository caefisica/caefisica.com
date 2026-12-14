#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1.35cm, {
  import cetz.draw: *
  import cetz.decorations: zigzag

  // Penrose diagram of a collapsing star. The wall x = 0 is the centre r = 0.
  let top = 5.85
  let ix = 3.85
  let borde = (paint: tinta, thickness: 1pt)
  let superficie(y) = 1.05 * calc.sin(2.37 * y / top)
  let sup = range(0, 61).map(i => (superficie(top * i / 60), top * i / 60))

  line((0, 0), (0, top), ..sup.rev(), close: true, fill: acento.transparentize(80%), stroke: none)
  line((0, 0), (0, top), stroke: borde)
  line(..sup, stroke: (paint: acento, thickness: 1pt))
  line((0, 0), (ix, ix), (1.9, top), stroke: borde)
  line((1.9, top), (0, 3.95), stroke: (paint: tinta, thickness: 0.8pt, dash: "dashed"))
  zigzag(line((0, top), (1.9, top)), amplitude: 0.07, segment-length: 0.15, stroke: (paint: tinta, thickness: 0.8pt))

  for (x, y) in ((0, 0), (ix, ix), (1.9, top)) {
    circle((x, y), radius: 0.05, fill: tinta, stroke: none)
  }
  content((0, 0), $i^-$, anchor: "north", padding: 0.12)
  content((ix, ix), $i^0$, anchor: "west", padding: 0.12)
  content((1.9, top), $i^+$, anchor: "south-west", padding: 0.12)
  content((3.1, 4.95), angle: -45deg, $cal(I)^+$)
  content((2.2, 1.65), angle: 45deg, $cal(I)^-$)
  content((0.95, top + 0.2), text(size: 10pt)[$r = 0$], anchor: "south")
  content((-0.2, 1.9), angle: 90deg, text(size: 10pt)[$r = 0$], anchor: "south")
  content((1.6, 5.0), angle: 45deg, text(size: 10pt)[horizonte])

  line((-1.0, 3.0), (0.55, 2.5), stroke: (paint: acento, thickness: 0.7pt), mark: (end: "stealth", fill: acento))
  content((-1.0, 3.0), text(size: 10pt)[$T_(mu nu) != 0$], anchor: "east", padding: 0.1)
})
