#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  let dot(u, v) = u.at(0) * v.at(0) + u.at(1) * v.at(1) + u.at(2) * v.at(2)
  let cross(u, v) = (
    u.at(1) * v.at(2) - u.at(2) * v.at(1),
    u.at(2) * v.at(0) - u.at(0) * v.at(2),
    u.at(0) * v.at(1) - u.at(1) * v.at(0),
  )
  let unit(u) = {
    let n = calc.sqrt(dot(u, u))
    (u.at(0) / n, u.at(1) / n, u.at(2) / n)
  }

  // cámara: e3 apunta casi hacia el observador
  let w = unit((0.35, 0.4, 1))
  let derecha = unit(cross((0, 1, 0), w))
  let arriba = cross(w, derecha)
  let pantalla(v) = (dot(v, derecha), dot(v, arriba))

  let r = 1.1
  let puntos = ()
  for lat in range(-75, 90, step: 25) {
    let n = calc.max(1, int(calc.round(12 * calc.cos(lat * 1deg))))
    for k in range(n) {
      let (a, b) = (lat * 1deg, k * 360deg / n)
      puntos.push((calc.cos(a) * calc.cos(b), calc.cos(a) * calc.sin(b), calc.sin(a)))
    }
  }

  let esfera(centro, omega, nombre, matriz) = {
    group({
      set-origin(centro)
      circle((0, 0), radius: r, fill: tenue.transparentize(88%), stroke: (paint: tenue, thickness: 0.7pt))
      for q in puntos {
        if dot(q, w) > 0.1 {
          let v = cross(omega, q)
          let (px, py) = pantalla(q)
          let (vx, vy) = pantalla(v)
          if calc.sqrt(vx * vx + vy * vy) > 0.12 {
            line(
              (r * px, r * py),
              (r * px + 0.42 * vx, r * py + 0.42 * vy),
              stroke: (paint: calido, thickness: 0.8pt),
              mark: (end: "stealth", fill: calido, scale: 0.45),
            )
          }
        }
      }
      content((0, -1.45), $#nombre = #matriz$, anchor: "north")
    })
  }

  esfera((0, 0), (0.45, 0.5, 0.75), $X$, $mat(delim: "(", 0, -c, b; c, 0, -a; -b, a, 0)$)
  esfera((3.4, 0), (1, 0, 0), $X_1$, $mat(delim: "(", 0, 0, 0; 0, 0, -1; 0, 1, 0)$)
  esfera((6.8, 0), (0, 1, 0), $X_2$, $mat(delim: "(", 0, 0, 1; 0, 0, 0; -1, 0, 0)$)
  esfera((10.2, 0), (0, 0, 1), $X_3$, $mat(delim: "(", 0, -1, 0; 1, 0, 0; 0, 0, 0)$)
})
