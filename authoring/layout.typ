// Standalone pocket edition. Compile with Typst 0.15.1, Ubuntu Sans and Ubuntu Mono.
#let ink = rgb("13283b")
#let dim = rgb("485e70")
#let sea = rgb("006459")
#let paper = rgb("fcfcf7")
#let light = rgb("e3f2ee")
#let sun = rgb("ffdb63")
#let blue = rgb("294e9d")
#let mono = "Ubuntu Mono"
#let sans = "Ubuntu Sans"
#let edge = 17pt
#let wide = 354pt
#set page(width: wide, height: auto, margin: edge, fill: paper)
#set text(font: sans, size: 13.3pt, fill: ink, weight: 435, lang: "en")
#set par(leading: 6.1pt, spacing: 8pt)
#set smartquote(enabled: false)
#show heading: set block(above: 0pt, below: 0pt)
#show heading: set text(font: sans, size: 25pt, weight: 800, tracking: -.56pt)
#let cap(s, ..color) = text(size: 9.5pt, tracking: .73pt, weight: 750, fill: color.pos().at(0, default: dim), upper(s))
#let num(s, ..color) = text(font: mono, size: 12.3pt, weight: 700, fill: color.pos().at(0, default: sea), str(s))
#let go(n, body) = link((page: n, x: 0pt, y: 0pt), body)
#let word(s) = text(font: mono, size: 13.9pt, weight: 565, fill: sea, ligatures: false, s)
#let hair = .7pt + rgb("d1dce0")
#let rule() = line(length: 100%, stroke: hair)
#let bar(s) = block(above: 13pt, below: 5pt, cap(s, blue))
#let note(body) = block(inset: (left: 9pt), stroke: (left: 2.5pt + rgb("e2af18")), body)
#let tag(n, name, dark: false) = go(n, block(width: 100%, radius: 5pt, inset: (x: 8pt, y: 6pt), fill: if dark {ink} else {light}, above: 3pt, below: 3pt, {
  let col = if dark {sun} else {sea}
  grid(columns: (1fr, auto), column-gutter: 5pt, text(fill: col, size: 12.6pt, weight: 680, name), num(n, col))
}))
#let rail(links) = block(above: 6pt, below: 6pt, grid(columns: (1fr,) * links.len(), gutter: 4pt,
  ..links.map(((n, on)) => go(n, block(width: 100%, radius: 4pt, inset: (y: 5pt), fill: if on {ink} else {rgb("e8eef7")}, align(center, num(n, if on {sun} else {blue})))))))
#let drill-table(headers, rows) = {
  let cells = rows.map(((name, targets)) => {
    (text(size: 12.5pt, weight: 600, name),) + targets.map(p => go(p,
      block(width: 100%, radius: 4pt, inset: (y: 6pt), fill: light, align(center, num(p)))))
  }).flatten()
  grid(columns: (1fr,) + (46pt,) * headers.len(), gutter: 4pt, align: horizon,
    cap("Sheet"), ..headers.map(h => align(center, cap(h))), ..cells)
}
#let mast(kicker, title, p) = {
  block(width: 100%, above: 0pt, below: 7pt, [#box(fill: sun, radius: 2pt, inset: 3pt, cap("N", ink)) #h(1pt)#cap(kicker, sea) #h(1fr)#num(p, dim)])
  heading(level: 1, title)
  v(10pt)
}
#let foot(p, contents: "Index", alternatives: "Choose", exercises: "Write") = {
  v(4pt)
  rule()
  set text(size: 11.5pt, weight: 680, fill: sea)
  go(1, "Map"); h(1fr); go(toc, contents); h(1fr); go(compare, alternatives); h(1fr); go(practice, exercises); h(1fr); go(terms, "A–Z"); h(1fr)
  go(calc.max(1, p - 1), "Prev"); h(1fr); go(calc.min(pages, p + 1), "Next"); h(1fr); num(str(p) + "/" + str(pages), dim)
  if p < pages {pagebreak()}
}

// A small syntax theme kept here so the book has no package dependencies.
#let tokens = regex(`"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|##.*|[a-zA-Z_][a-zA-Z0-9_]*|[0-9]+|\S`.text)
#let keys = "addr and as asm bind block break case cast concept const continue converter defer discard distinct div do elif else end enum except export finally for from func if import in include interface is isnot iterator let macro method mixin mod nil not notin object of or out proc ptr raise ref return shl shr static template try tuple type using var when while xor yield".split(" ")
#let types = "int string char bool float auto void seq array set openArray varargs typed untyped typedesc lent sink result true false".split(" ")
#let colored(s, dark) = {
  let colors = if dark {(rgb("cfb9ff"), rgb("86eed8"), rgb("ffdb88"), rgb("ffb499"), rgb("a7c4d4"), rgb("f4f8ff"))} else {(rgb("683aa0"), sea, rgb("88420c"), rgb("983522"), dim, ink)}
  let at = 0
  for m in s.matches(tokens) {
    if m.start > at {h((m.start - at) * .5em)}
    let t = m.text
    let i = if t.starts-with("##") {4} else if t.starts-with("\"") or t.starts-with("'") {2} else if keys.contains(t) {0} else if types.contains(t) or t.contains(regex("^[A-Z]")) {1} else if t.contains(regex("^[0-9]")) {3} else {5}
    text(fill: colors.at(i), t)
    at = m.end
  }
}
#let listing(s, dark: true, plain: false, reserve: 0pt) = {
  let lines = s.split("\n")
  let longest = calc.max(..lines.map(l => l.clusters().len()))
  let size = calc.min(if dark {13.45pt} else {14pt}, (wide - edge * 2 - 20pt - reserve) * 2 / calc.max(1, longest))
  block(width: 100%, fill: if dark {ink} else {light}, radius: 6pt, inset: (x: 9pt, y: 7.3pt), above: 4pt, below: 5pt, {
    set text(font: mono, size: size, weight: if dark {480} else {590}, ligatures: false, kerning: false)
    set par(leading: .42em, spacing: 0pt)
    for l in lines {
      if l == "" {v(5pt)} else {
        block(above: 5.6pt, below: 5.6pt, if plain {text(fill: sea, l)} else {colored(l, dark)})
      }
    }
  })
}
#let output(s, label: "Output") = block(width: 100%, radius: 5pt, fill: rgb("203c55"), above: 3pt, below: 7pt, inset: (x: 9pt, y: 7pt),
  grid(columns: (auto, 1fr), column-gutter: 11pt, cap(label, sun), text(font: mono, fill: white, size: 13.3pt, weight: 590, ligatures: false, s)))
#let hero() = block(width: 100%, radius: 8pt, inset: 13pt, fill: ink, {
  cap("Pocket guide   /   " + edition, sun)
  v(4pt)
  text(size: 35pt, fill: white, weight: 820, tracking: -1pt, "Write Nim")
  h(1fr); num(version, sun)
  v(5pt)
  text(size: 13pt, fill: rgb("c5e9e8"), "Read the code. Predict the edit. Write your own.")
})
