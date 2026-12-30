#import "@preview/touying:0.8.1": config-info, themes

#let accent = rgb("#087e83")
#let deck(title: [], subtitle: [], author: [], body) = {
  set text(font: "Source Han Sans SC", lang: "zh")
  show: themes.metropolis.metropolis-theme.with(
    aspect-ratio: "16-9",
    config-info(title: title, subtitle: subtitle, author: author),
  )
  body
}

#let card(kicker, title, body) = block(
  width: 100%, fill: rgb("#edf6f5"), inset: 11pt, radius: 4pt,
)[
  #text(size: 0.72em, fill: accent, weight: "bold", kicker)
  #v(2pt)
  *#title*
  #v(4pt)
  #text(size: 0.82em, body)
]
