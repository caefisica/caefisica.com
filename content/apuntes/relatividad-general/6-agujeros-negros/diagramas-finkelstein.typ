#import "@preview/cetz:0.5.3"
#import "/assets/typst/figura.typ": *
#show: figura

#cetz.canvas(length: 1cm, {
  import cetz.draw: *

  // Unit of length is 2GM. Panel A uses t* = v - r, panel B uses t* = u + r.
  let h = 1.0
  let rmax = 3.6
  let tmax = 2.6
  let sc = 0.9

  // Curve t* = sign * (r + ln|r - 1|) + c sampled on both sides of the horizon,
  // clipped to the box.
  let curva(signo, c, color) = {
    for (a, b) in ((0.02, 0.985), (1.015, rmax)) {
      let pts = ()
      let n = 120
      for i in range(n + 1) {
        let r = a + (b - a) * i / n
        let t = signo * (r + 2 * calc.ln(calc.abs(r - 1)) * 0.5) + c
        if calc.abs(t) <= tmax and r >= 0 and r <= rmax { pts.push((r * sc, t * sc)) }
      }
      if pts.len() > 1 { line(..pts, stroke: (paint: color, thickness: 0.8pt)) }
    }
  }
  let recta(signo, c, color) = {
    let r0 = if signo > 0 { calc.max(0, -tmax - c) } else { calc.max(0, c - tmax) }
    let r1 = if signo > 0 { calc.min(rmax, tmax - c) } else { calc.min(rmax, c + tmax) }
    if r1 > r0 {
      line((r0 * sc, (signo * r0 + c) * sc), (r1 * sc, (signo * r1 + c) * sc), stroke: (paint: color, thickness: 0.8pt))
    }
  }

  let panel(origen, signo_rectas, rectas_color, curvas_color, etiqueta) = group({
    translate(origen)
    rect((0, -tmax * sc), (rmax * sc, tmax * sc), stroke: (paint: tenue, thickness: 0.6pt))
    line((h * sc, -tmax * sc), (h * sc, tmax * sc), stroke: (paint: tenue, thickness: 0.6pt, dash: "dashed"))
    for c in (-3.6, -2.4, -1.2, 0, 1.2, 2.4, 3.6) {
      recta(signo_rectas, c, rectas_color)
    }
    for c in (-4, -2, 0, 2, 4) {
      curva(-signo_rectas, c, curvas_color)
    }
    content((h * sc, -tmax * sc), $2 G M$, anchor: "north", padding: 0.12)
    content((0, tmax * sc), etiqueta, anchor: "south", padding: 0.12)
    content((rmax * sc, -tmax * sc), $r$, anchor: "north-west", padding: 0.12)
  })

  panel((0, 0), -1, acento, calido, $t^* = v - r$)
  panel((rmax * sc + 1.2, 0), 1, calido, acento, $t^* = u + r$)
})
