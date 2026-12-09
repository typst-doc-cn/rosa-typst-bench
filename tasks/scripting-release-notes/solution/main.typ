#let version = sys.inputs.at("version", default: "Unreleased")

#let parse-flag(name) = {
  let raw = sys.inputs.at(name, default: "false")
  if raw == "true" {
    true
  } else if raw == "false" {
    false
  } else {
    panic("Invalid input")
  }
}

#let draft = parse-flag("draft")
#let include-internal = parse-flag("include-internal")

#let category = sys.inputs.at("category", default: "all")
#if category not in ("all", "feature", "fix", "breaking") {
  panic("Invalid input")
}

#let limit = if "limit" in sys.inputs {
  let raw = sys.inputs.at("limit")
  if raw.match(regex("^[1-9][0-9]*$")) == none {
    panic("Invalid input")
  }
  int(raw)
} else {
  none
}

#let changes = json("changes.json")
#let filtered = changes.filter(entry => {
  (include-internal or not entry.internal) and (category == "all" or entry.category == category)
})
#let selected = if limit != none {
  filtered.slice(0, calc.min(limit, filtered.len()))
} else {
  filtered
}

= Release #version

#if draft [*DRAFT*]

#if selected.len() == 0 [
  No matching changes.
] else [
  #for entry in selected [
    - #entry.category: #entry.title
  ]
]
