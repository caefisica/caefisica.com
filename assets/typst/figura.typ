// The page and the colours of a figure in content/. A figure starts with
//   #import "/assets/typst/figura.typ": *
//   #show: figura
// scripts/figures.ts swaps each colour below for the theme variable named
// beside it, so the figure follows light and dark mode. Any other colour stays
// as written in both modes.

#let tinta = rgb("#1f2130") // var(--fg): lines, text and black
#let tenue = rgb("#6b6d7a") // var(--muted): guides, axes and secondary lines
#let acento = rgb("#5e6ad2") // var(--accent): the object of the figure
#let calido = rgb("#c2410c") // var(--figure-warm): a second object
#let fondo = rgb("#ffffff") // var(--bg): white, a fill that hides a line

#let figura(body) = {
  set page(width: auto, height: auto, margin: 2pt, fill: none)
  // 12pt prints at 16px, the size of the page's text.
  set text(font: "New Computer Modern", size: 12pt, fill: tinta, lang: "es")
  body
}
