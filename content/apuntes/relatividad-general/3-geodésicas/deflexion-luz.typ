#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

// The ray comes in from the right at distance b from the axis through the Sun
// and bends toward it. φ is the polar angle of the photon, measured from the
// axis, and φ∞ the angle between the outgoing direction and the axis.
#cetz.canvas(length: 0.85cm, {
  import cetz.draw: *

  let b = 1.7
  let pendiente = 0.36
  let rayo(x) = b - pendiente * (calc.sqrt(x * x + 4) - x) / 2
  let (izq, der) = (-6.2, 4.6)
  let cruce = -b / pendiente

  line((izq - 0.3, 0), (der + 0.5, 0), stroke: (paint: tinta, thickness: 0.7pt, dash: "dashed"))
  line((-1, b), (der, b), stroke: (paint: tenue, thickness: 0.6pt))
  content((der, b + 0.1), text(fill: tenue, $r sin phi.alt = b$), anchor: "south-east")

  hobby(..range(0, 23).map(i => {
    let x = izq + i * (der - izq) / 22
    (x, rayo(x))
  }), stroke: (paint: tinta, thickness: 1.3pt))

  let fx = 1.5
  let foton = (fx, rayo(fx))
  line((0, 0), foton, stroke: 0.8pt)
  circle(foton, radius: 0.09, fill: tinta, stroke: none)
  content((fx / 2, rayo(fx) / 2), $r$, anchor: "south-east", padding: 0.12)
  let a = calc.atan2(foton.at(0), foton.at(1))
  arc((0, 0), start: 0deg, stop: a, radius: 0.9, anchor: "origin", stroke: 0.6pt)
  content((1.35 * calc.cos(a / 2), 1.35 * calc.sin(a / 2) - 0.05), $phi.alt$)

  circle((0, 0), radius: 0.35, fill: calido, stroke: none)

  let d = der + 0.4
  line((d, 0), (d, b), stroke: (paint: tinta, thickness: 0.7pt), mark: (start: "stealth", end: "stealth", fill: tinta, scale: 0.7))
  content((d + 0.1, b / 2), $b$, anchor: "west")

  let salida = 180deg + calc.atan(pendiente)
  arc((cruce, 0), start: 180deg, stop: salida, radius: 1.3, anchor: "origin", stroke: 0.6pt)
  content((cruce - 1.9, -0.25), $phi.alt_infinity$)
})
