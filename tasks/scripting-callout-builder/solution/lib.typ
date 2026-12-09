#let callout(kind, title: auto, ..args) = {
  let allowed-styles = ("fill", "stroke", "inset", "radius", "width", "breakable")
  let named = args.named()
  for name in named.keys() {
    if name not in allowed-styles {
      panic("Invalid option: " + name)
    }
  }

  let themes = (
    info: (title: "Info", fill: rgb("#eef6ff"), stroke: 1pt + rgb("#3b82f6")),
    warn: (title: "Warning", fill: rgb("#fffbeb"), stroke: 1pt + rgb("#f59e0b")),
    error: (title: "Error", fill: rgb("#fef2f2"), stroke: 1pt + rgb("#ef4444")),
    tip: (title: "Tip", fill: rgb("#ecfdf5"), stroke: 1pt + rgb("#10b981")),
  )

  let body-args = args.pos()
  if type(kind) != str or kind not in themes or body-args.len() == 0 {
    panic("Invalid input")
  }
  if body-args.any(item => type(item) not in (str, content)) {
    panic("Invalid input")
  }

  let theme = themes.at(kind)
  let resolved-title = if title == auto {
    theme.title
  } else if title == none {
    none
  } else if type(title) in (str, content) {
    title
  } else {
    panic("Invalid input")
  }

  let style = (
    width: 100%,
    inset: 10pt,
    radius: 4pt,
    breakable: false,
    fill: theme.fill,
    stroke: theme.stroke,
  ) + named

  let parts = ()
  if resolved-title != none {
    parts.push(strong[#resolved-title])
  }
  for item in body-args {
    parts.push([#item])
  }

  block(..style, parts.join(parbreak()))
}
