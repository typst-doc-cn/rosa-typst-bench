#let (expected, given) = (include "main.typ", include "input.typ")

#metadata((
  equal: expected == given,
  expected: expected,
  given: given,
)) <output>
