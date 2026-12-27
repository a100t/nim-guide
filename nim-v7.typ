#let edition = "nim-v7"
#let version = "2.4.2"
#let pages = 325
#let toc = 2
#let compare = 173
#let practice = 201
#let terms = 283
#set document(title: "Write Nim 2.4.2 · nim-v7", date: none)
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
#let mast(kicker, title, p) = {
  block(width: 100%, above: 0pt, below: 7pt, [#box(fill: sun, radius: 2pt, inset: 3pt, cap("N", ink)) #h(1pt)#cap(kicker, sea) #h(1fr)#num(p, dim)])
  heading(level: 1, title)
  v(10pt)
}
#let foot(p) = {
  v(4pt)
  rule()
  set text(size: 11.5pt, weight: 680, fill: sea)
  go(1, "Map"); h(1fr); go(toc, "Index"); h(1fr); go(compare, "Choose"); h(1fr); go(practice, "Write"); h(1fr); go(terms, "A–Z"); h(1fr)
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
#let listing(s, dark: true, plain: false) = {
  let lines = s.split("\n")
  let longest = calc.max(..lines.map(l => l.clusters().len()))
  let size = calc.min(if dark {13.45pt} else {14pt}, (wide - edge * 2 - 20pt) * 2 / calc.max(1, longest))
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


#mast("Nim · 2.4.2", "Task map", 1)
#hero()
#bar("Look up or practice")
#tag(2, "Find a program  ·  162 worked examples", dark: true)
#tag(173, "Compare alternatives  ·  81 decisions", dark: true)
#tag(201, "Write a procedure  ·  27 exercises", dark: true)
#tag(298, "Debug a program  ·  27 repairs", dark: true)
#tag(256, "Read a line  ·  syntax by chapter", dark: true)
#tag(283, "Find a name  ·  507 entries", dark: true)
#bar("Write and read Nim")
#tag(11, "01   Bind values and branch", dark: false)
#tag(17, "02   Design a procedure", dark: false)
#tag(137, "22   Read unfamiliar declarations", dark: false)
#tag(95, "15   Organize and test modules", dark: false)
#bar("Model and share state")
#tag(23, "03   Model records and states", dark: false)
#tag(65, "10   Control sharing and lifetime", dark: false)
#tag(131, "21   Define operations on a type", dark: false)
#bar("Process collections")
#tag(29, "04   Edit a sequence", dark: false)
#tag(35, "05   Look up and group data", dark: false)
#tag(41, "06   Transform and order data", dark: false)
#tag(125, "20   Reshape collections", dark: false)
#tag(71, "11   Stream and schedule items", dark: false)
#bar("Check incoming values")
#tag(47, "07   Work with text", dark: false)
#tag(53, "08   Parse external input", dark: false)
#tag(59, "09   Handle missing data and errors", dark: false)
#tag(119, "19   Calculate within bounds", dark: false)
#tag(143, "23   Build text and URLs", dark: false)
#bar("Reuse behavior")
#tag(77, "12   Pass behavior to code", dark: false)
#tag(83, "13   Reuse code across types", dark: false)
#tag(89, "14   Run code at compile time", dark: false)
#bar("Work with the system")
#tag(101, "16   Use files and arguments", dark: false)
#tag(149, "24   Manage a directory of files", dark: false)
#tag(107, "17   Exchange data and measure time", dark: false)
#tag(113, "18   Coordinate asynchronous work", dark: false)
#bar("Put the parts together")
#tag(155, "25   Combine operations in a program", dark: false)
#tag(161, "26   Write a command-line tool", dark: false)
#tag(167, "27   Validate records from a pipe", dark: false)
#text("Run ")#word("nim c -r examples/001/main.nim")#text(" inside the extracted ZIP. Each edit has its own complete program. Page numbers and shaded rows are links.")


#foot(1)

#mast("Programs", "Chapter index  /  1", 2)
#rail(((2, true),(3, false),(4, false),(5, false),(6, false),(7, false),(8, false),(9, false),(10, false),))
#bar("Bind values and branch")
#tag(11, "001   Keep a starting balance", dark: false)
#tag(12, "002   Choose a value lazily", dark: false)
#tag(13, "003   Classify a status code", dark: false)
#tag(14, "004   Stop at a sentinel", dark: false)
#tag(15, "005   Walk up to a boundary", dark: false)
#tag(16, "006   Split seconds into parts", dark: false)
#bar("Design a procedure")
#tag(17, "007   Name an optional argument", dark: false)
#tag(18, "008   Return two named results", dark: false)
#tag(19, "009   Update only on success", dark: false)
#tag(20, "010   Read arrays and sequences", dark: false)
#tag(21, "011   Pick an overload by type", dark: false)
#tag(22, "012   Accept a list of arguments", dark: false)
#bar("Model records and states")
#tag(23, "013   Copy a value object", dark: false)
#tag(24, "014   Index by a meaningful name", dark: false)
#tag(25, "015   Combine small sets of flags", dark: false)
#tag(26, "016   Keep units distinct", dark: false)
#tag(27, "017   Attach data to each case", dark: false)
#tag(28, "018   Validate a bounded integer", dark: false)

#foot(2)

#mast("Programs", "Chapter index  /  2", 3)
#rail(((2, false),(3, true),(4, false),(5, false),(6, false),(7, false),(8, false),(9, false),(10, false),))
#bar("Edit a sequence")
#tag(29, "019   Reserve room or create slots", dark: false)
#tag(30, "020   Cut a middle section", dark: false)
#tag(31, "021   Remove a slot", dark: false)
#tag(32, "022   Write through the loop variable", dark: false)
#tag(33, "023   Copy a sequence of strings", dark: false)
#tag(34, "024   Reuse a working buffer", dark: false)
#bar("Look up and group data")
#tag(35, "025   Separate absence from zero", dark: false)
#tag(36, "026   Append to a bucket", dark: false)
#tag(37, "027   Count repeated words", dark: false)
#tag(38, "028   Preserve insertion order", dark: false)
#tag(39, "029   Keep the first occurrence", dark: false)
#tag(40, "030   Remove and retrieve a key", dark: false)
#bar("Transform and order data")
#tag(41, "031   Project each item", dark: false)
#tag(42, "032   Keep matching elements", dark: false)
#tag(43, "033   Start a running total", dark: false)
#tag(44, "034   Break ties in a ranking", dark: false)
#tag(45, "035   Locate a sorted interval", dark: false)
#tag(46, "036   Ask whether any item fails", dark: false)

#foot(3)

#mast("Programs", "Chapter index  /  3", 4)
#rail(((2, false),(3, false),(4, true),(5, false),(6, false),(7, false),(8, false),(9, false),(10, false),))
#bar("Work with text")
#tag(47, "037   Split only once", dark: false)
#tag(48, "038   Locate the final delimiter", dark: false)
#tag(49, "039   Normalize a label", dark: false)
#tag(50, "040   Format a report row", dark: false)
#tag(51, "041   Distinguish bytes and runes", dark: false)
#tag(52, "042   Walk Unicode code points", dark: false)
#bar("Parse external input")
#tag(53, "043   Require a complete integer", dark: false)
#tag(54, "044   Measure a numeric prefix", dark: false)
#tag(55, "045   Match an entire shape", dark: false)
#tag(56, "046   Parse a closed vocabulary", dark: false)
#tag(57, "047   Read a quoted row", dark: false)
#tag(58, "048   Inspect a JSON value", dark: false)
#bar("Handle missing data and errors")
#tag(59, "049   Return a possible index", dark: false)
#tag(60, "050   Transform only a present value", dark: false)
#tag(61, "051   Raise a domain error", dark: false)
#tag(62, "052   Add context and rethrow", dark: false)
#tag(63, "053   Clean up on early exit", dark: false)
#tag(64, "054   Check a procedure's error contract", dark: false)

#foot(4)

#mast("Programs", "Chapter index  /  4", 5)
#rail(((2, false),(3, false),(4, false),(5, true),(6, false),(7, false),(8, false),(9, false),(10, false),))
#bar("Control sharing and lifetime")
#tag(65, "055   Share an object by identity", dark: false)
#tag(66, "056   Find sharing inside a copy", dark: false)
#tag(67, "057   Return a writable slot", dark: false)
#tag(68, "058   Expose a read-only field", dark: false)
#tag(69, "059   Hand a buffer to a sink", dark: false)
#tag(70, "060   Observe scope destruction", dark: false)
#bar("Stream and schedule items")
#tag(71, "061   Yield values on demand", dark: false)
#tag(72, "062   Yield positions with values", dark: false)
#tag(73, "063   Resume a saved iterator", dark: false)
#tag(74, "064   Drain a queue in order", dark: false)
#tag(75, "065   Stop a nested search", dark: false)
#tag(76, "066   Pull the smallest priority", dark: false)
#bar("Pass behavior to code")
#tag(77, "067   Accept a predicate", dark: false)
#tag(78, "068   Keep state between calls", dark: false)
#tag(79, "069   Freeze each loop value", dark: false)
#tag(80, "070   Pass a trailing code block", dark: false)
#tag(81, "071   Write a short transformation", dark: false)
#tag(82, "072   Dispatch on runtime type", dark: false)

#foot(5)

#mast("Programs", "Chapter index  /  5", 6)
#rail(((2, false),(3, false),(4, false),(5, false),(6, true),(7, false),(8, false),(9, false),(10, false),))
#bar("Reuse code across types")
#tag(83, "073   Tie inputs to one type", dark: false)
#tag(84, "074   Restrict a numeric operation", dark: false)
#tag(85, "075   Pass a type as an argument", dark: false)
#tag(86, "076   Make a size part of the type", dark: false)
#tag(87, "077   Require an operation", dark: false)
#tag(88, "078   Specialize a branch", dark: false)
#bar("Run code at compile time")
#tag(89, "079   Precompute a lookup", dark: false)
#tag(90, "080   Evaluate an expression once", dark: false)
#tag(91, "081   Wrap a block of statements", dark: false)
#tag(92, "082   Probe an expression", dark: false)
#tag(93, "083   Inspect a syntax tree", dark: false)
#tag(94, "084   Select a build setting", dark: false)
#bar("Organize and test modules")
#tag(95, "085   Export a small API", dark: false)
#tag(96, "086   Control visible names", dark: false)
#tag(97, "087   Hide writable fields", dark: false)
#tag(98, "088   Re-export a dependency", dark: false)
#tag(99, "089   Check runnable documentation", dark: false)
#tag(100, "090   Test boundary cases", dark: false)

#foot(6)

#mast("Programs", "Chapter index  /  6", 7)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, true),(8, false),(9, false),(10, false),))
#bar("Use files and arguments")
#tag(101, "091   Read a command line", dark: false)
#tag(102, "092   Separate a filename", dark: false)
#tag(103, "093   Round-trip a temporary file", dark: false)
#tag(104, "094   Read lines from a stream", dark: false)
#tag(105, "095   Process a file one line at a time", dark: false)
#tag(106, "096   Handle a failed open", dark: false)
#bar("Exchange data and measure time")
#tag(107, "097   Decode a typed record", dark: false)
#tag(108, "098   Encode nested values", dark: false)
#tag(109, "099   Read a configuration key", dark: false)
#tag(110, "100   Represent an instant in UTC", dark: false)
#tag(111, "101   Subtract two instants", dark: false)
#tag(112, "102   Check an elapsed budget", dark: false)
#bar("Coordinate asynchronous work")
#tag(113, "103   Wait at the outer boundary", dark: false)
#tag(114, "104   Collect two pending results", dark: false)
#tag(115, "105   Observe an asynchronous failure", dark: false)
#tag(116, "106   Wait for a worker thread", dark: false)
#tag(117, "107   Count across threads", dark: false)
#tag(118, "108   Protect a pair of updates", dark: false)

#foot(7)

#mast("Programs", "Chapter index  /  7", 8)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, false),(8, true),(9, false),(10, false),))
#bar("Calculate within bounds")
#tag(119, "109   Widen before adding", dark: false)
#tag(120, "110   Check a length before adding", dark: false)
#tag(121, "111   Round a negative measurement", dark: false)
#tag(122, "112   Compare approximate readings", dark: false)
#tag(123, "113   Unpack two bytes explicitly", dark: false)
#tag(124, "114   Wrap a cursor backwards", dark: false)
#bar("Reshape collections")
#tag(125, "115   Construct while filtering", dark: false)
#tag(126, "116   Pair parallel columns", dark: false)
#tag(127, "117   Initialize independent cells", dark: false)
#tag(128, "118   Reverse a copy or the source", dark: false)
#tag(129, "119   Remove runs of repeated values", dark: false)
#tag(130, "120   Sort by a derived key", dark: false)
#bar("Define operations on a type")
#tag(131, "121   Give a value a display spelling", dark: false)
#tag(132, "122   Expose indexed reads and writes", dark: false)
#tag(133, "123   Validate a property update", dark: false)
#tag(134, "124   Iterate over a custom range", dark: false)
#tag(135, "125   Support indexed traversal", dark: false)
#tag(136, "126   Define identity for a lookup", dark: false)

#foot(8)

#mast("Programs", "Chapter index  /  8", 9)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, false),(8, false),(9, true),(10, false),))
#bar("Read unfamiliar declarations")
#tag(137, "127   Recognize the same identifier", dark: false)
#tag(138, "128   Give a local calculation scope", dark: false)
#tag(139, "129   Supply field defaults", dark: false)
#tag(140, "130   Make a return value optional to use", dark: false)
#tag(141, "131   Declare a later procedure", dark: false)
#tag(142, "132   Visit unlike fields", dark: false)
#bar("Build text and URLs")
#tag(143, "133   Append to one string", dark: false)
#tag(144, "134   Keep a final empty line", dark: false)
#tag(145, "135   Remove only a real suffix", dark: false)
#tag(146, "136   Encode a query value", dark: false)
#tag(147, "137   Read repeated query keys", dark: false)
#tag(148, "138   Separate URL components", dark: false)
#bar("Manage a directory of files")
#tag(149, "139   Normalize a relative path", dark: false)
#tag(150, "140   List matching files in order", dark: false)
#tag(151, "141   Traverse nested directories", dark: false)
#tag(152, "142   Copy a file before changing it", dark: false)
#tag(153, "143   Append instead of replacing", dark: false)
#tag(154, "144   Measure stored bytes", dark: false)

#foot(9)

#mast("Programs", "Chapter index  /  9", 10)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, false),(8, false),(9, false),(10, true),))
#bar("Combine operations in a program")
#tag(155, "145   Tally normalized tags", dark: false)
#tag(156, "146   Sum a sliding window", dark: false)
#tag(157, "147   Import rows with line numbers", dark: false)
#tag(158, "148   Rank a grouped report", dark: false)
#tag(159, "149   Validate all changes before writing", dark: false)
#tag(160, "150   Separate parsing from presentation", dark: false)
#bar("Write a command-line tool")
#tag(161, "151   Accept exactly one argument", dark: false)
#tag(162, "152   Read a numeric option", dark: false)
#tag(163, "153   Distinguish a blank line from EOF", dark: false)
#tag(164, "154   Stream numbered lines", dark: false)
#tag(165, "155   Keep diagnostics off the data stream", dark: false)
#tag(166, "156   Stop without an extra read", dark: false)
#bar("Validate records from a pipe")
#tag(167, "157   Split settings at one delimiter", dark: false)
#tag(168, "158   Require a fixed CSV width", dark: false)
#tag(169, "159   Enforce a JSON Lines schema", dark: false)
#tag(170, "160   Deduplicate after normalization", dark: false)
#tag(171, "161   Keep the most recent records", dark: false)
#tag(172, "162   Commit a complete order batch", dark: false)

#foot(10)

#mast("001   /   Bind values and branch", "Keep a starting balance", 11)
#cap("main.nim")
#listing("const pack = 6\nlet cartons = 3\nvar stock = pack * cartons\nlet opening = stock\ninc stock, 2\necho opening, \" -> \", stock", dark: true)
#output("18 -> 20")
#bar("Read the code")
#listing("let opening = stock", dark: false)
#text("This binds the current integer, 18. Later writes to ")#word("stock")#text(" cannot change that snapshot.")

#listing("inc stock, 2", dark: false)
#text("Command syntax omits the parentheses. ")#word("inc(stock, 2)")#text(" updates the variable in place. The comma still separates arguments.")

#note[#text("Use ")#word("const")#text(" for a value the compiler must compute. A ")#word("let")#text(" initializer can run at runtime. Use ")#word("var")#text(" for a binding you need to update. A ")#word("let")#text(" holding a reference can still lead to mutable data.")]
#bar("Change one line")
#listing("inc stock, 2", dark: false)
#cap("With")
#listing("dec stock, pack", dark: true)
#output("18 -> 12", label: "Now")
#text("Removing a whole carton changes only the running count.")

#bar("Compiler check · rejected")
#listing("let stock = pack * cartons", dark: true)
#output("immutable", label: "Error")
#text("The mutating call requires a writable first argument. The initializer is legal either way.")

#cap("Use instead")
#listing("var stock = pack * cartons", dark: false)
#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(65, "Also  ·  Share an object by identity", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, true),(12, false),(13, false),(14, false),(15, false),(16, false),))

#foot(11)

#mast("002   /   Bind values and branch", "Choose a value lazily", 12)
#cap("main.nim")
#listing("let sizes = @[0, 7]\nfor n in sizes:\n  let batches =\n    if n == 0: 0\n    else: 1 + (n - 1) div 3\n  echo n, \": \", batches", dark: true)
#output("0: 0\n7: 3")
#bar("Read the code")
#listing("let batches =", dark: false)
#text("The indented ")#word("if")#text(" supplies one value per iteration. Both branches return integers; a value-producing ")#word("if")#text(" needs a fallback.")

#listing("1 + (n - 1) div 3", dark: false)
#text("Set aside one item, count complete groups among the rest and add one. For seven items the groups hold 3, 3 and 1.")

#note[#text("Only the selected branch runs. At zero the other formula would give 1 because integer division truncates toward zero. To guard an index, use the same idea in ")#word("xs.len > 0 and xs[0] > 0")#text(".")]
#bar("Change one line")
#listing("else: 1 + (n - 1) div 3", dark: false)
#cap("With")
#listing("else: n div 3", dark: true)
#output("0: 0\n7: 2", label: "Now")
#text("Floor division on positive inputs counts only full batches. The last item now has no batch.")

#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(53, "Also  ·  Require a complete integer", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, false),(12, true),(13, false),(14, false),(15, false),(16, false),))

#foot(12)

#mast("003   /   Bind values and branch", "Classify a status code", 13)
#cap("main.nim")
#listing("let status = 304\nlet action = case status\n  of 200..299: \"store\"\n  of 304: \"reuse\"\n  of 408, 429: \"retry\"\n  else: \"report\"\necho action", dark: true)
#output("reuse")
#bar("Read the code")
#listing("of 200..299: \"store\"", dark: false)
#text("Both endpoints belong to this interval. Each label covers distinct values and the selected branch ends without a ")#word("break")#text(".")

#listing("of 408, 429: \"retry\"", dark: false)
#text("A comma lists separate alternatives. This branch does not cover the codes between 408 and 429.")

#note[#text("Use ")#word("case")#text(" for a partition of one value. For an enum, list all members and omit ")#word("else")#text(" so a new member forces a review. Use ")#word("if")#text(" and ")#word("elif")#text(" when the first matching predicate should win.")]
#bar("Change one line")
#listing("let status = 304", dark: false)
#cap("With")
#listing("let status = 420", dark: true)
#output("report", label: "Now")
#text("The code lies between two retry codes but matches neither.")

#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(27, "Also  ·  Attach data to each case", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, false),(12, false),(13, true),(14, false),(15, false),(16, false),))

#foot(13)

#mast("004   /   Bind values and branch", "Stop at a sentinel", 14)
#cap("main.nim")
#listing("let readings = [3, -1, 4, 0, 9]\nvar total = 0\nfor i, x in readings:\n  if x == 0: break\n  if x < 0: continue\n  total += x\n  echo i, \": \", total", dark: true)
#output("0: 3\n2: 7")
#bar("Read the code")
#listing("for i, x in readings:", dark: false)
#text("The two names request index and item via ")#word("pairs")#text(". This array starts at index zero. ")#word("for x in readings")#text(" would use ")#word("items")#text(" instead.")

#listing("if x < 0: continue", dark: false)
#text("Skip the rest of this iteration. The next valid reading still has its original index, 2.")

#note[#word("break")#text(" exits the nearest loop, so 9 never enters the sum. To leave several nested loops together, give an enclosing ")#word("block")#text(" a name and break to that name.")]
#bar("Change one line")
#listing("if x == 0: break", dark: false)
#cap("With")
#listing("if x == 0: continue", dark: true)
#output("0: 3\n2: 7\n4: 16", label: "Now")
#text("Zero now means a missing reading rather than the end of the stream.")

#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(71, "Also  ·  Yield values on demand", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, false),(12, false),(13, false),(14, true),(15, false),(16, false),))

#foot(14)

#mast("005   /   Bind values and branch", "Walk up to a boundary", 15)
#cap("main.nim")
#listing("let line = \"team:blue\"\nvar i = 0\nwhile i < line.len and line[i] != ':':\n  inc i\necho i, \" \", line[0 ..< i]", dark: true)
#output("4 team")
#bar("Read the code")
#listing("i < line.len and line[i] != ':'", dark: false)
#word("and")#text(" checks the left operand first. At the end it skips the index operation, which would otherwise be out of bounds.")

#listing("line[0 ..< i]", dark: false)
#text("The slice includes byte zero and excludes byte ")#word("i")#text(". With a leading colon the result would be the empty string.")

#note[#text("Keep the cursor on the first byte you have not consumed. On exit that position is either the delimiter or the length. For a fixed delimiter alone ")#word("find")#text(" is shorter; a loop can also track escapes or quotes.")]
#bar("Change one line")
#listing("let line = \"team:blue\"", dark: false)
#cap("With")
#listing("let line = \"team\"", dark: true)
#output("4 team", label: "Now")
#text("Both scans stop after four bytes. Check ")#word("i < line.len")#text(" if you need to know whether a colon was actually present.")

#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(30, "Also  ·  Cut a middle section", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, false),(12, false),(13, false),(14, false),(15, true),(16, false),))

#foot(15)

#mast("006   /   Bind values and branch", "Split seconds into parts", 16)
#cap("main.nim")
#listing("let seconds = 125\nlet minutes = seconds div 60\nlet remainder = seconds mod 60\necho minutes, \"m \", remainder, \"s\"", dark: true)
#output("2m 5s")
#bar("Read the code")
#listing("seconds div 60", dark: false)
#text("Integer division discards the fractional part toward zero. Use ")#word("/")#text(" for a floating-point quotient.")

#listing("seconds mod 60", dark: false)
#text("The remainder satisfies ")#word("seconds == 60 * minutes + remainder")#text(" here. A nonzero remainder has the sign of the dividend.")

#note[#text("This display expects a nonnegative duration. Check your domain before using a remainder as an index, and reject zero divisors before evaluating either operation.")]
#bar("Change one line")
#listing("let seconds = 125", dark: false)
#cap("With")
#listing("let seconds = -125", dark: true)
#output("-2m -5s", label: "Now")
#text("Both components become negative. For a clock display decide how to handle the sign before splitting the magnitude.")

#rule()
#tag(174, "Choose  ·  Bind values and branch", dark: true)
#tag(2, "Chapter index  ·  Bind values and branch", dark: false)
#tag(202, "Write  ·  Count partially filled crates", dark: false)
#tag(18, "Also  ·  Return two named results", dark: false)
#tag(256, "Syntax  ·  Bind values and branch", dark: false)
#rail(((11, false),(12, false),(13, false),(14, false),(15, false),(16, true),))

#foot(16)

#mast("007   /   Design a procedure", "Name an optional argument", 17)
#cap("main.nim")
#listing("proc label(name: string; n = 1;\n           unit = \"pc\"): string =\n  name & \": \" & $n & \" \" & unit\n\necho \"ink\".label(unit = \"ml\")", dark: true)
#output("ink: 1 ml")
#bar("Read the code")
#listing("unit = \"pc\"", dark: false)
#text("The default gives ")#word("unit")#text(" a string type. Naming this parameter at the call lets us skip ")#word("n")#text(" without repeating its default.")

#listing("\"ink\".label(unit = \"ml\")", dark: false)
#text("Dot syntax places the receiver first: ")#word("label(\"ink\", unit = \"ml\")")#text(". The procedure need not belong to the string type.")

#note[#text("The last expression supplies the result. ")#word("$n")#text(" formats an integer and ")#word("&")#text(" concatenates strings. Use named arguments to make quantities and flags legible, especially when adjacent parameters have the same type.")]
#bar("Change one line")
#listing("echo \"ink\".label(unit = \"ml\")", dark: false)
#cap("With")
#listing("echo label(\"ink\", 5)", dark: true)
#output("ink: 5 pc", label: "Now")
#text("The second positional argument now binds to ")#word("n")#text("; ")#word("unit")#text(" takes its default.")

#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(21, "Also  ·  Pick an overload by type", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, true),(18, false),(19, false),(20, false),(21, false),(22, false),))

#foot(17)

#mast("008   /   Design a procedure", "Return two named results", 18)
#cap("main.nim")
#listing("proc splitTime(t: int): tuple[\n    mins, secs: int] =\n  result.mins = t div 60\n  result.secs = t mod 60\n\nlet (m, s) = splitTime(93)\necho m, \":\", s", dark: true)
#output("1:33")
#bar("Read the code")
#listing("tuple[", dark: false)
#text("The return type names two integer fields. A caller keeping the tuple as ")#word("let span = splitTime(93)")#text(" can read ")#word("span.secs")#text(" directly.")

#listing("let (m, s) = splitTime(93)", dark: false)
#text("Unpacking follows position, regardless of the local names. The call runs once.")

#note[#word("result")#text(" is the implicit return variable of a procedure with a result type. Assign its fields and fall through, or return a tuple such as ")#word("(t div 60, t mod 60)")#text(" in one expression.")]
#bar("Change one line")
#listing("let (m, s) = splitTime(93)", dark: false)
#cap("With")
#listing("let (s, m) = splitTime(93)", dark: true)
#output("33:1", label: "Now")
#text("Swapping equally typed bindings compiles. The field names on the result make this mistake easier to avoid.")

#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(24, "Also  ·  Index by a meaningful name", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, false),(18, true),(19, false),(20, false),(21, false),(22, false),))

#foot(18)

#mast("009   /   Design a procedure", "Update only on success", 19)
#cap("main.nim")
#listing("proc take(left: var int; n: int): bool =\n  if n < 0 or n > left: return false\n  left -= n\n  result = true\n\nvar stock = 5\nlet ok = take(stock, 5)\necho ok, \" \", stock", dark: true)
#output("true 0")
#bar("Read the code")
#listing("left: var int", dark: false)
#word("left")#text(" names the caller's writable storage. A literal or a ")#word("let")#text(" binding cannot supply this parameter.")

#listing("if n < 0 or n > left: return false", dark: false)
#text("The guard exits before the subtraction. Asking for exactly the available amount is valid.")

#note[#text("Use a ")#word("var")#text(" parameter when changing the caller is part of the contract. Here the boolean reports whether that happened. To intentionally ignore a returned value, write ")#word("discard take(stock, 1)")#text(".")]
#bar("Change one line")
#listing("let ok = take(stock, 5)", dark: false)
#cap("With")
#listing("let ok = take(stock, 6)", dark: true)
#output("false 5", label: "Now")
#text("The request fails and all five units remain available.")

#bar("Compiler check · rejected")
#listing("let stock = 5", dark: true)
#output("immutable", label: "Error")
#text("A caller must allow mutation even when the procedure might return early.")

#cap("Use instead")
#listing("var stock = 5", dark: false)
#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(67, "Also  ·  Return a writable slot", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, false),(18, false),(19, true),(20, false),(21, false),(22, false),))

#foot(19)

#mast("010   /   Design a procedure", "Read arrays and sequences", 20)
#cap("main.nim")
#listing("func sum(xs: openArray[int]): int =\n  for x in xs: result += x\n\nlet row = [4, 7, 9, 3]\necho sum(@[5, 6])\necho sum(row.toOpenArray(1, 2))", dark: true)
#output("11\n16")
#bar("Read the code")
#listing("xs: openArray[int]", dark: false)
#text("This parameter accepts arrays and sequences of integers. Inside the function the first element has index zero regardless of the original bounds.")

#listing("row.toOpenArray(1, 2)", dark: false)
#text("Both indices are inclusive. The call reads a window over 7 and 9 without first constructing a sequence slice.")

#note[#text("Pass a view when you only need to read during the call. Return an owned sequence if the data must outlive its source. Here an empty input leaves the default integer ")#word("result")#text(" at zero.")]
#bar("Change one line")
#listing("echo sum(row.toOpenArray(1, 2))", dark: false)
#cap("With")
#listing("echo sum(row)", dark: true)
#output("11\n23", label: "Now")
#text("The same function accepts all four array elements without changing its signature.")

#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(68, "Also  ·  Expose a read-only field", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, false),(18, false),(19, false),(20, true),(21, false),(22, false),))

#foot(20)

#mast("011   /   Design a procedure", "Pick an overload by type", 21)
#cap("main.nim")
#listing("func tag(id: int): string =\n  \"#\" & $id\n\nfunc tag(name: string): string =\n  \"@\" & name\n\necho tag(12)", dark: true)
#output("#12")
#bar("Read the code")
#listing("func tag(id: int): string =", dark: false)
#word("func")#text(" is shorthand for a procedure with the ")#word("noSideEffect")#text(" restriction. It can still build a result using mutable local variables.")

#listing("echo tag(12)", dark: false)
#text("An integer literal matches the integer overload. Conversion to text inside its body happens after overload selection.")

#note[#text("Use overloads for the same operation on different inputs. Two procedures cannot be distinguished by their return types alone. Keep output in the caller when the transformation should be side-effect free.")]
#bar("Change one line")
#listing("echo tag(12)", dark: false)
#cap("With")
#listing("echo tag(\"12\")", dark: true)
#output("@12", label: "Now")
#text("Quoting the digits makes the argument a string. The other body now supplies the prefix.")

#bar("Compiler check · rejected")
#listing("echo id", dark: true)
#output("side effects", label: "Error")
#text("Printing from a function violates its effect contract. Keep the formatting expression and print at the call site.")

#cap("Use instead")
#listing("\"#\" & $id", dark: false)
#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(82, "Also  ·  Dispatch on runtime type", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, false),(18, false),(19, false),(20, false),(21, true),(22, false),))

#foot(21)

#mast("012   /   Design a procedure", "Accept a list of arguments", 22)
#cap("main.nim")
#listing("import std/strutils\n\nproc path(parts: varargs[string, `$`]):\n    string =\n  parts.join(\"/\")\n\necho path(\"items\", 14, \"size\")", dark: true)
#output("items/14/size")
#bar("Read the code")
#listing("varargs[string, `$`]", dark: false)
#text("Extra arguments are gathered for the call. The second parameter names the conversion to apply to arguments such as the integer 14. Backticks let an operator act as a name.")

#listing("parts.join(\"/\")", dark: false)
#word("join")#text(" puts a separator between consecutive strings. It adds nothing at the beginning or end on its own.")

#note[#text("Use ")#word("varargs")#text(" for a convenient list at the call site. For an existing buffer, ")#word("openArray")#text(" usually says enough. This builds a display label; filesystem paths have platform-specific joining rules.")]
#bar("Change one line")
#listing("echo path(\"items\", 14, \"size\")", dark: false)
#cap("With")
#listing("echo path(\"items\", \"\", \"size\")", dark: true)
#output("items//size", label: "Now")
#text("The empty part still occupies a position, so two separators meet.")

#rule()
#tag(175, "Choose  ·  Design a procedure", dark: true)
#tag(2, "Chapter index  ·  Design a procedure", dark: false)
#tag(203, "Write  ·  Sum only valid readings", dark: false)
#tag(50, "Also  ·  Format a report row", dark: false)
#tag(257, "Syntax  ·  Design a procedure", dark: false)
#rail(((17, false),(18, false),(19, false),(20, false),(21, false),(22, true),))

#foot(22)

#mast("013   /   Model records and states", "Copy a value object", 23)
#cap("main.nim")
#listing("type Ticket = object\n  title: string\n  votes: int\n\nlet first = Ticket(title: \"Map\")\nvar draft = first\ninc draft.votes\necho first.votes, \" \", draft.votes", dark: true)
#output("0 1")
#bar("Read the code")
#listing("Ticket(title: \"Map\")", dark: false)
#text("The constructor names the field being set. With no explicit initializer for ")#word("votes")#text(", its integer default is zero.")

#listing("var draft = first", dark: false)
#text("This creates another value. Changing the copy's counter leaves ")#word("first")#text(" intact. If a field were a ")#word("ref")#text(", both records could still reach the same referent.")

#note[#text("Keep independent state in ordinary objects. A constructor lists data but does not check a business rule such as a nonempty title. Put validation in a procedure and hide the fields in a module when needed.")]
#bar("Change one line")
#listing("inc draft.votes", dark: false)
#cap("With")
#listing("draft.votes = first.votes + 4", dark: true)
#output("0 4", label: "Now")
#text("The calculation reads from the original, but only the new record is written.")

#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(66, "Also  ·  Find sharing inside a copy", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, true),(24, false),(25, false),(26, false),(27, false),(28, false),))

#foot(23)

#mast("014   /   Model records and states", "Index by a meaningful name", 24)
#cap("main.nim")
#listing("type Size = enum small, medium, large\nlet prices: array[Size, int] =\n  [150, 200, 260]\nlet choice = medium\necho choice, \" \", prices[choice]", dark: true)
#output("medium 200")
#bar("Read the code")
#listing("array[Size, int]", dark: false)
#text("The index type fixes the array's bounds. A dense three-member enum supplies exactly three positions in declaration order.")

#listing("prices[choice]", dark: false)
#text("Pass a ")#word("Size")#text(" directly. Its ordinal position selects a price; ")#word("ord(medium)")#text(" happens to be 1 here.")

#note[#text("Use a dense enum to make every choice have a slot. Reordering the enum changes how positional data lines up. For sparse or changing keys, use a table instead.")]
#bar("Change one line")
#listing("let choice = medium", dark: false)
#cap("With")
#listing("let choice = large", dark: true)
#output("large 260", label: "Now")
#text("The last enum member reads the last slot without an index conversion.")

#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(25, "Also  ·  Combine small sets of flags", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, false),(24, true),(25, false),(26, false),(27, false),(28, false),))

#foot(24)

#mast("015   /   Model records and states", "Combine small sets of flags", 25)
#cap("main.nim")
#listing("type Right = enum read, edit, share\nvar mine: set[Right] = {read}\nmine.incl edit\nlet needed = {read, edit}\necho needed <= mine, \" \", share in mine", dark: true)
#output("true false")
#bar("Read the code")
#listing("mine.incl edit", dark: false)
#text("A built-in set records each member once. Adding an existing member has no further effect. ")#word("excl")#text(" clears that membership.")

#listing("needed <= mine", dark: false)
#text("Subset comparison asks whether every required right is present. ")#word("in")#text(" tests just one member.")

#note[#text("For small ordinal domains the set is a compact bitset. Use ")#word("+")#text(" for union, ")#word("*")#text(" for intersection and ")#word("-")#text(" for difference. A large or string-valued domain calls for a different representation.")]
#bar("Change one line")
#listing("mine.incl edit", dark: false)
#cap("With")
#listing("mine.incl share", dark: true)
#output("false true", label: "Now")
#text("Sharing is now allowed, but the required pair still lacks editing.")

#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(39, "Also  ·  Keep the first occurrence", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, false),(24, false),(25, true),(26, false),(27, false),(28, false),))

#foot(25)

#mast("016   /   Model records and states", "Keep units distinct", 26)
#cap("main.nim")
#listing("type Cents = distinct int\nproc `+`(a, b: Cents): Cents {.borrow.}\n\nlet cost = Cents(175)\nlet fee = Cents(25)\necho int(cost + fee)", dark: true)
#output("200")
#bar("Read the code")
#listing("distinct int", dark: false)
#text("The representation comes from ")#word("int")#text(" but an ordinary integer is not automatically an amount of money. A type alias alone would preserve interchangeability.")

#listing("{.borrow.}", dark: false)
#text("Reuse the underlying addition for this signature. Backticks declare an operator, and the return type keeps the sum in cents.")

#note[#text("Convert explicitly at input and output. Borrow only the operations that make sense for the unit. The underlying arithmetic still has finite range; a distinct type does not check an amount's validity.")]
#bar("Change one line")
#listing("let fee = Cents(25)", dark: false)
#cap("With")
#listing("let fee = Cents(-25)", dark: true)
#output("150", label: "Now")
#text("Negative values are still representable. The operation now applies a discount.")

#bar("Compiler check · rejected")
#listing("let fee = 25", dark: true)
#output("type mismatch", label: "Error")
#text("The borrowed overload accepts two ")#word("Cents")#text(" values. Wrap an integer only after identifying its unit.")

#cap("Use instead")
#listing("let fee = Cents(25)", dark: false)
#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(83, "Also  ·  Tie inputs to one type", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, false),(24, false),(25, false),(26, true),(27, false),(28, false),))

#foot(26)

#mast("017   /   Model records and states", "Attach data to each case", 27)
#cap("main.nim")
#listing("type\n  Kind = enum hit, miss\n  Lookup = object\n    case kind: Kind\n    of hit: value: int\n    of miss: reason: string\n\nlet r = Lookup(kind: hit, value: 0)\ncase r.kind\nof hit: echo \"found \", r.value\nof miss: echo r.reason", dark: true)
#output("found 0")
#bar("Read the code")
#listing("case kind: Kind", dark: false)
#text("The discriminator selects the available fields. A successful zero and a failed lookup have different shapes.")

#listing("of hit: echo \"found \", r.value", dark: false)
#text("Read the payload only in its active branch. Reading an inactive field can raise ")#word("FieldDefect")#text(" with checks enabled.")

#note[#text("Build a complete value for the desired branch. To change variants, replace the whole object instead of assigning a new discriminator and then trying to repair its fields.")]
#bar("Change one line")
#listing("let r = Lookup(kind: hit, value: 0)", dark: false)
#cap("With")
#listing("let r = Lookup(kind: miss, reason: \"gone\")", dark: true)
#output("gone", label: "Now")
#text("The same exhaustive case now selects the string payload.")

#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(59, "Also  ·  Return a possible index", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, false),(24, false),(25, false),(26, false),(27, true),(28, false),))

#foot(27)

#mast("018   /   Model records and states", "Validate a bounded integer", 28)
#cap("main.nim")
#listing("type Percent = range[0..100]\nproc display(n: int): string =\n  if n < low(Percent) or n > high(Percent):\n    return \"invalid\"\n  let p = Percent(n)\n  $p & \"%\"\n\necho display(100)", dark: true)
#output("100%")
#bar("Read the code")
#listing("range[0..100]", dark: false)
#text("The endpoints 0 and 100 both belong to the type. Use ")#word("low")#text(" and ")#word("high")#text(" to query the bounds instead of repeating them in the guard.")

#listing("let p = Percent(n)", dark: false)
#text("The guard proves that this runtime conversion fits. With range checks on, converting an out-of-range variable could otherwise raise ")#word("RangeDefect")#text(".")

#note[#text("Validate external input before narrowing it. A range documents the stored value; it does not make every intermediate arithmetic result fit back into that range.")]
#bar("Change one line")
#listing("echo display(100)", dark: false)
#cap("With")
#listing("echo display(101)", dark: true)
#output("invalid", label: "Now")
#text("The high endpoint is accepted, but the next integer exits before conversion.")

#rule()
#tag(176, "Choose  ·  Model records and states", dark: true)
#tag(2, "Chapter index  ·  Model records and states", dark: false)
#tag(204, "Write  ·  Require every permission", dark: false)
#tag(53, "Also  ·  Require a complete integer", dark: false)
#tag(258, "Syntax  ·  Model records and states", dark: false)
#rail(((23, false),(24, false),(25, false),(26, false),(27, false),(28, true),))

#foot(28)

#mast("019   /   Edit a sequence", "Reserve room or create slots", 29)
#cap("main.nim")
#listing("var ids = newSeqOfCap[int](4)\necho ids.len\nids.add 7\necho ids", dark: true)
#output("0\n@[7]")
#bar("Read the code")
#listing("newSeqOfCap[int](4)", dark: false)
#text("Ask for storage for four integers without adding any. An indexed assignment to slot zero would be premature.")

#listing("ids.add 7", dark: false)
#text("Append a new element at the old length. Brackets after ")#word("@")#text(" in the printed value distinguish a sequence from an array.")

#note[#text("Reserve when the final size is an estimate and each accepted item will be appended. Allocate a length when the next operation will fill existing positions by index.")]
#bar("Change one line")
#listing("var ids = newSeqOfCap[int](4)", dark: false)
#cap("With")
#listing("var ids = newSeq[int](4)", dark: true)
#output("4\n@[0, 0, 0, 0, 7]", label: "Now")
#text("Four default-initialized integers already exist, so the append writes a fifth.")

#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(34, "Also  ·  Reuse a working buffer", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, true),(30, false),(31, false),(32, false),(33, false),(34, false),))

#foot(29)

#mast("020   /   Edit a sequence", "Cut a middle section", 30)
#cap("main.nim")
#listing("let row = @[10, 20, 30, 40]\nvar middle = row[1 .. ^2]\nmiddle[0] = 9\necho middle, \" \", row[1]", dark: true)
#output("@[9, 30] 20")
#bar("Read the code")
#listing("row[1 .. ^2]", dark: false)
#text("Start at index 1. Count two positions back from the end for the inclusive upper bound. ")#word("^1")#text(" is the last element.")

#listing("middle[0] = 9", dark: false)
#text("Slicing produces a new sequence of the selected integers. Its first element has index zero; writing there leaves the source unchanged.")

#note[#text("Check the length before dropping fixed prefixes or suffixes. A materialized slice costs space proportional to the number of elements. Use ")#word("toOpenArray")#text(" when a consumer only needs a temporary window.")]
#bar("Change one line")
#listing("var middle = row[1 .. ^2]", dark: false)
#cap("With")
#listing("var middle = row[1 ..< ^2]", dark: true)
#output("@[9] 20", label: "Now")
#text("Excluding the second-last position removes 30 from the window.")

#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(20, "Also  ·  Read arrays and sequences", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, false),(30, true),(31, false),(32, false),(33, false),(34, false),))

#foot(30)

#mast("021   /   Edit a sequence", "Remove a slot", 31)
#cap("main.nim")
#listing("var jobs = @[8, 2, 7, 4]\njobs.delete(1)\necho jobs\nlet next = jobs.pop()\necho next, \" \", jobs.len", dark: true)
#output("@[8, 7, 4]\n4 2")
#bar("Read the code")
#listing("jobs.delete(1)", dark: false)
#text("Remove the element at index 1. Later values move left to preserve their order. Removing near the front of a long sequence can be expensive.")

#listing("jobs.pop()", dark: false)
#text("Take the last item and shorten the sequence. Check for a nonempty sequence first when the size is unknown.")

#note[#text("Choose ")#word("delete")#text(" when surviving positions must retain their relative order. Choose ")#word("del")#text(" for an unordered pool where the last element can fill the hole. Neither operation accepts an invalid position.")]
#bar("Change one line")
#listing("jobs.delete(1)", dark: false)
#cap("With")
#listing("jobs.del(1)", dark: true)
#output("@[8, 4, 7]\n7 2", label: "Now")
#text("The last job takes the removed slot. Now 7 is last and will be popped first.")

#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(74, "Also  ·  Drain a queue in order", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, false),(30, false),(31, true),(32, false),(33, false),(34, false),))

#foot(31)

#mast("022   /   Edit a sequence", "Write through the loop variable", 32)
#cap("main.nim")
#listing("var scores = @[2, 5, 9]\nfor score in scores.mitems:\n  score = min(score + 1, 9)\necho scores", dark: true)
#output("@[3, 6, 9]")
#bar("Read the code")
#listing("scores.mitems", dark: false)
#text("Each iteration supplies a writable element of ")#word("scores")#text(". Plain ")#word("items")#text(" provides no such write access.")

#listing("score = min(score + 1, 9)", dark: false)
#text("Read the old score before overwriting it. The upper bound prevents the last score from increasing.")

#note[#text("Use ")#word("mpairs")#text(" when the index matters too. While iterating, update elements without changing the container's length. Appending can also relocate storage underneath a borrowed element.")]
#bar("Change one line")
#listing("score = min(score + 1, 9)", dark: false)
#cap("With")
#listing("score = score + 1", dark: true)
#output("@[3, 6, 10]", label: "Now")
#text("The last score now crosses the intended ceiling.")

#bar("Compiler check · rejected")
#listing("for score in scores.items:", dark: true)
#output("cannot be assigned to", label: "Error")
#text("The assignment requires a writable slot. Select ")#word("mitems")#text(" and iterate over a variable.")

#cap("Use instead")
#listing("for score in scores.mitems:", dark: false)
#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(42, "Also  ·  Keep matching elements", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, false),(30, false),(31, false),(32, true),(33, false),(34, false),))

#foot(32)

#mast("023   /   Edit a sequence", "Copy a sequence of strings", 33)
#cap("main.nim")
#listing("let names = @[\"Ada\", \"Ian\"]\nvar draft = names\ndraft[0][0] = 'E'\necho names[0], \" / \", draft[0]", dark: true)
#output("Ada / Eda")
#bar("Read the code")
#listing("var draft = names", dark: false)
#text("A sequence assignment has value semantics in Nim 2.4. The original is used again below, so its observable contents must survive.")

#listing("draft[0][0] = 'E'", dark: false)
#text("Index the sequence first, then the string. Both are values, so even a byte edit is independent in this example.")

#note[#text("Budget for copying the elements when keeping two versions alive. The compiler can move a value on its last use. Copying a sequence of references would copy the handles, not clone their targets.")]
#bar("Change one line")
#listing("draft[0][0] = 'E'", dark: false)
#cap("With")
#listing("draft[0].add \"!\"", dark: true)
#output("Ada / Ada!", label: "Now")
#text("Growing one string also leaves the earlier snapshot alone.")

#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(66, "Also  ·  Find sharing inside a copy", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, false),(30, false),(31, false),(32, false),(33, true),(34, false),))

#foot(33)

#mast("024   /   Edit a sequence", "Reuse a working buffer", 34)
#cap("main.nim")
#listing("var row = @[8, 3, 1]\nrow.setLen(1)\nrow.add [5, 6]\necho row", dark: true)
#output("@[8, 5, 6]")
#bar("Read the code")
#listing("row.setLen(1)", dark: false)
#text("Keep the first element. Truncation removes the suffix from the logical sequence. Do not use an old index into that suffix.")

#listing("row.add [5, 6]", dark: false)
#text("Append both integers. ")#word("add")#text(" accepts a group of compatible elements as well as one element.")

#note[#text("Use ")#word("setLen(0)")#text(" to clear a working sequence for another pass. Growing the length instead exposes new default-initialized slots. Do not infer the reserved capacity from the length.")]
#bar("Change one line")
#listing("row.setLen(1)", dark: false)
#cap("With")
#listing("row.setLen(4)", dark: true)
#output("@[8, 3, 1, 0, 5, 6]", label: "Now")
#text("The fourth slot is initialized to zero before the two additional elements arrive.")

#rule()
#tag(177, "Choose  ·  Edit a sequence", dark: true)
#tag(3, "Chapter index  ·  Edit a sequence", dark: false)
#tag(205, "Write  ·  Drop just the first match", dark: false)
#tag(29, "Also  ·  Reserve room or create slots", dark: false)
#tag(259, "Syntax  ·  Edit a sequence", dark: false)
#rail(((29, false),(30, false),(31, false),(32, false),(33, false),(34, true),))

#foot(34)

#mast("025   /   Look up and group data", "Separate absence from zero", 35)
#cap("main.nim")
#listing("import std/tables\n\nlet stock = {\"tea\": 0}.toTable\nlet key = \"tea\"\necho stock.hasKey(key)\necho stock.getOrDefault(key, 0)", dark: true)
#output("true\n0")
#bar("Read the code")
#listing("{\"tea\": 0}.toTable", dark: false)
#text("The colon pairs a key with a value. ")#word("toTable")#text(" builds a hash table from these pairs.")

#listing("stock.getOrDefault(key, 0)", dark: false)
#text("Return the stored count or the supplied fallback. A lookup here does not insert a missing key.")

#note[#text("If zero means sold out, an absent key may need a different message. Use ")#word("hasKey")#text(" for presence. Read ")#word("stock[key]")#text(" directly only when a miss should raise ")#word("KeyError")#text(" or has been ruled out.")]
#bar("Change one line")
#listing("let key = \"tea\"", dark: false)
#cap("With")
#listing("let key = \"milk\"", dark: true)
#output("false\n0", label: "Now")
#text("The quantity display hides the distinction the first line exposes.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(59, "Also  ·  Return a possible index", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, true),(36, false),(37, false),(38, false),(39, false),(40, false),))

#foot(35)

#mast("026   /   Look up and group data", "Append to a bucket", 36)
#cap("main.nim")
#listing("import std/tables\n\nvar bins = initTable[char, seq[int]]()\nfor n in [3, 4, 7]:\n  let k = if n mod 2 == 0: 'e' else: 'o'\n  bins.mgetOrPut(k, @[]).add n\necho bins['o']", dark: true)
#output("@[3, 7]")
#bar("Read the code")
#listing("initTable[char, seq[int]]()", dark: false)
#text("Declare the key and value types even though no entries exist yet. A key will own a growable sequence of numbers.")

#listing("bins.mgetOrPut(k, @[]).add n", dark: false)
#text("Install an empty sequence on the first visit. The returned ")#word("var")#text(" refers to the stored sequence, so the append reaches the table.")

#note[#text("Use the returned slot immediately. Retaining a reference while inserting other keys is risky because table growth can move entries. Copying into a local ")#word("var")#text(" would give a separate sequence.")]
#bar("Change one line")
#listing("echo bins['o']", dark: false)
#cap("With")
#listing("echo bins['e']", dark: true)
#output("@[4]", label: "Now")
#text("The same loop creates a separate bucket for the even number.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(67, "Also  ·  Return a writable slot", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, false),(36, true),(37, false),(38, false),(39, false),(40, false),))

#foot(36)

#mast("027   /   Look up and group data", "Count repeated words", 37)
#cap("main.nim")
#listing("import std/tables\n\nvar hits = [\"a\", \"b\", \"a\"].toCountTable\nhits.inc(\"b\", 2)\necho hits[\"a\"], \" \", hits[\"b\"]\necho hits[\"c\"]", dark: true)
#output("2 3\n0")
#bar("Read the code")
#listing("toCountTable", dark: false)
#text("Each occurrence contributes one count. The initial counts are 2 for a and 1 for b.")

#listing("hits.inc(\"b\", 2)", dark: false)
#text("Add a weight to the current count. The second argument is an increment, not the new total.")

#note[#text("A missing key reads as zero in a count table. That convention fits a histogram. For records where absence is an error, a regular ")#word("Table")#text(" has a different lookup contract.")]
#bar("Change one line")
#listing("hits.inc(\"b\", 2)", dark: false)
#cap("With")
#listing("hits.inc(\"c\")", dark: true)
#output("2 1\n1", label: "Now")
#text("The new key starts at zero and receives the default increment of one.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(43, "Also  ·  Start a running total", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, false),(36, false),(37, true),(38, false),(39, false),(40, false),))

#foot(37)

#mast("028   /   Look up and group data", "Preserve insertion order", 38)
#cap("main.nim")
#listing("import std/tables\n\nvar prices = initOrderedTable[string, int]()\nprices[\"tea\"] = 4\nprices[\"jam\"] = 2\nprices[\"tea\"] = 5\nfor name, cost in prices:\n  echo name, \" \", cost", dark: true)
#output("tea 5\njam 2")
#bar("Read the code")
#listing("prices[\"tea\"] = 5", dark: false)
#text("Assignment to an existing key replaces its value without moving it to the end.")

#listing("for name, cost in prices:", dark: false)
#text("Pairs arrive in insertion order. Use ")#word("prices.keys")#text(" or ")#word("prices.values")#text(" to traverse just one side.")

#note[#text("Choose an ordered table when first appearance matters. Ordinary hash table iteration is not a presentation order. For alphabetical output, sort a copy of the keys explicitly.")]
#bar("Change one line")
#listing("prices[\"tea\"] = 5", dark: false)
#cap("With")
#listing("prices[\"fig\"] = 5", dark: true)
#output("tea 4\njam 2\nfig 5", label: "Now")
#text("A new key gets a new position. The original tea price survives.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(44, "Also  ·  Break ties in a ranking", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, false),(36, false),(37, false),(38, true),(39, false),(40, false),))

#foot(38)

#mast("029   /   Look up and group data", "Keep the first occurrence", 39)
#cap("main.nim")
#listing("import std/sets\n\nvar seen = initHashSet[string]()\nfor tag in [\"x\", \"y\", \"x\"]:\n  if not seen.containsOrIncl(tag):\n    echo tag", dark: true)
#output("x\ny")
#bar("Read the code")
#listing("seen.containsOrIncl(tag)", dark: false)
#text("This returns whether the tag was already present. If absent, the same operation inserts it.")

#listing("if not seen.containsOrIncl(tag):", dark: false)
#text("Negate the old membership to emit a tag only on its first visit. Traversing the input preserves arrival order.")

#note[#text("The hash set only answers membership questions; no output depends on its traversal order. This takes storage proportional to the number of distinct tags.")]
#bar("Change one line")
#listing("if not seen.containsOrIncl(tag):", dark: false)
#cap("With")
#listing("if seen.containsOrIncl(tag):", dark: true)
#output("x", label: "Now")
#text("The condition now identifies repeat visits. Three copies of a tag would produce two lines.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(25, "Also  ·  Combine small sets of flags", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, false),(36, false),(37, false),(38, false),(39, true),(40, false),))

#foot(39)

#mast("030   /   Look up and group data", "Remove and retrieve a key", 40)
#cap("main.nim")
#listing("import std/tables\n\nvar pending = {7: \"mail\"}.toTable\nvar job: string\nif pending.pop(7, job):\n  echo job\nelse:\n  echo \"missing\"\necho pending.len", dark: true)
#output("mail\n0")
#bar("Read the code")
#listing("var job: string", dark: false)
#text("Allocate a writable destination for the value. Read it in the success branch where the lookup has populated it.")

#listing("pending.pop(7, job)", dark: false)
#text("On a hit the operation both fills the destination and deletes the key. Its boolean result tells the caller which path ran.")

#note[#text("Use this for a one-shot request. If processing can fail and must be retried, consider looking up first and deleting only after successful processing.")]
#bar("Change one line")
#listing("if pending.pop(7, job):", dark: false)
#cap("With")
#listing("if pending.pop(8, job):", dark: true)
#output("missing\n1", label: "Now")
#text("No matching key was consumed. The original request remains pending.")

#rule()
#tag(178, "Choose  ·  Look up and group data", dark: true)
#tag(3, "Chapter index  ·  Look up and group data", dark: false)
#tag(206, "Write  ·  Keep tags in arrival order", dark: false)
#tag(31, "Also  ·  Remove a slot", dark: false)
#tag(260, "Syntax  ·  Look up and group data", dark: false)
#rail(((35, false),(36, false),(37, false),(38, false),(39, false),(40, true),))

#foot(40)

#mast("031   /   Transform and order data", "Project each item", 41)
#cap("main.nim")
#listing("import std/sequtils\n\nlet words = @[\"rim\", \"a\", \"port\"]\nlet widths = words.mapIt(it.len)\necho widths", dark: true)
#output("@[3, 1, 4]")
#bar("Read the code")
#listing("words.mapIt(it.len)", dark: false)
#text("The template supplies ")#word("it")#text(" as the current string. The expression produces one integer for each input, in order.")

#listing("let widths =", dark: false)
#text("The inferred result is a new ")#word("seq[int]")#text(". No element of the source is replaced.")

#note[#text("Use ")#word("mapIt")#text(" for a short projection and ")#word("map")#text(" for an existing procedure. If you will immediately sum the lengths, a loop can accumulate the total without allocating a sequence of widths.")]
#bar("Change one line")
#listing("let widths = words.mapIt(it.len)", dark: false)
#cap("With")
#listing("let widths = words.mapIt(it.len > 2)", dark: true)
#output("@[true, false, true]", label: "Now")
#text("A boolean projection reports one decision per word. It does not filter the words.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(81, "Also  ·  Write a short transformation", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, true),(42, false),(43, false),(44, false),(45, false),(46, false),))

#foot(41)

#mast("032   /   Transform and order data", "Keep matching elements", 42)
#cap("main.nim")
#listing("import std/sequtils\n\nvar scores = @[2, 5, 8, 5]\nlet passing = scores.filterIt(it >= 5)\nscores.keepItIf(it < 5)\necho passing, \" / \", scores", dark: true)
#output("@[5, 8, 5] / @[2]")
#bar("Read the code")
#listing("scores.filterIt(it >= 5)", dark: false)
#text("Collect a separate sequence in the same order. Both occurrences of the boundary value survive.")

#listing("scores.keepItIf(it < 5)", dark: false)
#text("Keep only failures in the original variable. The already computed passing sequence still holds its values.")

#note[#text("Use complementary conditions for a partition. These two operations each traverse the input. A single loop appending to one of two buffers is another option when you need both results.")]
#bar("Change one line")
#listing("scores.keepItIf(it < 5)", dark: false)
#cap("With")
#listing("scores.keepItIf(it <= 5)", dark: true)
#output("@[5, 8, 5] / @[2, 5, 5]", label: "Now")
#text("Both tests include equality now. A score of five appears in both groups.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(32, "Also  ·  Write through the loop variable", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, false),(42, true),(43, false),(44, false),(45, false),(46, false),))

#foot(42)

#mast("033   /   Transform and order data", "Start a running total", 43)
#cap("main.nim")
#listing("import std/sequtils\n\nlet costs = @[4, 7, 2]\nlet left = costs.foldl(a - b, 20)\necho left", dark: true)
#output("7")
#bar("Read the code")
#listing("foldl(a - b, 20)", dark: false)
#text("Start the accumulator ")#word("a")#text(" at 20. Each next cost becomes ")#word("b")#text(". Evaluate from the left: ")#word("((20 - 4) - 7) - 2")#text(".")

#listing("let left =", dark: false)
#text("Keep only the final accumulator. With an explicit starting value an empty sequence would return that value.")

#note[#text("Omitting the seed uses the first element as the initial accumulator and requires a nonempty input. Prefer a loop when a failed debit must stop processing early.")]
#bar("Change one line")
#listing("let left = costs.foldl(a - b, 20)", dark: false)
#cap("With")
#listing("let left = costs.foldl(a - b)", dark: true)
#output("-5", label: "Now")
#text("The first cost becomes the entire starting balance. Only 7 and 2 are then subtracted.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(71, "Also  ·  Yield values on demand", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, false),(42, false),(43, true),(44, false),(45, false),(46, false),))

#foot(43)

#mast("034   /   Transform and order data", "Break ties in a ranking", 44)
#cap("main.nim")
#listing("import std/algorithm\n\ntype Row = tuple[name: string, pts: int]\nvar rows: seq[Row] =\n  @[(\"Jo\", 3), (\"Bo\", 3), (\"Li\", 5)]\nproc rank(a, b: Row): int =\n  result = cmp(b.pts, a.pts)\n  if result == 0:\n    result = cmp(a.name, b.name)\nrows.sort(rank)\nfor r in rows: echo r.name", dark: true)
#output("Li\nBo\nJo")
#bar("Read the code")
#listing("cmp(b.pts, a.pts)", dark: false)
#text("Reverse the operands to put high scores first. ")#word("cmp")#text(" returns a comparison sign without subtracting scores and risking overflow.")

#listing("if result == 0:", dark: false)
#text("Only equal scores require a name comparison. Here Bo comes before Jo despite arriving later.")

#note[#word("sort")#text(" mutates the sequence. Use ")#word("sorted")#text(" for a separate copy. Keep the ordering consistent: comparing a record with itself must give zero.")]
#bar("Change one line")
#listing("result = cmp(a.name, b.name)", dark: false)
#cap("With")
#listing("result = cmp(b.name, a.name)", dark: true)
#output("Li\nJo\nBo", label: "Now")
#text("Only the tied names change order; the primary ranking is untouched.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(76, "Also  ·  Pull the smallest priority", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, false),(42, false),(43, false),(44, true),(45, false),(46, false),))

#foot(44)

#mast("035   /   Transform and order data", "Locate a sorted interval", 45)
#cap("main.nim")
#listing("import std/algorithm\n\nlet xs = [2, 5, 5, 9]\nlet key = 5\nlet lo = xs.lowerBound(key)\nlet hi = xs.upperBound(key)\necho lo, \" \", hi, \" count=\", hi - lo", dark: true)
#output("1 3 count=2")
#bar("Read the code")
#listing("xs.lowerBound(key)", dark: false)
#text("Find the first position whose value is at least the key. An insertion position can equal the length; check before indexing.")

#listing("xs.upperBound(key)", dark: false)
#text("Find the first position strictly greater. All equal items occupy the half-open interval from ")#word("lo")#text(" up to ")#word("hi")#text(".")

#note[#text("Both searches need data ordered consistently with the comparisons. They find boundaries in logarithmic time on this array. Inserting into a sequence at the result can still require shifting the tail.")]
#bar("Change one line")
#listing("let key = 5", dark: false)
#cap("With")
#listing("let key = 10", dark: true)
#output("4 4 count=0", label: "Now")
#text("Both positions are one past the final element. Their difference remains safe to use.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(30, "Also  ·  Cut a middle section", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, false),(42, false),(43, false),(44, false),(45, true),(46, false),))

#foot(45)

#mast("036   /   Transform and order data", "Ask whether any item fails", 46)
#cap("main.nim")
#listing("import std/sequtils\n\nlet sizes: seq[int] = @[3, 0, 7]\necho sizes.anyIt(it == 0)\necho sizes.allIt(it > 0)", dark: true)
#output("true\nfalse")
#bar("Read the code")
#listing("sizes.anyIt(it == 0)", dark: false)
#text("Stop as soon as a zero is found. No sequence of intermediate booleans is needed.")

#listing("sizes.allIt(it > 0)", dark: false)
#text("Stop on the first counterexample. Here the second size disproves the claim that all sizes are positive.")

#note[#text("If an empty batch should fail validation, check ")#word("sizes.len > 0")#text(" as a separate requirement. A universal check on its own finds no failing element in an empty batch.")]
#bar("Change one line")
#listing("let sizes: seq[int] = @[3, 0, 7]", dark: false)
#cap("With")
#listing("let sizes: seq[int] = @[]", dark: true)
#output("false\ntrue", label: "Now")
#text("No zero exists, and no element violates positivity either.")

#rule()
#tag(179, "Choose  ·  Transform and order data", dark: true)
#tag(3, "Chapter index  ·  Transform and order data", dark: false)
#tag(207, "Write  ·  Count a sorted run", dark: false)
#tag(14, "Also  ·  Stop at a sentinel", dark: false)
#tag(261, "Syntax  ·  Transform and order data", dark: false)
#rail(((41, false),(42, false),(43, false),(44, false),(45, false),(46, true),))

#foot(46)

#mast("037   /   Work with text", "Split only once", 47)
#cap("main.nim")
#listing("import std/strutils\n\nlet line = \" name = a=b \"\nlet parts = line.split('=', maxsplit = 1)\nif parts.len == 2:\n  echo parts[0].strip, \":\", parts[1].strip\nelse:\n  echo \"expected a pair\"", dark: true)
#output("name:a=b")
#bar("Read the code")
#listing("maxsplit = 1", dark: false)
#text("Limit the number of cuts, not the number of fields. The second equals sign belongs to the value.")

#listing("parts[0].strip", dark: false)
#text("Remove surrounding whitespace from this field. Interior whitespace survives, and the original line is unchanged.")

#note[#text("Check the field count before indexing. If an empty key is also invalid, check the trimmed key separately. For a run of spaces between words, use ")#word("splitWhitespace")#text(" instead.")]
#bar("Change one line")
#listing("let parts = line.split('=', maxsplit = 1)", dark: false)
#cap("With")
#listing("let parts = line.split('=')", dark: true)
#output("expected a pair", label: "Now")
#text("Cutting at both signs produces three fields, so the shape check fails.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(57, "Also  ·  Read a quoted row", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, true),(48, false),(49, false),(50, false),(51, false),(52, false),))

#foot(47)

#mast("038   /   Work with text", "Locate the final delimiter", 48)
#cap("main.nim")
#listing("import std/strutils\n\nlet key = \"book.section.title\"\nlet p = key.rfind('.')\nlet leaf = if p < 0: key\n           else: key.substr(p + 1)\necho leaf", dark: true)
#output("title")
#bar("Read the code")
#listing("key.rfind('.')", dark: false)
#text("Return the byte index of the last matching character. A negative result denotes a miss, not a usable index.")

#listing("key.substr(p + 1)", dark: false)
#text("Start just after the delimiter and keep the rest. A trailing dot therefore gives an empty leaf.")

#note[#text("Choose the direction based on which side can contain another delimiter. Here the final component matters. A path extension has additional rules, so use the path library for filenames.")]
#bar("Change one line")
#listing("let p = key.rfind('.')", dark: false)
#cap("With")
#listing("let p = key.find('.')", dark: true)
#output("section.title", label: "Now")
#text("Starting after the first dot preserves the remaining two components together.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(102, "Also  ·  Separate a filename", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, false),(48, true),(49, false),(50, false),(51, false),(52, false),))

#foot(48)

#mast("039   /   Work with text", "Normalize a label", 49)
#cap("main.nim")
#listing("import std/strutils\n\nlet raw = \"Kit  A\"\nlet key = raw.toLowerAscii.replace(' ', '-')\necho key, \" \", key.startsWith(\"kit-\")", dark: true)
#output("kit--a true")
#bar("Read the code")
#listing("raw.toLowerAscii", dark: false)
#text("Only ASCII letters change case. The call returns a string; ")#word("raw")#text(" retains its original spelling.")

#listing("replace(' ', '-')", dark: false)
#text("Replace each literal space independently. No step here collapses repeated separators.")

#note[#text("This policy fits narrow ASCII identifiers. To collapse runs of whitespace, split into words and rejoin them. Decide separately how to handle non-ASCII letters and collisions between normalized keys.")]
#bar("Change one line")
#listing("let key = raw.toLowerAscii.replace(' ', '-')", dark: false)
#cap("With")
#listing("let key = raw.splitWhitespace.join(\"-\")", dark: true)
#output("Kit-A false", label: "Now")
#text("Splitting collapsed the spaces, but dropping the lowercasing step also broke the case-sensitive prefix test.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(52, "Also  ·  Walk Unicode code points", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, false),(48, false),(49, true),(50, false),(51, false),(52, false),))

#foot(49)

#mast("040   /   Work with text", "Format a report row", 50)
#cap("main.nim")
#listing("import std/strformat\n\nlet id = 23\nlet price = 7.5\necho fmt\"#{id:04}  {price:.2f}\"", dark: true)
#output("#0023  7.50")
#bar("Read the code")
#listing("{id:04}", dark: false)
#text("Inside a format string the expression precedes the colon. A zero pad and a width of four give two leading zeroes here.")

#listing("{price:.2f}", dark: false)
#text("Render a fixed-point number with two fractional digits. The numeric variable itself is unchanged.")

#note[#text("Width is a minimum, not a truncation limit. Double the braces to print literal braces. For a simple concatenation with no formatting policy, ")#word("&")#text(" and ")#word("$")#text(" may be enough.")]
#bar("Change one line")
#listing("let id = 23", dark: false)
#cap("With")
#listing("let id = 12345", dark: true)
#output("#12345  7.50", label: "Now")
#text("A wider identifier consumes five columns rather than losing its leading digit.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(22, "Also  ·  Accept a list of arguments", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, false),(48, false),(49, false),(50, true),(51, false),(52, false),))

#foot(50)

#mast("041   /   Work with text", "Distinguish bytes and runes", 51)
#cap("main.nim")
#listing("import std/unicode\n\nlet word = \"café\"\necho word.len, \" bytes\"\necho word.runeLen, \" runes\"\necho ord(word[^1])", dark: true)
#output("5 bytes\n4 runes\n169")
#bar("Read the code")
#listing("word.runeLen", dark: false)
#text("Count Unicode code points in this UTF-8 text. The final precomposed letter occupies one code point but two bytes.")

#listing("ord(word[^1])", dark: false)
#text("String indexing yields a ")#word("char")#text(", one byte. Decimal 169 here is the trailing byte of the encoded letter, not the letter's code point.")

#note[#text("Use byte offsets for protocols and ASCII delimiters. A random byte slice can cut a UTF-8 sequence. A user-perceived character can also contain several code points, so neither count measures display columns.")]
#bar("Change one line")
#listing("let word = \"café\"", dark: false)
#cap("With")
#listing("let word = \"cafe\"", dark: true)
#output("4 bytes\n4 runes\n101", label: "Now")
#text("In the all-ASCII word the counts agree and the last byte identifies an entire letter.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(52, "Also  ·  Walk Unicode code points", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, false),(48, false),(49, false),(50, false),(51, true),(52, false),))

#foot(51)

#mast("042   /   Work with text", "Walk Unicode code points", 52)
#cap("main.nim")
#listing("import std/unicode\n\nlet text = \"Aλ\"\nif validateUtf8(text) == -1:\n  for r in text.runes:\n    echo int(r), \" \", r.toUTF8.len\nelse:\n  echo \"bad encoding\"", dark: true)
#output("65 1\n955 2")
#bar("Read the code")
#listing("validateUtf8(text) == -1", dark: false)
#text("Success is the sentinel minus one. A nonnegative result identifies a problem position for this library check.")

#listing("for r in text.runes:", dark: false)
#text("Decode one rune per step. ")#word("int(r)")#text(" exposes its numeric value and ")#word("toUTF8")#text(" encodes it back into a byte string.")

#note[#text("This is a code-point walk. Combining marks have their own iterations. For byte-oriented transformations, keep the original bytes until you know which encoding the input uses.")]
#bar("Change one line")
#listing("let text = \"Aλ\"", dark: false)
#cap("With")
#listing("let text = \"A\\xFF\"", dark: true)
#output("bad encoding", label: "Now")
#text("The isolated byte FF cannot start a UTF-8 character. The loop never runs.")

#rule()
#tag(180, "Choose  ·  Work with text", dark: true)
#tag(4, "Chapter index  ·  Work with text", dark: false)
#tag(208, "Write  ·  Take a setting's value", dark: false)
#tag(51, "Also  ·  Distinguish bytes and runes", dark: false)
#tag(262, "Syntax  ·  Work with text", dark: false)
#rail(((47, false),(48, false),(49, false),(50, false),(51, false),(52, true),))

#foot(52)

#mast("043   /   Parse external input", "Require a complete integer", 53)
#cap("main.nim")
#listing("import std/strutils\n\nlet field = \" 42 \"\nlet shown = try:\n    $(parseInt(field.strip) + 1)\n  except ValueError:\n    \"bad number\"\necho shown", dark: true)
#output("43")
#bar("Read the code")
#listing("parseInt(field.strip)", dark: false)
#text("Trim the field before asking ")#word("strutils")#text(" to consume it as an integer. The addition happens before conversion back to text.")

#listing("except ValueError:", dark: false)
#text("The handler supplies a string on failure. Both paths of the ")#word("try")#text(" expression have the same result type.")

#note[#text("Parsing an integer and checking a business range are separate steps. This sample assumes the increment fits. For unrestricted input check the upper bound before adding one.")]
#bar("Change one line")
#listing("let field = \" 42 \"", dark: false)
#cap("With")
#listing("let field = \"42px\"", dark: true)
#output("bad number", label: "Now")
#text("A valid numeric prefix is insufficient when the remaining bytes are not part of the integer.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(54, "Also  ·  Measure a numeric prefix", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, true),(54, false),(55, false),(56, false),(57, false),(58, false),))

#foot(53)

#mast("044   /   Parse external input", "Measure a numeric prefix", 54)
#cap("main.nim")
#listing("import std/parseutils\n\nlet field = \"125ms\"\nvar n: int\nlet used = parseInt(field, n)\nif used > 0:\n  echo n, \" \", field[used .. ^1]\nelse:\n  echo \"no digits\"", dark: true)
#output("125 ms")
#bar("Read the code")
#listing("parseInt(field, n)", dark: false)
#text("The ")#word("parseutils")#text(" overload writes through ")#word("n")#text(" and returns how many bytes it consumed. An unrecognized prefix consumes zero.")

#listing("field[used .. ^1]", dark: false)
#text("Slice off the suffix starting at the first unconsumed byte. Here the number ends just before the letter m.")

#note[#text("Check the suffix against allowed units and handle ")#word("ValueError")#text(" for an integer too large to fit. A positive length alone does not mean the complete input is valid.")]
#bar("Change one line")
#listing("let field = \"125ms\"", dark: false)
#cap("With")
#listing("let field = \"ms125\"", dark: true)
#output("no digits", label: "Now")
#text("This parser starts at the current cursor. It does not search the rest of the string for a number.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(55, "Also  ·  Match an entire shape", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, false),(54, true),(55, false),(56, false),(57, false),(58, false),))

#foot(54)

#mast("045   /   Parse external input", "Match an entire shape", 55)
#cap("main.nim")
#listing("import std/strscans\n\nvar w, h: int\nlet text = \"30x20px\"\nif scanf(text, \"$ix$i$.\", w, h):\n  echo w, \" by \", h\nelse:\n  echo \"bad dimensions\"", dark: true)
#output("bad dimensions")
#bar("Read the code")
#listing("\"$ix$i$.\"", dark: false)
#text("Each ")#word("$i")#text(" consumes an integer, the x is literal and ")#word("$.")#text(" asks for the end of the input. The trailing unit violates the last requirement.")

#listing("w, h", dark: false)
#text("Captured values go into writable variables in order. Use them only after the entire match succeeds; earlier captures may already have been written on failure.")

#note[#text("This recognizes syntax, not positive dimensions. Validate sizes separately before allocating storage. If a unit belongs to the grammar, include that literal in the pattern.")]
#bar("Change one line")
#listing("if scanf(text, \"$ix$i$.\", w, h):", dark: false)
#cap("With")
#listing("if scanf(text, \"$ix$i\", w, h):", dark: true)
#output("30 by 20", label: "Now")
#text("Removing the end test permits a successful prefix match, including one followed by unwanted text.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(47, "Also  ·  Split only once", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, false),(54, false),(55, true),(56, false),(57, false),(58, false),))

#foot(55)

#mast("046   /   Parse external input", "Parse a closed vocabulary", 56)
#cap("main.nim")
#listing("import std/strutils\n\ntype Mode = enum quiet, normal, loud\nlet raw = \"silent\"\nlet mode = parseEnum[Mode](raw, normal)\necho mode", dark: true)
#output("normal")
#bar("Read the code")
#listing("parseEnum[Mode]", dark: false)
#text("The type argument identifies the target enumeration. Parsing turns external text into a value you can use in an exhaustive ")#word("case")#text(".")

#listing("raw, normal", dark: false)
#text("The second argument gives a default when the input is not recognized. The throwing overload without it would raise ")#word("ValueError")#text(" on this input.")

#note[#text("Use a fallback for a preference with a sensible default. If a typo must be reported, keep the throwing overload and explain the accepted spellings to the caller.")]
#bar("Change one line")
#listing("let raw = \"silent\"", dark: false)
#cap("With")
#listing("let raw = \"quiet\"", dark: true)
#output("quiet", label: "Now")
#text("A recognized member takes precedence over the fallback.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(24, "Also  ·  Index by a meaningful name", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, false),(54, false),(55, false),(56, true),(57, false),(58, false),))

#foot(56)

#mast("047   /   Parse external input", "Read a quoted row", 57)
#cap("main.nim")
#listing("import std/[parsecsv, streams]\n\nproc show(data: string) =\n  var p: CsvParser\n  p.open(newStringStream(data), \"demo\")\n  defer: p.close()\n  if p.readRow():\n    echo p.row.len, \": \", p.row[0]\n\nshow(\"\\\"Li, Bo\\\",7\")", dark: true)
#output("2: Li, Bo")
#bar("Read the code")
#listing("p.open(newStringStream(data), \"demo\")", dark: false)
#text("Supply an in-memory input and a source name for diagnostics. Register cleanup after opening the parser.")

#listing("p.readRow()", dark: false)
#text("A successful read fills ")#word("p.row")#text(" with decoded fields. The comma inside a quoted field is data. A false return signals no further row.")

#note[#text("Read the current row before advancing, and check its width before accessing expected columns. Handle ")#word("CsvError")#text(" when malformed quoting or inconsistent input needs a useful diagnostic.")]
#bar("Change one line")
#listing("show(\"\\\"Li, Bo\\\",7\")", dark: false)
#cap("With")
#listing("show(\"Li, Bo,7\")", dark: true)
#output("3: Li", label: "Now")
#text("Without quotes both commas separate fields, changing the width and the first field.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(104, "Also  ·  Read lines from a stream", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, false),(54, false),(55, false),(56, false),(57, true),(58, false),))

#foot(57)

#mast("048   /   Parse external input", "Inspect a JSON value", 58)
#cap("main.nim")
#listing("import std/json\n\nlet doc = parseJson(\"\"\"{\"qty\":0}\"\"\")\nlet value = doc{\"qty\"}\nif value != nil and value.kind == JInt:\n  echo value.getInt\nelse:\n  echo \"expected an integer\"", dark: true)
#output("0")
#bar("Read the code")
#listing("doc{\"qty\"}", dark: false)
#text("The brace accessor returns ")#word("nil")#text(" for a missing path. An explicit JSON null instead has a node with kind ")#word("JNull")#text(".")

#listing("value.kind == JInt", dark: false)
#text("Inspect the tag before extracting the payload. A defaulting getter alone can hide a wrong type behind a plausible zero.")

#note[#word("parseJson")#text(" handles syntax and can raise ")#word("JsonParsingError")#text(". Check the shape separately. Raw triple quotes let the JSON quotes appear without another layer of escaping.")]
#bar("Change one line")
#listing("let doc = parseJson(\"\"\"{\"qty\":0}\"\"\")", dark: false)
#cap("With")
#listing("let doc = parseJson(\"\"\"{\"qty\":\"0\"}\"\"\")", dark: true)
#output("expected an integer", label: "Now")
#text("The replacement stores a string. Its spelling resembles a number but its JSON kind differs.")

#rule()
#tag(181, "Choose  ·  Parse external input", dark: true)
#tag(4, "Chapter index  ·  Parse external input", dark: false)
#tag(209, "Write  ·  Accept only whole dimensions", dark: false)
#tag(107, "Also  ·  Decode a typed record", dark: false)
#tag(263, "Syntax  ·  Parse external input", dark: false)
#rail(((53, false),(54, false),(55, false),(56, false),(57, false),(58, true),))

#foot(58)

#mast("049   /   Handle missing data and errors", "Return a possible index", 59)
#cap("main.nim")
#listing("import std/options\n\nfunc locate(xs: openArray[int]; key: int):\n    Option[int] =\n  for i, x in xs:\n    if x == key: return some(i)\n  none(int)\n\nlet pos = locate([4, 7], 4)\nif pos.isSome: echo pos.get\nelse: echo \"missing\"", dark: true)
#output("0")
#bar("Read the code")
#listing("return some(i)", dark: false)
#text("A successful search wraps the index. The first slot, zero, remains a perfectly ordinary hit.")

#listing("none(int)", dark: false)
#text("No payload exists, so supply the element type explicitly. ")#word("get")#text(" without a fallback requires a present value.")

#note[#text("An option is useful when absence is normal and there is no explanation to carry. Use a case object when clients must distinguish several failure reasons.")]
#bar("Change one line")
#listing("let pos = locate([4, 7], 4)", dark: false)
#cap("With")
#listing("let pos = locate([4, 7], 5)", dark: true)
#output("missing", label: "Now")
#text("Exhausting the loop reaches the empty option. The caller never attempts to unwrap it.")

#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(35, "Also  ·  Separate absence from zero", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, true),(60, false),(61, false),(62, false),(63, false),(64, false),))

#foot(59)

#mast("050   /   Handle missing data and errors", "Transform only a present value", 60)
#cap("main.nim")
#listing("import std/options\n\nfunc display(n: int): string = $n & \"ms\"\nlet delay = some(0)\nlet text = delay.map(display)\necho text.get(\"unknown\")", dark: true)
#output("0ms")
#bar("Read the code")
#listing("delay.map(display)", dark: false)
#text("Apply the function to the contained integer only when present. The return type is now ")#word("Option[string]")#text(".")

#listing("text.get(\"unknown\")", dark: false)
#text("Extract the string or return the explicit fallback. This is the point where the distinction between absence and a string is discarded.")

#note[#text("Keep absence visible through transformations. Choose the fallback where a display, report or caller actually requires a concrete value. A real zero should not take the missing path.")]
#bar("Change one line")
#listing("let delay = some(0)", dark: false)
#cap("With")
#listing("let delay = none(int)", dark: true)
#output("unknown", label: "Now")
#text("No formatting call is needed. The empty option reaches the fallback.")

#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(41, "Also  ·  Project each item", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, false),(60, true),(61, false),(62, false),(63, false),(64, false),))

#foot(60)

#mast("051   /   Handle missing data and errors", "Raise a domain error", 61)
#cap("main.nim")
#listing("type BadPort = object of CatchableError\n\nproc check(port: int) =\n  if port notin 1..65535:\n    raise newException(BadPort, \"bad port\")\n\ntry:\n  check(0)\n  echo \"accepted\"\nexcept BadPort as err:\n  echo err.msg", dark: true)
#output("bad port")
#bar("Read the code")
#listing("object of CatchableError", dark: false)
#text("Give a recoverable failure its own type so a caller can catch this condition without also swallowing unrelated exceptions.")

#listing("raise newException(BadPort, \"bad port\")", dark: false)
#text("Construct an exception reference and transfer control to a matching handler. The following success message is skipped.")

#note[#text("The rule here is an application policy for a remote port. Catch where a caller can act. Treat defects such as invalid indexing as programming errors to prevent, rather than routine input validation.")]
#bar("Change one line")
#listing("check(0)", dark: false)
#cap("With")
#listing("check(65535)", dark: true)
#output("accepted", label: "Now")
#text("The inclusive upper bound is allowed. Execution continues after the call.")

#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(64, "Also  ·  Check a procedure's error contract", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, false),(60, false),(61, true),(62, false),(63, false),(64, false),))

#foot(61)

#mast("052   /   Handle missing data and errors", "Add context and rethrow", 62)
#cap("main.nim")
#listing("import std/strutils\n\nproc quantity(s: string): int =\n  try:\n    result = parseInt(s)\n  except ValueError:\n    echo \"column 2\"\n    raise\n\ntry:\n  echo quantity(\"?\")\nexcept ValueError:\n  echo \"skip row\"", dark: true)
#output("column 2\nskip row")
#bar("Read the code")
#listing("except ValueError:", dark: false)
#text("The inner handler knows the column. It can report that context while leaving the decision about the row to its caller.")

#listing("raise", dark: false)
#text("With no argument inside a handler, raise the current exception again. Its type still matches the outer handler.")

#note[#text("Returning a default from the inner handler would turn malformed data into a successful number. If you need the original message locally, bind ")#word("except ValueError as e")#text(" and read ")#word("e.msg")#text(".")]
#bar("Change one line")
#listing("raise", dark: false)
#cap("With")
#listing("return 0", dark: true)
#output("column 2\n0", label: "Now")
#text("The caller sees a normal integer. The outer handler no longer has a reason to skip the row.")

#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(63, "Also  ·  Clean up on early exit", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, false),(60, false),(61, false),(62, true),(63, false),(64, false),))

#foot(62)

#mast("053   /   Handle missing data and errors", "Clean up on early exit", 63)
#cap("main.nim")
#listing("proc visit(stop: bool) =\n  defer: echo \"leave\"\n  echo \"enter\"\n  if stop: return\n  defer: echo \"flush\"\n  echo \"work\"\n\nvisit(false)", dark: true)
#output("enter\nwork\nflush\nleave")
#bar("Read the code")
#listing("defer: echo \"leave\"", dark: false)
#text("Schedule this action when execution reaches the declaration. It runs when the enclosing scope exits, including on an ordinary return.")

#listing("defer: echo \"flush\"", dark: false)
#text("Actions registered in the same scope run in reverse order. The later action runs before the earlier one.")

#note[#text("Register cleanup directly after successful acquisition. Use ")#word("try")#text(" with ")#word("finally")#text(" when the protected extent needs to be explicit. Cleanup that can fail deserves its own error policy.")]
#bar("Change one line")
#listing("visit(false)", dark: false)
#cap("With")
#listing("visit(true)", dark: true)
#output("enter\nleave", label: "Now")
#text("The early return occurs before the second registration. Only the first cleanup runs.")

#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(103, "Also  ·  Round-trip a temporary file", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, false),(60, false),(61, false),(62, false),(63, true),(64, false),))

#foot(63)

#mast("054   /   Handle missing data and errors", "Check a procedure's error contract", 64)
#cap("main.nim")
#listing("import std/strutils\n\nproc count(s: string): int {.raises: [].} =\n  try:\n    result = parseInt(s)\n  except ValueError:\n    result = -1\n\necho count(\"eight\")", dark: true)
#output("-1")
#bar("Read the code")
#listing("{.raises: [].}", dark: false)
#text("The compiler checks that no tracked exception escapes. Defects are outside this catchable-error contract.")

#listing("result = -1", dark: false)
#text("Translate the parse failure locally. This deliberately simple sentinel cannot distinguish malformed input from the valid integer minus one.")

#note[#text("Use a sentinel only when your domain reserves it. For an unrestricted integer result, ")#word("Option[int]")#text(" makes absence unambiguous. A caller that needs the cause may prefer an exception.")]
#bar("Change one line")
#listing("echo count(\"eight\")", dark: false)
#cap("With")
#listing("echo count(\"-1\")", dark: true)
#output("-1", label: "Now")
#text("Both inputs now display the same result for different reasons.")

#bar("Compiler check · rejected")
#listing("raise", dark: true)
#output("unlisted exception", label: "Error")
#text("Rethrowing lets the tracked failure cross the boundary. Handle it here or change the declared contract.")

#cap("Use instead")
#listing("result = -1", dark: false)
#rule()
#tag(182, "Choose  ·  Handle missing data and errors", dark: true)
#tag(4, "Chapter index  ·  Handle missing data and errors", dark: false)
#tag(210, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(21, "Also  ·  Pick an overload by type", dark: false)
#tag(264, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((59, false),(60, false),(61, false),(62, false),(63, false),(64, true),))

#foot(64)

#mast("055   /   Control sharing and lifetime", "Share an object by identity", 65)
#cap("main.nim")
#listing("type Counter = ref object\n  n: int\n\nlet a = Counter(n: 3)\nlet b = a\ninc b.n\necho a.n, \" \", b.n, \" \", a == b", dark: true)
#output("4 4 true")
#bar("Read the code")
#listing("ref object", dark: false)
#text("The constructor produces a managed reference to an object. A default ")#word("Counter")#text(" variable would instead contain ")#word("nil")#text(" until initialized.")

#listing("let b = a", dark: false)
#text("Copy the reference. Both names reach one counter. ")#word("let")#text(" prevents rebinding the handle but permits this field update.")

#note[#text("Choose a reference when identity matters. Nim's default ORC memory manager tracks managed references and can collect cycles. It does not turn shared updates into synchronized operations.")]
#bar("Change one line")
#listing("let b = a", dark: false)
#cap("With")
#listing("let b = Counter(n: a.n)", dark: true)
#output("3 4 false", label: "Now")
#text("The constructor creates another counter with the same initial count. The default reference comparison distinguishes their identities.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(23, "Also  ·  Copy a value object", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, true),(66, false),(67, false),(68, false),(69, false),(70, false),))

#foot(65)

#mast("056   /   Control sharing and lifetime", "Find sharing inside a copy", 66)
#cap("main.nim")
#listing("type Note = ref object\n  text: string\n\nlet notes = @[Note(text: \"ink\")]\nvar saved = notes\nsaved[0].text = \"pen\"\necho notes[0].text, \" \", saved[0].text", dark: true)
#output("pen pen")
#bar("Read the code")
#listing("var saved = notes", dark: false)
#text("The two sequences have independent slots. Each slot initially holds a reference to the same note.")

#listing("saved[0].text = \"pen\"", dark: false)
#text("Follow the reference, then replace the string in the shared object. Both paths see the new spelling.")

#note[#text("For a snapshot, decide which parts of the graph must be independent. A sequence of value objects with only value fields would already have that property.")]
#bar("Change one line")
#listing("saved[0].text = \"pen\"", dark: false)
#cap("With")
#listing("saved[0] = Note(text: \"pen\")", dark: true)
#output("ink pen", label: "Now")
#text("Replacing the slot redirects just one reference. No field of the original note changes.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(33, "Also  ·  Copy a sequence of strings", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, false),(66, true),(67, false),(68, false),(69, false),(70, false),))

#foot(66)

#mast("057   /   Control sharing and lifetime", "Return a writable slot", 67)
#cap("main.nim")
#listing("type Pair = array[2, int]\nproc larger(p: var Pair): var int =\n  if p[0] >= p[1]: return p[0]\n  return p[1]\n\nvar scores = [5, 5]\nlarger(scores) += 1\necho scores", dark: true)
#output("[6, 5]")
#bar("Read the code")
#listing("): var int", dark: false)
#text("A ")#word("var")#text(" result permits assignment through the call. Here the returned location belongs to the first parameter, which the caller owns.")

#listing("larger(scores) += 1", dark: false)
#text("Update that location directly. Assigning the returned integer to a separate local ")#word("var")#text(" first would copy its current value.")

#note[#text("Keep the storage live and stable throughout a borrow. Returning a reference to a local variable would outlive the variable. For a replaceable container, a checked index may be easier to reason about.")]
#bar("Change one line")
#listing("if p[0] >= p[1]: return p[0]", dark: false)
#cap("With")
#listing("if p[0] > p[1]: return p[0]", dark: true)
#output("[5, 6]", label: "Now")
#text("Only the tie policy changes. Equality now falls through to slot one.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(36, "Also  ·  Append to a bucket", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, false),(66, false),(67, true),(68, false),(69, false),(70, false),))

#foot(67)

#mast("058   /   Control sharing and lifetime", "Expose a read-only field", 68)
#cap("main.nim")
#listing("type Entry = object\n  name: string\n\nproc label(e: Entry): lent string =\n  e.name\n\nvar row = Entry(name: \"oak\")\nlet old = row.label\nrow.name = \"elm\"\necho old, \" \", row.label", dark: true)
#output("oak elm")
#bar("Read the code")
#listing("lent string", dark: false)
#text("The accessor offers read-only access to storage tied to the input. It need not create a new owned string for an immediate read.")

#listing("let old = row.label", dark: false)
#text("This ordinary binding materializes a string value. The later assignment to the field cannot change the saved spelling.")

#note[#text("Use a borrowed return for inspecting part of an existing object. It cannot safely refer to a new local temporary. Choose a value result for data built inside the procedure.")]
#bar("Change one line")
#listing("echo old, \" \", row.label", dark: false)
#cap("With")
#listing("echo old, \" \", row.label.len", dark: true)
#output("oak 3", label: "Now")
#text("The length query consumes the current field immediately. The saved value is still independent.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(67, "Also  ·  Return a writable slot", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, false),(66, false),(67, false),(68, true),(69, false),(70, false),))

#foot(68)

#mast("059   /   Control sharing and lifetime", "Hand a buffer to a sink", 69)
#cap("main.nim")
#listing("proc frame(s: sink string): string =\n  result = s\n  result.add '!'\n\nvar name = \"Ada\"\nlet sent = frame(name)\necho sent, \" \", name.len", dark: true)
#output("Ada! 3")
#bar("Read the code")
#listing("s: sink string", dark: false)
#text("The callee can take ownership of a value. Passing an ordinary binding with later uses requires preserving its value, potentially by copying.")

#listing("let sent = frame(name)", dark: false)
#word("name")#text(" is read again below. The call must therefore leave its three characters observable to the caller.")

#note[#text("Last uses can be moved automatically. Write ")#word("move")#text(" explicitly only when giving up the old value is intentional. The moved-from built-in string in this example becomes empty; custom types can define their own hooks.")]
#bar("Change one line")
#listing("let sent = frame(name)", dark: false)
#cap("With")
#listing("let sent = frame(move(name))", dark: true)
#output("Ada! 0", label: "Now")
#text("The explicit transfer leaves the caller's string empty before its length is read.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(70, "Also  ·  Observe scope destruction", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, false),(66, false),(67, false),(68, false),(69, true),(70, false),))

#foot(69)

#mast("060   /   Control sharing and lifetime", "Observe scope destruction", 70)
#cap("main.nim")
#listing("type Mark = object\n  id: int\n\nproc `=destroy`(m: Mark) =\n  echo \"leave \", m.id\n\nblock:\n  let first = Mark(id: 1)\n  let last = Mark(id: 2)\n  echo first.id + last.id\necho \"done\"", dark: true)
#output("3\nleave 2\nleave 1\ndone")
#bar("Read the code")
#listing("proc `=destroy`(m: Mark) =", dark: false)
#text("Define a destruction hook before using the type. The parameter borrows the value being destroyed. This marker contains only an integer.")

#listing("block:", dark: false)
#text("The block bounds the lifetimes of the two locals. They leave in reverse construction order before the final message.")

#note[#text("The output traces scope exit. A real resource wrapper also needs a clear policy for copying and transfer, and a hook that safely handles empty or moved-from state. For one local cleanup, ")#word("defer")#text(" is simpler.")]
#bar("Change one line")
#listing("let last = Mark(id: 2)", dark: false)
#cap("With")
#listing("let last = Mark(id: 8)", dark: true)
#output("9\nleave 8\nleave 1\ndone", label: "Now")
#text("The changed id appears in the sum and again at destruction, still before the first marker.")

#rule()
#tag(183, "Choose  ·  Control sharing and lifetime", dark: true)
#tag(5, "Chapter index  ·  Control sharing and lifetime", dark: false)
#tag(211, "Write  ·  Make a separate counter", dark: false)
#tag(63, "Also  ·  Clean up on early exit", dark: false)
#tag(265, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((65, false),(66, false),(67, false),(68, false),(69, false),(70, true),))

#foot(70)

#mast("061   /   Stream and schedule items", "Yield values on demand", 71)
#cap("main.nim")
#listing("iterator steps(limit: int): int =\n  var n = 1\n  while n <= limit:\n    yield n\n    n *= 2\n\nfor x in steps(10):\n  echo x\n  if x >= 4: break", dark: true)
#output("1\n2\n4")
#bar("Read the code")
#listing("yield n", dark: false)
#text("Supply one value to the loop body. If the loop continues, execution proceeds with the multiplication below the yield.")

#listing("if x >= 4: break", dark: false)
#text("The consumer can stop before the iterator reaches its own limit. No result sequence needs to be built.")

#note[#text("This is an inline iterator. Use it for a direct ")#word("for")#text(" traversal. For arbitrary integer bounds guard the doubling against overflow; the small fixed limit here keeps every step representable.")]
#bar("Change one line")
#listing("if x >= 4: break", dark: false)
#cap("With")
#listing("if x >= 8: break", dark: true)
#output("1\n2\n4\n8", label: "Now")
#text("The consumer requests one more value before stopping.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(43, "Also  ·  Start a running total", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, true),(72, false),(73, false),(74, false),(75, false),(76, false),))

#foot(71)

#mast("062   /   Stream and schedule items", "Yield positions with values", 72)
#cap("main.nim")
#listing("iterator gaps(xs: openArray[int]):\n    tuple[pos, width: int] =\n  for i in 1 ..< xs.len:\n    yield (i, xs[i] - xs[i - 1])\n\nfor i, gap in gaps([2, 5, 4]):\n  echo i, \":\", gap", dark: true)
#output("1:3\n2:-1")
#bar("Read the code")
#listing("1 ..< xs.len", dark: false)
#text("Begin at the second element so ")#word("i - 1")#text(" is always valid. With fewer than two values the loop has no iterations.")

#listing("yield (i, xs[i] - xs[i - 1])", dark: false)
#text("Each tuple carries the right endpoint and a signed difference. The consumer unpacks both directly.")

#note[#text("Emit positions when a downstream operation needs to locate a change. Taking absolute values here would discard the direction and make a later drop detector impossible.")]
#bar("Change one line")
#listing("for i, gap in gaps([2, 5, 4]):", dark: false)
#cap("With")
#listing("for i, gap in gaps([2, 5, 5]):", dark: true)
#output("1:3\n2:0", label: "Now")
#text("Equal adjacent values still form a pair, so the iterator emits a zero gap.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(14, "Also  ·  Stop at a sentinel", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, false),(72, true),(73, false),(74, false),(75, false),(76, false),))

#foot(72)

#mast("063   /   Stream and schedule items", "Resume a saved iterator", 73)
#cap("main.nim")
#listing("iterator tickets(): int {.closure.} =\n  yield 0\n  yield 7\n\nvar next = tickets\nfor turn in 1..3:\n  let x = next()\n  if finished(next): echo \"end\"\n  else: echo x", dark: true)
#output("0\n7\nend")
#bar("Read the code")
#listing("var next = tickets", dark: false)
#text("Keep a stateful iterator instance. Calling that instance advances it to the next yield instead of starting a new traversal.")

#listing("if finished(next): echo \"end\"", dark: false)
#text("Check after the call. The call that runs past the last yield returns a default value, which is not another item.")

#note[#text("This iterator genuinely yields zero. Comparing the returned integer with zero cannot distinguish the first yield from exhaustion. A ")#word("for")#text(" loop is simpler when no manual stepping is required.")]
#bar("Change one line")
#listing("for turn in 1..3:", dark: false)
#cap("With")
#listing("for turn in 1..2:", dark: true)
#output("0\n7", label: "Now")
#text("Two calls obtain both values but never perform the extra call that discovers the end.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(78, "Also  ·  Keep state between calls", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, false),(72, false),(73, true),(74, false),(75, false),(76, false),))

#foot(73)

#mast("064   /   Stream and schedule items", "Drain a queue in order", 74)
#cap("main.nim")
#listing("import std/deques\n\nvar todo = initDeque[string]()\ntodo.addLast \"wash\"\ntodo.addLast \"dry\"\nwhile todo.len > 0:\n  echo todo.popFirst()", dark: true)
#output("wash\ndry")
#bar("Read the code")
#listing("todo.addLast \"dry\"", dark: false)
#text("Insert at the tail. The first request stays at the front.")

#listing("todo.popFirst()", dark: false)
#text("Remove and return the head. The length check rules out popping an empty queue.")

#note[#text("A deque supports efficient operations at both ends. Removing index zero of a sequence repeatedly would shift the remaining elements. Use ")#word("peekFirst")#text(" to inspect without consuming.")]
#bar("Change one line")
#listing("todo.addLast \"dry\"", dark: false)
#cap("With")
#listing("todo.addFirst \"dry\"", dark: true)
#output("dry\nwash", label: "Now")
#text("A front insertion jumps ahead of the older request.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(31, "Also  ·  Remove a slot", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, false),(72, false),(73, false),(74, true),(75, false),(76, false),))

#foot(74)

#mast("065   /   Stream and schedule items", "Stop a nested search", 75)
#cap("main.nim")
#listing("let grid = [[2, 7], [7, 4]]\nblock search:\n  for y, row in grid:\n    for x, v in row:\n      if v == 7:\n        echo y, \",\", x\n        break search\n  echo \"not found\"", dark: true)
#output("0,1")
#bar("Read the code")
#listing("block search:", dark: false)
#text("A named scope gives both loops a single destination just after the fallback message.")

#listing("break search", dark: false)
#text("Leave the entire scope on the first match. An unqualified ")#word("break")#text(" would exit only the inner loop.")

#note[#text("A named block keeps a short search local. For a reusable lookup return an optional coordinate from a procedure; the early return then expresses the same control flow.")]
#bar("Change one line")
#listing("break search", dark: false)
#cap("With")
#listing("break", dark: true)
#output("0,1\n1,0\nnot found", label: "Now")
#text("The next row is still visited and the unconditional fallback runs, even though matches were found.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(59, "Also  ·  Return a possible index", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, false),(72, false),(73, false),(74, false),(75, true),(76, false),))

#foot(75)

#mast("066   /   Stream and schedule items", "Pull the smallest priority", 76)
#cap("main.nim")
#listing("import std/heapqueue\n\nvar q = initHeapQueue[(int, string)]()\nq.push (2, \"send\")\nq.push (1, \"zip\")\nq.push (1, \"log\")\nwhile q.len > 0:\n  echo q.pop()[1]", dark: true)
#output("log\nzip\nsend")
#bar("Read the code")
#listing("initHeapQueue[(int, string)]()", dark: false)
#text("The ordering key is a tuple. Compare the integer first, then compare names for equal priorities.")

#listing("q.pop()[1]", dark: false)
#text("Remove the smallest tuple and display its second field. Only the head is guaranteed minimal; the internal array is not fully sorted.")

#note[#text("Push and pop take logarithmic time. If ties must follow arrival order, add an increasing sequence number before the name instead of using alphabetical order.")]
#bar("Change one line")
#listing("q.push (1, \"log\")", dark: false)
#cap("With")
#listing("q.push (3, \"log\")", dark: true)
#output("zip\nsend\nlog", label: "Now")
#text("The new priority moves log to the end regardless of its spelling.")

#rule()
#tag(184, "Choose  ·  Stream and schedule items", dark: true)
#tag(5, "Chapter index  ·  Stream and schedule items", dark: false)
#tag(212, "Write  ·  Service the oldest request", dark: false)
#tag(44, "Also  ·  Break ties in a ranking", dark: false)
#tag(266, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((71, false),(72, false),(73, false),(74, false),(75, false),(76, true),))

#foot(76)

#mast("067   /   Pass behavior to code", "Accept a predicate", 77)
#cap("main.nim")
#listing("proc countIf(xs: openArray[int];\n    keep: proc(x: int): bool): int =\n  for x in xs:\n    if keep(x): inc result\n\nfunc even(x: int): bool = x mod 2 == 0\necho countIf([1, 2, 4], even)", dark: true)
#output("2")
#bar("Read the code")
#listing("keep: proc(x: int): bool", dark: false)
#text("The parameter describes a callable with one integer input and a boolean output. The loop owns the traversal policy.")

#listing("countIf([1, 2, 4], even)", dark: false)
#text("Pass ")#word("even")#text(" itself. Adding parentheses would attempt a call at the argument site instead.")

#note[#text("Use a named function for a rule that has independent meaning. A callback parameter permits the same traversal to test many different properties without copying the loop.")]
#bar("Change one line")
#listing("func even(x: int): bool = x mod 2 == 0", dark: false)
#cap("With")
#listing("func even(x: int): bool = x mod 2 != 0", dark: true)
#output("1", label: "Now")
#text("Negating the test selects only 1. The old function name now lies about its behavior.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(46, "Also  ·  Ask whether any item fails", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, true),(78, false),(79, false),(80, false),(81, false),(82, false),))

#foot(77)

#mast("068   /   Pass behavior to code", "Keep state between calls", 78)
#cap("main.nim")
#listing("proc counter(start: int): proc(): int =\n  var n = start\n  result = proc(): int =\n    inc n\n    n\n\nlet a = counter(10)\nlet b = counter(10)\necho a()\necho b()\necho a()", dark: true)
#output("11\n11\n12")
#bar("Read the code")
#listing("result = proc(): int =", dark: false)
#text("Return a procedure value. Its environment holds the captured variable ")#word("n")#text(" beyond the execution of ")#word("counter")#text(".")

#listing("let b = counter(10)", dark: false)
#text("A second factory call creates a separate environment. Calling ")#word("a")#text(" twice updates only the first counter.")

#note[#text("Capturing a variable keeps state alive. Copying a closure value can share that state, so use another factory call when two independent histories are required.")]
#bar("Change one line")
#listing("let b = counter(10)", dark: false)
#cap("With")
#listing("let b = a", dark: true)
#output("11\n12\n13", label: "Now")
#text("Both names now call into one environment. The middle call advances the first counter too.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(73, "Also  ·  Resume a saved iterator", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, false),(78, true),(79, false),(80, false),(81, false),(82, false),))

#foot(78)

#mast("069   /   Pass behavior to code", "Freeze each loop value", 79)
#cap("main.nim")
#listing("import std/sugar\n\nvar jobs: seq[proc(): int]\nvar n = 1\nwhile n <= 3:\n  capture n:\n    jobs.add(proc(): int = n)\n  inc n\nfor job in jobs: echo job()", dark: true)
#output("1\n2\n3")
#bar("Read the code")
#listing("capture n:", dark: false)
#text("Create a fresh binding for the current value. Each nested procedure closes over its own integer.")

#listing("jobs.add(proc(): int = n)", dark: false)
#text("Store a callback without running it. All calls happen after the loop has finished.")

#note[#text("Capturing the same outer variable repeatedly can make every deferred action see its final value. With a reference-valued input, a fresh binding still shares the referenced object.")]
#bar("Change one line")
#listing("capture n:", dark: false)
#cap("With")
#listing("block:", dark: true)
#output("4\n4\n4", label: "Now")
#text("A plain block creates no copy of ")#word("n")#text(". Every job reads the same outer variable after the last increment.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(78, "Also  ·  Keep state between calls", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, false),(78, false),(79, true),(80, false),(81, false),(82, false),))

#foot(79)

#mast("070   /   Pass behavior to code", "Pass a trailing code block", 80)
#cap("main.nim")
#listing("proc repeatTwice(action: proc(i: int)) =\n  for i in 1..2: action(i)\n\nrepeatTwice() do (i: int):\n  echo \"pass \", i", dark: true)
#output("pass 1\npass 2")
#bar("Read the code")
#listing("action: proc(i: int)", dark: false)
#text("The action accepts an integer and returns no value. This procedure chooses how many times to invoke it.")

#listing("do (i: int):", dark: false)
#text("The trailing block supplies an anonymous procedure argument. The body gets an ordinary parameter with the index supplied by the caller.")

#note[#text("Read a ")#word("do")#text(" block as a callable being passed into an API. Whether it runs immediately, repeatedly or later depends on the receiving procedure.")]
#bar("Change one line")
#listing("for i in 1..2: action(i)", dark: false)
#cap("With")
#listing("for i in countdown(2, 1): action(i)", dark: true)
#output("pass 2\npass 1", label: "Now")
#text("Traversal order belongs to the caller of the callback. Its printed text needs no change.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(91, "Also  ·  Wrap a block of statements", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, false),(78, false),(79, false),(80, true),(81, false),(82, false),))

#foot(80)

#mast("071   /   Pass behavior to code", "Write a short transformation", 81)
#cap("main.nim")
#listing("import std/[sugar, sequtils]\n\nlet tax = 3\nlet totals = @[10, 20].map(x => x + tax)\necho totals", dark: true)
#output("@[13, 23]")
#bar("Read the code")
#listing("x => x + tax", dark: false)
#word("std/sugar")#text(" expands the arrow into a procedure. The input sequence supplies the missing parameter type here.")

#listing(".map(", dark: false)
#text("Call the transformation once per item and collect the results. In contrast to ")#word("mapIt")#text(", the lambda names its own parameter.")

#note[#text("Use an arrow for a small local rule. A long transformation with branches or an important contract usually reads better as a named procedure with explicit types.")]
#bar("Change one line")
#listing("let tax = 3", dark: false)
#cap("With")
#listing("let tax = -2", dark: true)
#output("@[8, 18]", label: "Now")
#text("Both calls read the same adjustment. The lambda now applies a discount.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(41, "Also  ·  Project each item", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, false),(78, false),(79, false),(80, false),(81, true),(82, false),))

#foot(81)

#mast("072   /   Pass behavior to code", "Dispatch on runtime type", 82)
#cap("main.nim")
#listing("type\n  Item = ref object of RootObj\n  Book = ref object of Item\n\nmethod kind(x: Item): string {.base.} =\n  \"item\"\nmethod kind(x: Book): string = \"book\"\n\nlet entry: Item = Book()\necho entry.kind()", dark: true)
#output("book")
#bar("Read the code")
#listing("{.base.}", dark: false)
#text("Mark the base implementation of a dynamically dispatched method. The derived implementation specializes the receiver.")

#listing("let entry: Item = Book()", dark: false)
#text("The static type is ")#word("Item")#text(", but the referenced object is a ")#word("Book")#text(". Method dispatch can observe the runtime type.")

#note[#text("Ordinary overloaded ")#word("proc")#text(" calls use static types. Choose methods for an extensible hierarchy. A closed list of shapes often fits an exhaustive case object with no inheritance.")]
#bar("Change one line")
#listing("let entry: Item = Book()", dark: false)
#cap("With")
#listing("let entry: Item = Item()", dark: true)
#output("item", label: "Now")
#text("No more specific implementation applies, so dispatch reaches the base body.")

#rule()
#tag(185, "Choose  ·  Pass behavior to code", dark: true)
#tag(5, "Chapter index  ·  Pass behavior to code", dark: false)
#tag(213, "Write  ·  Remember a running total", dark: false)
#tag(27, "Also  ·  Attach data to each case", dark: false)
#tag(267, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((77, false),(78, false),(79, false),(80, false),(81, false),(82, true),))

#foot(82)

#mast("073   /   Reuse code across types", "Tie inputs to one type", 83)
#cap("main.nim")
#listing("func choose[T](a, b: T; first: bool): T =\n  if first: a else: b\n\necho choose(\"sun\", \"fog\", false)\necho choose(7, 9, true)", dark: true)
#output("fog\n7")
#bar("Read the code")
#listing("choose[T]", dark: false)
#text("Introduce a type parameter scoped to the definition. The two calls instantiate the same algorithm for different types.")

#listing("a, b: T", dark: false)
#text("Both candidates and the result use the same chosen type. The boolean is independent of that type.")

#note[#text("Use one parameter to express a relationship between inputs and output. If the inputs need unrelated types, declare separate parameters and decide how the return type is determined.")]
#bar("Change one line")
#listing("echo choose(7, 9, true)", dark: false)
#cap("With")
#listing("echo choose[int](7, 9, false)", dark: true)
#output("fog\n9", label: "Now")
#text("The explicit type is the one already inferred. The changed boolean selects the other value.")

#bar("Compiler check · rejected")
#listing("echo choose(7, \"9\", true)", dark: true)
#output("type mismatch", label: "Error")
#text("An integer and a string cannot supply a common ")#word("T")#text(" for this call. A constant condition does not bypass argument checking.")

#cap("Use instead")
#listing("echo choose(7, 9, true)", dark: false)
#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(26, "Also  ·  Keep units distinct", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, true),(84, false),(85, false),(86, false),(87, false),(88, false),))

#foot(83)

#mast("074   /   Reuse code across types", "Restrict a numeric operation", 84)
#cap("main.nim")
#listing("func twice[T: SomeNumber](x: T): T =\n  x + x\n\necho twice(3)\necho twice(1.25)", dark: true)
#output("6\n2.5")
#bar("Read the code")
#listing("T: SomeNumber", dark: false)
#text("Constrain the type parameter to the built-in numeric family. The integer and floating-point calls each keep their own type.")

#listing("x + x", dark: false)
#text("Addition is resolved for the concrete input type. Neither the constraint nor generic syntax makes fixed-width arithmetic unbounded.")

#note[#text("Choose a built-in type class when the domain is numeric. For a custom type that merely supports a required operation, an operation-based constraint can be a better fit.")]
#bar("Change one line")
#listing("echo twice(3)", dark: false)
#cap("With")
#listing("echo twice(3.0)", dark: true)
#output("6.0\n2.5", label: "Now")
#text("Changing the literal changes the specialization. The first result now formats as a float.")

#bar("Compiler check · rejected")
#listing("echo twice(\"3\")", dark: true)
#output("type mismatch", label: "Error")
#text("Numeric-looking text is still a string. Convert and validate it before calling the numeric operation.")

#cap("Use instead")
#listing("echo twice(3)", dark: false)
#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(87, "Also  ·  Require an operation", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, false),(84, true),(85, false),(86, false),(87, false),(88, false),))

#foot(84)

#mast("075   /   Reuse code across types", "Pass a type as an argument", 85)
#cap("main.nim")
#listing("func blank[T](kind: typedesc[T]; n: int):\n    seq[T] =\n  newSeq[T](n)\n\nlet cells = blank(bool, 3)\necho cells", dark: true)
#output("@[false, false, false]")
#bar("Read the code")
#listing("kind: typedesc[T]", dark: false)
#text("The argument is a type, not an instance. Passing ")#word("bool")#text(" tells the compiler which element type to substitute for ")#word("T")#text(".")

#listing("newSeq[T](n)", dark: false)
#text("The type is known at compile time while the length can come from runtime input. Each slot starts at the element type's default value.")

#note[#text("Use a type argument when ordinary inputs give no clue to the result type. ")#word("default(T)")#text(" supplies one default value; ")#word("typeof(expr)")#text(" names an expression's type.")]
#bar("Change one line")
#listing("let cells = blank(bool, 3)", dark: false)
#cap("With")
#listing("let cells = blank(int, 3)", dark: true)
#output("@[0, 0, 0]", label: "Now")
#text("Changing the type changes both the result type and its initialization.")

#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(29, "Also  ·  Reserve room or create slots", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, false),(84, false),(85, true),(86, false),(87, false),(88, false),))

#foot(85)

#mast("076   /   Reuse code across types", "Make a size part of the type", 86)
#cap("main.nim")
#listing("func fill[N: static[int]](x: int):\n    array[N, int] =\n  for i in 0 ..< N: result[i] = x\n\nlet row = fill[3](7)\necho row", dark: true)
#output("[7, 7, 7]")
#bar("Read the code")
#listing("N: static[int]", dark: false)
#text("Specialize using an integer known at compile time. ")#word("N")#text(" is a value parameter that can appear inside the result type.")

#listing("array[N, int]", dark: false)
#text("The result contains exactly ")#word("N")#text(" integer slots indexed from zero. The loop fills the implicit result directly.")

#note[#text("Use static lengths for a small family of fixed shapes. A runtime length belongs in a sequence, and generating many different static sizes can increase code size.")]
#bar("Change one line")
#listing("let row = fill[3](7)", dark: false)
#cap("With")
#listing("let row = fill[0](7)", dark: true)
#output("[]", label: "Now")
#text("A zero-length array is a different type. The half-open loop has no iterations.")

#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(89, "Also  ·  Precompute a lookup", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, false),(84, false),(85, false),(86, true),(87, false),(88, false),))

#foot(86)

#mast("077   /   Reuse code across types", "Require an operation", 87)
#cap("main.nim")
#listing("type Sized = concept x\n  x.len is int\n\nfunc empty[T: Sized](x: T): bool =\n  x.len == 0\n\necho empty(\"\"), \" \", empty(@[1])", dark: true)
#output("true false")
#bar("Read the code")
#listing("concept x", dark: false)
#text("Describe operations that must type-check for a candidate. The concept body is checked during compilation, not run on an element.")

#listing("x.len is int", dark: false)
#text("Require an integer length. Strings and sequences both expose that operation without sharing an object hierarchy.")

#note[#text("Use a concept when the contract spans unrelated types. Checking a signature cannot prove semantic requirements such as the cost of obtaining a length or what it counts.")]
#bar("Change one line")
#listing("echo empty(\"\"), \" \", empty(@[1])", dark: false)
#cap("With")
#listing("echo empty(\" \"), \" \", empty(@[1])", dark: true)
#output("false false", label: "Now")
#text("A space has length one. Structural emptiness does not mean blank text.")

#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(84, "Also  ·  Restrict a numeric operation", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, false),(84, false),(85, false),(86, false),(87, true),(88, false),))

#foot(87)

#mast("078   /   Reuse code across types", "Specialize a branch", 88)
#cap("main.nim")
#listing("func units[T](x: T): string =\n  when T is string:\n    $x.len & \" bytes\"\n  else:\n    $x & \" units\"\n\necho units(\"123\")", dark: true)
#output("3 bytes")
#bar("Read the code")
#listing("when T is string:", dark: false)
#text("Test the type while instantiating the routine. Only the selected branch has to type-check for that concrete type.")

#listing("$x.len", dark: false)
#text("This expression is meaningful for a string. Instantiating the other branch for an integer does not require an integer length operation.")

#note[#text("Use ")#word("when")#text(" for compile-time facts. Use ")#word("if")#text(" for runtime data, where both sides must type-check. Distinct operations may be clearer as overloads than as many special cases.")]
#bar("Change one line")
#listing("echo units(\"123\")", dark: false)
#cap("With")
#listing("echo units(123)", dark: true)
#output("123 units", label: "Now")
#text("Removing the quotes selects the other specialization. It formats the number rather than counting bytes.")

#rule()
#tag(186, "Choose  ·  Reuse code across types", dark: true)
#tag(6, "Chapter index  ·  Reuse code across types", dark: false)
#tag(214, "Write  ·  Return a generic endpoint", dark: false)
#tag(92, "Also  ·  Probe an expression", dark: false)
#tag(268, "Syntax  ·  Reuse code across types", dark: false)
#rail(((83, false),(84, false),(85, false),(86, false),(87, false),(88, true),))

#foot(88)

#mast("079   /   Run code at compile time", "Precompute a lookup", 89)
#cap("main.nim")
#listing("func square(n: int): int = n * n\n\nconst side = 5\nconst area = square(side)\nstatic:\n  doAssert area > 0\necho area", dark: true)
#output("25")
#bar("Read the code")
#listing("const area = square(side)", dark: false)
#text("The compiler evaluates this ordinary function for a constant initializer. The same function can also run with runtime inputs.")

#listing("static:", dark: false)
#text("Execute the indented block while compiling. A failing assertion here prevents the program from being built.")

#note[#text("Precompute stable data when the initializer is supported by Nim's compile-time evaluator. Functions that depend on live input belong in runtime code.")]
#bar("Change one line")
#listing("const side = 5", dark: false)
#cap("With")
#listing("const side = 4", dark: true)
#output("16", label: "Now")
#text("Both the precomputed value and the assertion are evaluated with the new input.")

#bar("Compiler check · rejected")
#listing("const side = 0", dark: true)
#output("area > 0", label: "Error")
#text("The static assertion fails during compilation, before ")#word("echo")#text(" can run.")

#cap("Use instead")
#listing("const side = 5", dark: false)
#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(86, "Also  ·  Make a size part of the type", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, true),(90, false),(91, false),(92, false),(93, false),(94, false),))

#foot(89)

#mast("080   /   Run code at compile time", "Evaluate an expression once", 90)
#cap("main.nim")
#listing("template twice(x: int): int =\n  block:\n    let saved = x\n    saved + saved\n\nvar calls = 0\nproc tick(): int =\n  inc calls\n  calls\necho twice(tick())\necho calls", dark: true)
#output("2\n1")
#bar("Read the code")
#listing("template twice(x: int): int =", dark: false)
#text("A template expands syntax at the call site. A type annotation checks the input but does not make it a previously evaluated procedure argument.")

#listing("let saved = x", dark: false)
#text("Introduce a hygienic local to evaluate the supplied expression once. Reusing that local only rereads an integer.")

#note[#text("Prefer an ordinary procedure for a simple operation on values. A template is useful when expansion must control whether, where or how many times an expression runs.")]
#bar("Change one line")
#listing("saved + saved", dark: false)
#cap("With")
#listing("saved + x", dark: true)
#output("3\n2", label: "Now")
#text("The second occurrence substitutes another call to ")#word("tick")#text(". The addition now combines 1 and 2.")

#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(93, "Also  ·  Inspect a syntax tree", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, false),(90, true),(91, false),(92, false),(93, false),(94, false),))

#foot(90)

#mast("081   /   Run code at compile time", "Wrap a block of statements", 91)
#cap("main.nim")
#listing("template logged(body: untyped) =\n  block:\n    echo \"start\"\n    defer: echo \"end\"\n    body\n\nlogged:\n  echo \"work\"", dark: true)
#output("start\nwork\nend")
#bar("Read the code")
#listing("body: untyped", dark: false)
#text("Accept syntax before ordinary type checking of the argument. The statements are checked in the expanded program.")

#listing("defer: echo \"end\"", dark: false)
#text("Register cleanup inside the block introduced by the template. The caller's statements execute before that scope ends.")

#note[#text("An untyped argument is not a stored callback. The template can omit it, insert it once or expand it repeatedly. Document control flow and evaluation count for callers.")]
#bar("Change one line")
#listing("body", dark: false)
#cap("With")
#listing("for i in 1..2: body", dark: true)
#output("start\nwork\nwork\nend", label: "Now")
#text("The loop repeats the supplied statements. The single cleanup belongs to the surrounding block.")

#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(80, "Also  ·  Pass a trailing code block", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, false),(90, false),(91, true),(92, false),(93, false),(94, false),))

#foot(91)

#mast("082   /   Run code at compile time", "Probe an expression", 92)
#cap("main.nim")
#listing("template showSize(x: typed) =\n  when compiles(x.len):\n    echo x.len\n  else:\n    echo \"no length\"\n\nshowSize(42)", dark: true)
#output("no length")
#bar("Read the code")
#listing("when compiles(x.len):", dark: false)
#text("Ask whether the expression type-checks in this context. A failed probe picks the alternative without producing an ordinary compilation error.")

#listing("echo x.len", dark: false)
#text("Only the selected expansion runs. The probe itself does not evaluate ")#word("x")#text(" at runtime.")

#note[#text("Use ")#word("declared(name)")#text(" to test name availability. ")#word("compiles")#text(" checks a particular expression, which can fail for reasons other than a missing name. Neither check proves a runtime index is safe.")]
#bar("Change one line")
#listing("showSize(42)", dark: false)
#cap("With")
#listing("showSize(\"42\")", dark: true)
#output("2", label: "Now")
#text("A string provides ")#word("len")#text(". The expansion now prints its byte count.")

#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(88, "Also  ·  Specialize a branch", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, false),(90, false),(91, false),(92, true),(93, false),(94, false),))

#foot(92)

#mast("083   /   Run code at compile time", "Inspect a syntax tree", 93)
#cap("main.nim")
#listing("import std/macros\n\nmacro operatorName(x: untyped): untyped =\n  x.expectKind(nnkInfix)\n  result = newLit(x[0].strVal)\n\necho operatorName(2 + 3)", dark: true)
#output("+")
#bar("Read the code")
#listing("x.expectKind(nnkInfix)", dark: false)
#text("Require an infix expression at expansion time. Check the shape before relying on the positions of child nodes.")

#listing("newLit(x[0].strVal)", dark: false)
#text("Child zero names the operator. Build a string-literal node for that name and return it as the replacement syntax.")

#note[#text("The operands never run in this example. Use macros when inspecting or constructing syntax is the task. A template can substitute a known shape with less machinery.")]
#bar("Change one line")
#listing("echo operatorName(2 + 3)", dark: false)
#cap("With")
#listing("echo operatorName(2 * 3)", dark: true)
#output("*", label: "Now")
#text("The macro sees a different operator node. Neither call computes an arithmetic result.")

#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(90, "Also  ·  Evaluate an expression once", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, false),(90, false),(91, false),(92, false),(93, true),(94, false),))

#foot(93)

#mast("084   /   Run code at compile time", "Select a build setting", 94)
#cap("main.nim")
#listing("const verbose {.booldefine.} = false\n\nwhen verbose:\n  echo \"trace enabled\"\nelse:\n  echo \"quiet\"", dark: true)
#output("quiet")
#bar("Read the code")
#listing("{.booldefine.}", dark: false)
#text("Supply a boolean constant whose default can be overridden with ")#word("-d:verbose=true")#text(" when compiling.")

#listing("when verbose:", dark: false)
#text("Only the selected code enters this build. Changing the running program's arguments cannot select the other branch.")

#note[#text("Use ")#word("defined(symbol)")#text(" when only the presence of a compiler symbol matters. A typed define lets a project state a default value next to the code that consumes it.")]
#bar("Change one line")
#listing("const verbose {.booldefine.} = false", dark: false)
#cap("With")
#listing("const verbose {.booldefine.} = true", dark: true)
#output("trace enabled", label: "Now")
#text("Without an override the changed default now includes the tracing branch.")

#rule()
#tag(187, "Choose  ·  Run code at compile time", dark: true)
#tag(6, "Chapter index  ·  Run code at compile time", dark: false)
#tag(215, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(95, "Also  ·  Export a small API", dark: false)
#tag(269, "Syntax  ·  Run code at compile time", dark: false)
#rail(((89, false),(90, false),(91, false),(92, false),(93, false),(94, true),))

#foot(94)

#mast("085   /   Organize and test modules", "Export a small API", 95)
#cap("labels.nim")
#listing("func tag*(s: string): string = \"#\" & s\nwhen isMainModule:\n  echo tag(\"demo\")", dark: true)
#cap("main.nim")
#listing("import labels\necho tag(\"book\")", dark: true)
#output("#book")
#bar("Read the code")
#listing("tag*", dark: false)
#text("The star exports the procedure from ")#word("labels.nim")#text(". A local helper without a star remains private to the module.")

#listing("when isMainModule:", dark: false)
#text("The demo runs only when compiling ")#word("labels.nim")#text(" as the entry point. Importing it from ")#word("main.nim")#text(" provides the procedure without the demo output.")

#note[#text("Save the two files together and run ")#word("main.nim")#text(". Unguarded module-level statements can execute during import, so keep demonstrations and command-line parsing behind the main-module test.")]
#bar("Change one line")
#listing("echo tag(\"book\")", dark: false)
#cap("With")
#listing("echo labels.tag(\"code\")", dark: true)
#output("#code", label: "Now")
#text("Module qualification makes the source of the call explicit. The library demo still stays silent.")

#bar("Compiler check · rejected")
#listing("func tag(s: string): string = \"#\" & s", dark: true)
#output("undeclared identifier", label: "Error")
#text("Importing a module does not expose a private name. Put the export star on the declaration.")

#cap("Use instead")
#listing("func tag*(s: string): string = \"#\" & s", dark: false)
#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(96, "Also  ·  Control visible names", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, true),(96, false),(97, false),(98, false),(99, false),(100, false),))

#foot(95)

#mast("086   /   Organize and test modules", "Control visible names", 96)
#cap("main.nim")
#listing("from std/strutils import strip\nimport std/parseutils as scan\n\nlet text = strip(\" 7kg \")\nvar n: int\necho scan.parseInt(text, n), \" \", n", dark: true)
#output("1 7")
#bar("Read the code")
#listing("from std/strutils import strip", dark: false)
#text("Bring only ")#word("strip")#text(" into unqualified use from this import. The module also has an integer parser with a different interface.")

#listing("scan.parseInt(text, n)", dark: false)
#text("Use the module alias to identify the prefix parser. It returns the length and writes the numeric result into ")#word("n")#text(".")

#note[#text("Qualify a call when several imports provide similar names. A short alias can also make it clear which module owns a type or routine in a long expression.")]
#bar("Change one line")
#listing("let text = strip(\" 7kg \")", dark: false)
#cap("With")
#listing("let text = strip(\" 17kg \")", dark: true)
#output("2 17", label: "Now")
#text("The parser consumes two digits and leaves the unit untouched.")

#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(53, "Also  ·  Require a complete integer", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, false),(96, true),(97, false),(98, false),(99, false),(100, false),))

#foot(96)

#mast("087   /   Organize and test modules", "Hide writable fields", 97)
#cap("meters.nim")
#listing("type Meter* = object\n  ticks: int\nproc step*(m: var Meter) = inc m.ticks\nfunc count*(m: Meter): int = m.ticks", dark: true)
#cap("main.nim")
#listing("import meters\nvar m: Meter\nm.step()\necho m.count", dark: true)
#output("1")
#bar("Read the code")
#listing("type Meter* = object", dark: false)
#text("Export the type, leaving ")#word("ticks")#text(" private. Code in another module can still declare a default meter with zero ticks.")

#listing("echo m.count", dark: false)
#text("Dot syntax calls the exported getter. It returns an integer value, so the caller gets no writable access to the hidden field.")

#note[#text("Privacy in Nim is scoped to the module. Place operations that maintain an invariant beside the private representation. Account for default construction when designing that invariant.")]
#bar("Change one line")
#listing("m.step()", dark: false)
#cap("With")
#listing("for i in 1..3: m.step()", dark: true)
#output("3", label: "Now")
#text("All three updates go through the public operation.")

#bar("Compiler check · rejected")
#listing("echo m.ticks", dark: true)
#output("undeclared field", label: "Error")
#text("The field has no export star. Call the public accessor instead of reaching inside the record.")

#cap("Use instead")
#listing("echo m.count", dark: false)
#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(19, "Also  ·  Update only on success", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, false),(96, false),(97, true),(98, false),(99, false),(100, false),))

#foot(97)

#mast("088   /   Organize and test modules", "Re-export a dependency", 98)
#cap("measurements.nim")
#listing("import std/options\nexport options\n\nfunc reading*(): Option[int] = some(8)", dark: true)
#cap("main.nim")
#listing("import measurements\necho reading().get(0)", dark: true)
#output("8")
#bar("Read the code")
#listing("export options", dark: false)
#text("Make the imported module's public names available to users of ")#word("measurements")#text(". Here that includes the procedures for inspecting options.")

#listing("reading().get(0)", dark: false)
#text("A single import now suffices to obtain the reading and use the fallback overload on the returned option.")

#note[#text("Re-export when the dependency is intentionally part of your public vocabulary. Otherwise have clients import that dependency directly, keeping unrelated names out of the interface.")]
#bar("Change one line")
#listing("func reading*(): Option[int] = some(8)", dark: false)
#cap("With")
#listing("func reading*(): Option[int] = none(int)", dark: true)
#output("0", label: "Now")
#text("The caller already has the empty path covered; the public result type stays the same.")

#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(95, "Also  ·  Export a small API", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, false),(96, false),(97, false),(98, true),(99, false),(100, false),))

#foot(98)

#mast("089   /   Organize and test modules", "Check runnable documentation", 99)
#cap("main.nim")
#listing("func double*(x: int): int =\n  ## Return twice the input.\n  runnableExamples:\n    doAssert double(3) == 6\n  x * 2\n\necho double(4)", dark: true)
#output("8")
#bar("Read the code")
#listing("## Return twice the input.", dark: false)
#text("Double hash marks documentation attached to the exported declaration. The example is close to the contract it illustrates.")

#listing("runnableExamples:", dark: false)
#word("nim doc")#text(" can build and run this documentation example. A normal call to ")#word("double")#text(" does not execute the example block.")

#note[#text("An ordinary program run exercises the call at the bottom. Run the documentation command separately to check the embedded example. Keep private implementation tests outside the public example.")]
#bar("Change one line")
#listing("echo double(4)", dark: false)
#cap("With")
#listing("echo double(-2)", dark: true)
#output("-4", label: "Now")
#text("The runtime argument changed; the documented check still describes the same public function.")

#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(100, "Also  ·  Test boundary cases", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, false),(96, false),(97, false),(98, false),(99, true),(100, false),))

#foot(99)

#mast("090   /   Organize and test modules", "Test boundary cases", 100)
#cap("main.nim")
#listing("func capped(x: int): int = min(x, 5)\n\nfor (input, expected) in\n    [(4, 4), (5, 5), (6, 5)]:\n  doAssert capped(input) == expected\n  echo \"ok \", input", dark: true)
#output("ok 4\nok 5\nok 6")
#bar("Read the code")
#listing("for (input, expected) in", dark: false)
#text("The parentheses destructure each tuple value. A two-name loop without those parentheses would instead request index and item.")

#listing("doAssert capped(input) == expected", dark: false)
#text("A failed check stops this run before the corresponding success message. ")#word("doAssert")#text(" stays active even when ordinary ")#word("assert")#text(" checks are disabled.")

#note[#text("Test both sides of a boundary and the boundary itself. Assertions express programmer expectations; validate external input through normal branches or recoverable errors.")]
#bar("Change one line")
#listing("[(4, 4), (5, 5), (6, 5)]:", dark: false)
#cap("With")
#listing("[(-2, -2), (5, 5), (6, 5)]:", dark: true)
#output("ok -2\nok 5\nok 6", label: "Now")
#text("The new case makes clear that this is only an upper cap. Negative values pass through.")

#rule()
#tag(188, "Choose  ·  Organize and test modules", dark: true)
#tag(6, "Chapter index  ·  Organize and test modules", dark: false)
#tag(216, "Write  ·  Test both ends of a range", dark: false)
#tag(89, "Also  ·  Precompute a lookup", dark: false)
#tag(270, "Syntax  ·  Organize and test modules", dark: false)
#rail(((95, false),(96, false),(97, false),(98, false),(99, false),(100, true),))

#foot(100)

#mast("091   /   Use files and arguments", "Read a command line", 101)
#cap("main.nim")
#listing("import std/parseopt\n\nvar p = initOptParser(@[\"--limit:3\",\n                        \"-v\", \"jobs\"])\nfor kind, key, val in p.getopt():\n  case kind\n  of cmdLongOption: echo key, \"=\", val\n  of cmdShortOption: echo \"flag \", key\n  of cmdArgument: echo \"file \", key\n  of cmdEnd: break", dark: true)
#output("limit=3\nflag v\nfile jobs")
#bar("Read the code")
#listing("initOptParser", dark: false)
#text("Supply an explicit argument sequence for a repeatable run. Use ")#word("initOptParser()")#text(" to read the running program's command line instead.")

#listing("for kind, key, val in p.getopt():", dark: false)
#text("The tag distinguishes short and long options from positional arguments. The key omits the leading dashes; a value remains text until parsed.")

#note[#text("Reject unknown keys before acting. Validate the numeric range of ")#word("limit")#text(" separately. For positional arguments alone, ")#word("commandLineParams()")#text(" from ")#word("std/os")#text(" returns the arguments without the executable name.")]
#bar("Change one line")
#listing("var p = initOptParser(@[\"--limit:3\",", dark: false)
#cap("With")
#listing("var p = initOptParser(@[\"--limit=8\",", dark: true)
#output("limit=8\nflag v\nfile jobs", label: "Now")
#text("The default parser also accepts an equals sign between a long option and its value.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(56, "Also  ·  Parse a closed vocabulary", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, true),(102, false),(103, false),(104, false),(105, false),(106, false),))

#foot(101)

#mast("092   /   Use files and arguments", "Separate a filename", 102)
#cap("main.nim")
#listing("import std/os\n\nlet path = \"logs\" / \"app.03.txt\"\nlet (dir, stem, ext) = splitFile(path)\necho dir, \" \", stem, \" \", ext\necho extractFilename(path.changeFileExt(\"csv\"))", dark: true)
#output("logs app.03 .txt\napp.03.csv")
#bar("Read the code")
#listing("\"logs\" / \"app.03.txt\"", dark: false)
#text("This overload joins path components using the platform's conventions. It does not check for a file on disk.")

#listing("splitFile(path)", dark: false)
#text("The extension includes the final dot. The earlier dot remains part of the stem. The directory excludes the filename.")

#note[#text("Use ")#word("changeFileExt")#text(" to replace a suffix. It computes a new path without renaming anything. Here ")#word("extractFilename")#text(" makes the result independent of the directory separator.")]
#bar("Change one line")
#listing("let path = \"logs\" / \"app.03.txt\"", dark: false)
#cap("With")
#listing("let path = \"logs\" / \"app.03.log\"", dark: true)
#output("logs app.03 .log\napp.03.csv", label: "Now")
#text("The original extension changes, but the same stem still produces the same target name.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(48, "Also  ·  Locate the final delimiter", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, false),(102, true),(103, false),(104, false),(105, false),(106, false),))

#foot(102)

#mast("093   /   Use files and arguments", "Round-trip a temporary file", 103)
#cap("main.nim")
#listing("import std/[tempfiles, os]\n\nproc demo() =\n  let (f, path) = createTempFile(\"row\", \".txt\")\n  defer: removeFile(path)\n  block:\n    defer: f.close()\n    f.writeLine(\"blue\")\n  echo readFile(path).len > 0\n\ndemo()", dark: true)
#output("true")
#bar("Read the code")
#listing("createTempFile(\"row\", \".txt\")", dark: false)
#text("Create a fresh file and receive an open handle plus its actual path. A fixed demonstration filename could overwrite existing data.")

#listing("defer: f.close()", dark: false)
#text("The inner block closes the writer before ")#word("readFile")#text(" reopens the path. The outer cleanup removes the file after the read.")

#note[#text("Use ")#word("readFile")#text(" for a bounded file that fits in memory. Creation, writing and cleanup can fail; this short program lets exceptions reach the caller instead of reporting false success.")]
#bar("Change one line")
#listing("f.writeLine(\"blue\")", dark: false)
#cap("With")
#listing("f.write(\"\")", dark: true)
#output("false", label: "Now")
#text("No bytes are written, not even a terminator. The closed file reads back as an empty string.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(105, "Also  ·  Process a file one line at a time", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, false),(102, false),(103, true),(104, false),(105, false),(106, false),))

#foot(103)

#mast("094   /   Use files and arguments", "Read lines from a stream", 104)
#cap("main.nim")
#listing("import std/streams\n\nproc show(data: string) =\n  let s = newStringStream(data)\n  defer: s.close()\n  var line: string\n  while s.readLine(line):\n    echo \"[\", line, \"]\"\n\nshow(\"a\\n\\nb\")", dark: true)
#output("[a]\n[]\n[b]")
#bar("Read the code")
#listing("while s.readLine(line):", dark: false)
#text("The boolean reports whether a line was read. An empty line is still a successful read and must not be mistaken for end of input.")

#listing("echo \"[\", line, \"]\"", dark: false)
#text("The terminator is absent from the returned line. The brackets reveal the empty middle record.")

#note[#text("Use a string stream to test code that consumes a stream interface without accessing disk. A final line need not end with a newline to be delivered.")]
#bar("Change one line")
#listing("show(\"a\\n\\nb\")", dark: false)
#cap("With")
#listing("show(\"a\\nb\\n\")", dark: true)
#output("[a]\n[b]", label: "Now")
#text("The last newline finishes b. It does not supply another empty record.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(57, "Also  ·  Read a quoted row", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, false),(102, false),(103, false),(104, true),(105, false),(106, false),))

#foot(104)

#mast("095   /   Use files and arguments", "Process a file one line at a time", 105)
#cap("main.nim")
#listing("import std/[tempfiles, os]\n\nproc countRows(data: string): int =\n  let (f, path) = createTempFile(\"in\", \".txt\")\n  defer: removeFile(path)\n  f.close()\n  writeFile(path, data)\n  for line in lines(path):\n    if line.len > 0: inc result\n\necho countRows(\"red\\n\\nblue\")", dark: true)
#output("2")
#bar("Read the code")
#listing("writeFile(path, data)", dark: false)
#text("Write the fixture into the temporary path, replacing its contents. This convenience operation is inappropriate for an existing file you must preserve.")

#listing("for line in lines(path):", dark: false)
#text("Iterate over lines without loading the entire file as a sequence. The iterator handles the file used for reading.")

#note[#text("Only zero-length rows are skipped. A row of spaces is not empty under this policy. To ignore whitespace-only rows as well, test the length after ")#word("strip")#text(".")]
#bar("Change one line")
#listing("echo countRows(\"red\\n\\nblue\")", dark: false)
#cap("With")
#listing("echo countRows(\"red\\n \\nblue\")", dark: true)
#output("3", label: "Now")
#text("A single space turns the previously empty row into a counted row.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(103, "Also  ·  Round-trip a temporary file", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, false),(102, false),(103, false),(104, false),(105, true),(106, false),))

#foot(105)

#mast("096   /   Use files and arguments", "Handle a failed open", 106)
#cap("main.nim")
#listing("import std/[tempfiles, os]\n\nproc look(name: string) =\n  let dir = createTempDir(\"demo\", \"\")\n  defer: removeDir(dir)\n  writeFile(dir / \"a\", \"data\")\n  var f: File\n  if not f.open(dir / name, fmRead):\n    echo \"cannot open\"\n    return\n  defer: f.close()\n  echo f.readAll()\n\nlook(\"b\")", dark: true)
#output("cannot open")
#bar("Read the code")
#listing("f.open(dir / name, fmRead)", dark: false)
#text("This overload takes a writable file handle and reports success as a boolean. A false result does not distinguish absence from other open failures.")

#listing("defer: f.close()", dark: false)
#text("The guard has established that the handle is open. Close it before the earlier deferred directory removal runs.")

#note[#text("Open the file you intend to use rather than checking existence first. A separate existence check can go stale. The ")#word("open")#text(" overload that returns a ")#word("File")#text(" raises ")#word("IOError")#text(" on failure.")]
#bar("Change one line")
#listing("look(\"b\")", dark: false)
#cap("With")
#listing("look(\"a\")", dark: true)
#output("data", label: "Now")
#text("The fixture contains a file named a, so the read and close paths now run.")

#rule()
#tag(189, "Choose  ·  Use files and arguments", dark: true)
#tag(7, "Chapter index  ·  Use files and arguments", dark: false)
#tag(217, "Write  ·  Count blank records too", dark: false)
#tag(63, "Also  ·  Clean up on early exit", dark: false)
#tag(271, "Syntax  ·  Use files and arguments", dark: false)
#rail(((101, false),(102, false),(103, false),(104, false),(105, false),(106, true),))

#foot(106)

#mast("097   /   Exchange data and measure time", "Decode a typed record", 107)
#cap("main.nim")
#listing("import std/[json, jsonutils]\n\ntype Job = object\n  title: string\n  done: bool\n\nlet data = %*{\"title\": \"sort\", \"done\": false}\nlet job = jsonTo(data, Job)\necho job.title, \" \", job.done", dark: true)
#output("sort false")
#bar("Read the code")
#listing("%*", dark: false)
#text("Construct a JSON tree with a nested literal syntax. Unlike parsing a string, this starts with Nim expressions and already typed values.")

#listing("jsonTo(data, Job)", dark: false)
#text("Request a ")#word("Job")#text(" from the tree. The record fields specify the expected names and types. A schema mismatch can raise a conversion error.")

#note[#text("Use typed decoding for a known schema. Validate business rules such as a nonempty title after decoding. Use a dynamic tree when fields have several possible shapes.")]
#bar("Change one line")
#listing("let data = %*{\"title\": \"sort\", \"done\": false}", dark: false)
#cap("With")
#listing("let data = %*{\"title\": \"sort\", \"done\": true}", dark: true)
#output("sort true", label: "Now")
#text("The boolean field changes without changing the schema.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(58, "Also  ·  Inspect a JSON value", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, true),(108, false),(109, false),(110, false),(111, false),(112, false),))

#foot(107)

#mast("098   /   Exchange data and measure time", "Encode nested values", 108)
#cap("main.nim")
#listing("import std/[json, jsonutils]\n\ntype Batch = object\n  ids: seq[int]\n\nlet batch = Batch(ids: @[3, 8])\nlet node = batch.toJson\necho $node\necho node[\"ids\"][0].getInt", dark: true)
#output("{\"ids\":[3,8]}\n3")
#bar("Read the code")
#listing("batch.toJson", dark: false)
#text("Walk the record and build a JSON tree. Its sequence becomes an array. This step returns a node, not serialized bytes.")

#listing("echo $node", dark: false)
#text("Convert the tree to compact JSON text. The next line still indexes the tree, not that text.")

#note[#text("Use direct indexing when the schema and array bounds are known. For incoming data, check the kind and length first. Represent an external contract with a deliberate record rather than exposing private state by accident.")]
#bar("Change one line")
#listing("let batch = Batch(ids: @[3, 8])", dark: false)
#cap("With")
#listing("let batch = Batch(ids: @[8, 3])", dark: true)
#output("{\"ids\":[8,3]}\n8", label: "Now")
#text("Array order survives encoding. The first element changes at both levels.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(107, "Also  ·  Decode a typed record", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, false),(108, true),(109, false),(110, false),(111, false),(112, false),))

#foot(108)

#mast("099   /   Exchange data and measure time", "Read a configuration key", 109)
#cap("main.nim")
#listing("import std/[parsecfg, streams]\n\nlet text = \"[ui]\\nmode=compact\\n\"\nlet cfg = loadConfig(newStringStream(text))\necho cfg.getSectionValue(\"ui\", \"mode\", \"wide\")", dark: true)
#output("compact")
#bar("Read the code")
#listing("loadConfig(newStringStream(text))", dark: false)
#text("Read section and key syntax from an in-memory source. The same lookup works on a configuration loaded from a path.")

#listing("getSectionValue(\"ui\", \"mode\", \"wide\")", dark: false)
#text("Look in section ui for the key mode. The third argument supplies a string when the requested key is absent.")

#note[#text("Defaults belong to a specific key. Convert numeric or enumerated text only after choosing that key's fallback, and decide whether an invalid setting should produce an error.")]
#bar("Change one line")
#listing("let text = \"[ui]\\nmode=compact\\n\"", dark: false)
#cap("With")
#listing("let text = \"[print]\\nmode=compact\\n\"", dark: true)
#output("wide", label: "Now")
#text("The same spelling in a different section no longer overrides the UI default.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(56, "Also  ·  Parse a closed vocabulary", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, false),(108, false),(109, true),(110, false),(111, false),(112, false),))

#foot(109)

#mast("100   /   Exchange data and measure time", "Represent an instant in UTC", 110)
#cap("main.nim")
#listing("import std/times\n\nlet instant = fromUnix(3600)\nlet stamp = instant.utc\necho stamp.format(\"yyyy-MM-dd HH:mm:ss\")", dark: true)
#output("1970-01-01 01:00:00")
#bar("Read the code")
#listing("fromUnix(3600)", dark: false)
#text("Interpret the integer as seconds since the Unix epoch. No local time zone is required to identify the instant.")

#listing("instant.utc", dark: false)
#text("Convert to calendar fields in UTC. Uppercase ")#word("MM")#text(" denotes the month and lowercase ")#word("mm")#text(" the minute in the format string.")

#note[#text("Store an instant when comparing events, and choose a zone when displaying one. Make the zone explicit in an external protocol. Seconds and milliseconds are different units even if both arrive as integers.")]
#bar("Change one line")
#listing("let instant = fromUnix(3600)", dark: false)
#cap("With")
#listing("let instant = fromUnix(-1)", dark: true)
#output("1969-12-31 23:59:59", label: "Now")
#text("One second before the epoch falls on the previous UTC date.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(111, "Also  ·  Subtract two instants", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, false),(108, false),(109, false),(110, true),(111, false),(112, false),))

#foot(110)

#mast("101   /   Exchange data and measure time", "Subtract two instants", 111)
#cap("main.nim")
#listing("import std/times\n\nlet start = fromUnix(10)\nlet stop = start + initDuration(\n  milliseconds = 1750)\nlet elapsed = stop - start\necho elapsed.inSeconds\necho elapsed.inMilliseconds", dark: true)
#output("1\n1750")
#bar("Read the code")
#listing("initDuration(", dark: false)
#text("Construct a fixed interval from named units. Adding it to an instant produces another instant.")

#listing("stop - start", dark: false)
#text("Subtraction yields a ")#word("Duration")#text(". The whole-second conversion loses precision, but the original duration still contains the fractional part.")

#note[#text("Compare durations directly when testing a deadline. Fixed elapsed time differs from calendar arithmetic: a local day crossing a clock change need not last 24 hours.")]
#bar("Change one line")
#listing("milliseconds = 1750)", dark: false)
#cap("With")
#listing("milliseconds = 999)", dark: true)
#output("0\n999", label: "Now")
#text("An interval shorter than one second becomes zero when reduced to whole seconds.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(112, "Also  ·  Check an elapsed budget", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, false),(108, false),(109, false),(110, false),(111, true),(112, false),))

#foot(111)

#mast("102   /   Exchange data and measure time", "Check an elapsed budget", 112)
#cap("main.nim")
#listing("import std/[monotimes, times]\n\nlet start = getMonoTime()\nlet budget = initDuration(seconds = 2)\nlet sample = start + initDuration(\n  milliseconds = 2000)\necho sample - start >= budget", dark: true)
#output("true")
#bar("Read the code")
#listing("getMonoTime()", dark: false)
#text("Capture a point on a monotonic clock. Its origin is not a calendar date, so compare differences from the same clock.")

#listing("sample - start >= budget", dark: false)
#text("Treat equality as expiration. A synthetic sample makes the boundary reproducible without sleeping in the example.")

#note[#text("In a running operation take the second sample with another ")#word("getMonoTime()")#text(" call. Use wall time for a human-readable timestamp and a monotonic clock for an elapsed budget.")]
#bar("Change one line")
#listing("milliseconds = 2000)", dark: false)
#cap("With")
#listing("milliseconds = 1999)", dark: true)
#output("false", label: "Now")
#text("One millisecond remains. No conversion to whole seconds obscures the boundary.")

#rule()
#tag(190, "Choose  ·  Exchange data and measure time", dark: true)
#tag(7, "Chapter index  ·  Exchange data and measure time", dark: false)
#tag(218, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(110, "Also  ·  Represent an instant in UTC", dark: false)
#tag(272, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((107, false),(108, false),(109, false),(110, false),(111, false),(112, true),))

#foot(112)

#mast("103   /   Coordinate asynchronous work", "Wait at the outer boundary", 113)
#cap("main.nim")
#listing("import std/asyncdispatch\n\nproc answer(n: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return n + 1\n\necho waitFor answer(7)", dark: true)
#output("8")
#bar("Read the code")
#listing("Future[int]", dark: false)
#text("The call returns a future representing an eventual integer. The async transformation turns a returned integer into completion of that future.")

#listing("await sleepAsync(1)", dark: false)
#text("Suspend this procedure until the timer completes. The event loop can run other ready work during the wait.")

#note[#text("Use ")#word("await")#text(" inside asynchronous code and ")#word("waitFor")#text(" at the synchronous entry point. This is cooperative scheduling, so a long CPU-bound loop can delay every other task on the same dispatcher.")]
#bar("Change one line")
#listing("return n + 1", dark: false)
#cap("With")
#listing("return n * 2", dark: true)
#output("14", label: "Now")
#text("The future completes with a different payload. The waiting code still extracts an integer.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(114, "Also  ·  Collect two pending results", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, true),(114, false),(115, false),(116, false),(117, false),(118, false),))

#foot(113)

#mast("104   /   Coordinate asynchronous work", "Collect two pending results", 114)
#cap("main.nim")
#listing("import std/asyncdispatch\n\nproc fetch(id: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return id\n\nlet a = fetch(4)\nlet b = fetch(9)\necho waitFor all(a, b)", dark: true)
#output("@[4, 9]")
#bar("Read the code")
#listing("let b = fetch(9)", dark: false)
#text("Start the second operation before waiting for the first. Both can be pending at the same time on one dispatcher.")

#listing("all(a, b)", dark: false)
#text("Combine the futures into one future of a sequence. Successful results correspond to the supplied order, regardless of which timer fires first.")

#note[#text("Creating both futures before waiting permits overlap. Starting the second only after awaiting the first would serialize these independent delays. Overlap alone does not imply parallel CPU execution.")]
#bar("Change one line")
#listing("echo waitFor all(a, b)", dark: false)
#cap("With")
#listing("echo waitFor all(b, a)", dark: true)
#output("@[9, 4]", label: "Now")
#text("The operations start in the original order. Only the requested collection order changes.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(115, "Also  ·  Observe an asynchronous failure", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, false),(114, true),(115, false),(116, false),(117, false),(118, false),))

#foot(114)

#mast("105   /   Coordinate asynchronous work", "Observe an asynchronous failure", 115)
#cap("main.nim")
#listing("import std/asyncdispatch\n\nproc load(ok: bool): Future[int] {.async.} =\n  await sleepAsync(1)\n  if not ok:\n    raise newException(ValueError, \"empty\")\n  return 7\n\ntry:\n  echo waitFor load(false)\nexcept ValueError:\n  echo \"retry\"", dark: true)
#output("retry")
#bar("Read the code")
#listing("raise newException(ValueError, \"empty\")", dark: false)
#text("Failure after suspension completes the future with an exception instead of an integer.")

#listing("echo waitFor load(false)", dark: false)
#text("Waiting observes the failure and transfers control to the handler. There is no integer to print on that path.")

#note[#text("Put the handler around the operation that observes completion. Dropping a future can hide its failure. Use ")#word("await")#text(" within another async procedure so failures can propagate to its caller.")]
#bar("Change one line")
#listing("echo waitFor load(false)", dark: false)
#cap("With")
#listing("echo waitFor load(true)", dark: true)
#output("7", label: "Now")
#text("Successful completion provides the integer and bypasses the retry path.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(62, "Also  ·  Add context and rethrow", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, false),(114, false),(115, true),(116, false),(117, false),(118, false),))

#foot(115)

#mast("106   /   Coordinate asynchronous work", "Wait for a worker thread", 116)
#cap("main.nim")
#listing("proc work(n: int) {.thread.} =\n  echo n * n\n\nvar worker: Thread[int]\ncreateThread(worker, work, 6)\njoinThread(worker)\necho \"done\"", dark: true)
#output("36\ndone")
#bar("Read the code")
#listing("Thread[int]", dark: false)
#text("The type argument describes the worker's input, not a return type. This thread procedure receives an integer by value.")

#listing("joinThread(worker)", dark: false)
#text("Wait for the worker to terminate before printing the completion marker. Only one thread writes output at a time here.")

#note[#text("Thread creation has a cost. Prefer a bounded set of workers for many small jobs. Joining orders completion; it does not protect concurrent writes made before the join.")]
#bar("Change one line")
#listing("createThread(worker, work, 6)", dark: false)
#cap("With")
#listing("createThread(worker, work, 7)", dark: true)
#output("49\ndone", label: "Now")
#text("The worker receives another integer. The completion marker still comes last.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(117, "Also  ·  Count across threads", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, false),(114, false),(115, false),(116, true),(117, false),(118, false),))

#foot(116)

#mast("107   /   Coordinate asynchronous work", "Count across threads", 117)
#cap("main.nim")
#listing("import std/atomics\n\nvar count: Atomic[int]\nproc add(n: int) {.thread.} =\n  for i in 0 ..< n:\n    discard count.fetchAdd(1)\n\nvar a, b: Thread[int]\ncreateThread(a, add, 10)\ncreateThread(b, add, 20)\njoinThreads(a, b)\necho count.load()", dark: true)
#output("30")
#bar("Read the code")
#listing("count.fetchAdd(1)", dark: false)
#text("Read and increment as one atomic operation. The discarded return value is the previous count. A separate load and store could lose updates.")

#listing("joinThreads(a, b)", dark: false)
#text("Wait for both workers. Only then is the final load guaranteed to include all increments.")

#note[#text("An atomic protects an operation on that atomic value. It does not turn a collection of related writes into a transaction. Use a lock when one invariant spans multiple fields.")]
#bar("Change one line")
#listing("createThread(b, add, 20)", dark: false)
#cap("With")
#listing("createThread(b, add, 0)", dark: true)
#output("10", label: "Now")
#text("The second worker performs zero iterations. The first still contributes ten.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(118, "Also  ·  Protect a pair of updates", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, false),(114, false),(115, false),(116, false),(117, true),(118, false),))

#foot(117)

#mast("108   /   Coordinate asynchronous work", "Protect a pair of updates", 118)
#cap("main.nim")
#listing("import std/locks\n\nvar gate: Lock\nvar total, jobs: int\nproc record(n: int) {.thread.} =\n  withLock gate:\n    total += n\n    inc jobs\n\ninitLock(gate)\nvar a, b: Thread[int]\ncreateThread(a, record, 3)\ncreateThread(b, record, 5)\njoinThreads(a, b)\ndeinitLock(gate)\necho total, \"/\", jobs", dark: true)
#output("8/2")
#bar("Read the code")
#listing("withLock gate:", dark: false)
#text("Take the same lock for both writes and release it on leaving the protected block. A concurrent reader of the pair must follow the same protocol.")

#listing("deinitLock(gate)", dark: false)
#text("The joins ensure no worker can still use the lock. The final read needs no lock because all writers have stopped.")

#note[#text("Initialize synchronization before starting workers. Keep the critical section short and avoid blocking calls while holding the lock. This example shares only plain integers across threads.")]
#bar("Change one line")
#listing("createThread(b, record, 5)", dark: false)
#cap("With")
#listing("createThread(b, record, 0)", dark: true)
#output("3/2", label: "Now")
#text("A zero contribution still represents a completed job, so the denominator stays two.")

#rule()
#tag(191, "Choose  ·  Coordinate asynchronous work", dark: true)
#tag(7, "Chapter index  ·  Coordinate asynchronous work", dark: false)
#tag(219, "Write  ·  Preserve request order", dark: false)
#tag(117, "Also  ·  Count across threads", dark: false)
#tag(273, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((113, false),(114, false),(115, false),(116, false),(117, false),(118, true),))

#foot(118)

#mast("109   /   Calculate within bounds", "Widen before adding", 119)
#cap("main.nim")
#listing("let a = 250'u8\nlet b = 10'u8\nlet sum = int(a) + int(b)\necho sum", dark: true)
#output("260")
#bar("Read the code")
#listing("250'u8", dark: false)
#text("The suffix fixes an unsigned eight-bit type. It represents values from 0 through 255, so 250 fits but the mathematical sum does not.")

#listing("int(a) + int(b)", dark: false)
#text("Convert both operands before adding. The wider operation can represent every possible sum of two bytes.")

#note[#text("Choose the arithmetic type separately from the storage type. For a sum of two signed 32-bit quantities use ")#word("int64")#text(" when ")#word("int")#text(" itself might be only 32 bits wide.")]
#bar("Change one line")
#listing("let sum = int(a) + int(b)", dark: false)
#cap("With")
#listing("let sum = int(a + b)", dark: true)
#output("4", label: "Now")
#text("Unsigned byte addition wraps modulo 256. Converting the wrapped value to an integer cannot recover the lost 256.")

#bar("Compiler check · rejected")
#listing("let a = 256'u8", dark: true)
#output("range", label: "Error")
#text("The literal itself must fit the stated width. Widen the input type if 256 is a legitimate value.")

#cap("Use instead")
#listing("let a = 250'u8", dark: false)
#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(120, "Also  ·  Check a length before adding", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, true),(120, false),(121, false),(122, false),(123, false),(124, false),))

#foot(119)

#mast("110   /   Calculate within bounds", "Check a length before adding", 120)
#cap("main.nim")
#listing("func fits(used, extra, limit: int): bool =\n  used >= 0 and extra >= 0 and\n    used <= limit and extra <= limit - used\n\nlet cap = high(int)\necho fits(cap - 2, 2, cap)\necho fits(cap - 2, 3, cap)", dark: true)
#output("true\nfalse")
#bar("Read the code")
#listing("used <= limit", dark: false)
#text("Earlier tests have already established that ")#word("used")#text(" is nonnegative. Only if the limit is at least that large will subtraction run.")

#listing("extra <= limit - used", dark: false)
#text("Compare the request with the remaining space. The code never needs to represent the sum of two lengths that might overflow.")

#note[#text("Writing ")#word("used + extra <= limit")#text(" puts the potentially overflowing operation before the guard. Here the subtraction is safe even when the limit is the largest representable integer.")]
#bar("Change one line")
#listing("let cap = high(int)", dark: false)
#cap("With")
#listing("let cap = 1", dark: true)
#output("false\nfalse", label: "Now")
#text("The derived ")#word("used")#text(" is now negative. The first guard rejects both calls without attempting subtraction.")

#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(28, "Also  ·  Validate a bounded integer", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, false),(120, true),(121, false),(122, false),(123, false),(124, false),))

#foot(120)

#mast("111   /   Calculate within bounds", "Round a negative measurement", 121)
#cap("main.nim")
#listing("import std/math\n\nlet position = -1.2\necho int(position)\necho int(floor(position))\necho int(ceil(position))", dark: true)
#output("-1\n-2\n-1")
#bar("Read the code")
#listing("int(position)", dark: false)
#text("For this finite in-range value, integer conversion discards the fractional part toward zero.")

#listing("int(floor(position))", dark: false)
#word("floor")#text(" chooses the greatest integral value no larger than the input. A point at minus 1.2 belongs to the grid cell starting at minus 2.")

#note[#text("Use ")#word("ceil")#text(" for the next integral boundary at or above a value. Guard the domain before converting arbitrary floats: a NaN, infinity or a value outside the integer range is not a valid coordinate.")]
#bar("Change one line")
#listing("let position = -1.2", dark: false)
#cap("With")
#listing("let position = 1.2", dark: true)
#output("1\n1\n2", label: "Now")
#text("For a positive coordinate truncation agrees with floor. Testing only positive positions can conceal a grid bug.")

#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(16, "Also  ·  Split seconds into parts", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, false),(120, false),(121, true),(122, false),(123, false),(124, false),))

#foot(121)

#mast("112   /   Calculate within bounds", "Compare approximate readings", 122)
#cap("main.nim")
#listing("let measured = 0.1 + 0.2\nlet target = 0.3\nlet tolerance = 1e-12\necho measured == target\necho abs(measured - target) <= tolerance", dark: true)
#output("false\ntrue")
#bar("Read the code")
#listing("0.1 + 0.2", dark: false)
#text("These decimal fractions do not have exact finite binary representations. On this target their rounded sum differs slightly from the representation of 0.3.")

#listing("abs(measured - target) <= tolerance", dark: false)
#text("Compare the absolute error with an allowed distance in the same unit as the measurements. The small discrepancy fits.")

#note[#text("This absolute tolerance is specific to the scale of the example. When scales vary widely, consider a relative term too. For exact money amounts use a deliberate integer unit rather than an approximate comparison.")]
#bar("Change one line")
#listing("let tolerance = 1e-12", dark: false)
#cap("With")
#listing("let tolerance = 0.0", dark: true)
#output("false\nfalse", label: "Now")
#text("A zero tolerance now rejects even this small finite difference.")

#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(121, "Also  ·  Round a negative measurement", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, false),(120, false),(121, false),(122, true),(123, false),(124, false),))

#foot(122)

#mast("113   /   Calculate within bounds", "Unpack two bytes explicitly", 123)
#cap("main.nim")
#listing("let packet = [0x01'u8, 0x02'u8]\nlet first = uint16(packet[0])\nlet second = uint16(packet[1])\nlet n = (first shl 8) or second\necho n, \" \", n and 0xFF'u16", dark: true)
#output("258 2")
#bar("Read the code")
#listing("uint16(packet[0])", dark: false)
#text("Widen before shifting. The high byte needs eight more positions than its original type provides.")

#listing("(first shl 8) or second", dark: false)
#text("Put the first byte in the upper eight bits and combine the second with bitwise ")#word("or")#text(". The low-byte mask keeps only the bottom eight bits.")

#note[#text("State the wire order explicitly. The formula uses no assumptions about host layout or alignment. For this layout ")#word("n shr 8")#text(" recovers the first byte. Check dynamic packet lengths before indexing.")]
#bar("Change one line")
#listing("let n = (first shl 8) or second", dark: false)
#cap("With")
#listing("let n = (second shl 8) or first", dark: true)
#output("513 1", label: "Now")
#text("Reversing the byte roles changes the value from 256 plus 2 to 512 plus 1.")

#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(119, "Also  ·  Widen before adding", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, false),(120, false),(121, false),(122, false),(123, true),(124, false),))

#foot(123)

#mast("114   /   Calculate within bounds", "Wrap a cursor backwards", 124)
#cap("main.nim")
#listing("import std/math\n\nlet step = -1\nlet size = 5\necho step mod size\necho floorMod(step, size)", dark: true)
#output("-1\n4")
#bar("Read the code")
#listing("step mod size", dark: false)
#text("A negative dividend can leave a negative remainder. It cannot be used directly as a zero-based array position.")

#listing("floorMod(step, size)", dark: false)
#text("With a positive size, floor-based division places the residue in the interval from zero up to but excluding the size.")

#note[#text("For a cyclic cursor, require a nonempty buffer before taking a modulus. If the current position and delta can be large, also guard their addition before wrapping.")]
#bar("Change one line")
#listing("let step = -1", dark: false)
#cap("With")
#listing("let step = 6", dark: true)
#output("1\n1", label: "Now")
#text("Both definitions agree for this positive step. A backward test is needed to distinguish them.")

#rule()
#tag(192, "Choose  ·  Calculate within bounds", dark: true)
#tag(8, "Chapter index  ·  Calculate within bounds", dark: false)
#tag(220, "Write  ·  Add two byte counts", dark: false)
#tag(74, "Also  ·  Drain a queue in order", dark: false)
#tag(274, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((119, false),(120, false),(121, false),(122, false),(123, false),(124, true),))

#foot(124)

#mast("115   /   Reshape collections", "Construct while filtering", 125)
#cap("main.nim")
#listing("import std/sugar\n\nlet changes = [-3, 4, 0, 7]\nlet credits = collect:\n  for x in changes:\n    if x > 0:\n      x * 100\necho credits", dark: true)
#output("@[400, 700]")
#bar("Read the code")
#listing("let credits = collect:", dark: false)
#text("The macro constructs a collection from the values emitted by the indented body. The bare result expression here selects a sequence.")

#listing("x * 100", dark: false)
#text("Each accepted item supplies one converted amount. Rejected items contribute no placeholder to the output.")

#note[#text("For one filter followed by one transformation this spelling keeps the selection and conversion together. An explicit loop is easier when each rejected item also needs an error report.")]
#bar("Change one line")
#listing("if x > 0:", dark: false)
#cap("With")
#listing("if x >= 0:", dark: true)
#output("@[400, 0, 700]", label: "Now")
#text("Zero now contributes a real entry in its original relative position.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(42, "Also  ·  Keep matching elements", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, true),(126, false),(127, false),(128, false),(129, false),(130, false),))

#foot(125)

#mast("116   /   Reshape collections", "Pair parallel columns", 126)
#cap("main.nim")
#listing("import std/sequtils\n\nlet tags = [\"a\", \"b\", \"c\"]\nlet counts = [2, 7]\nlet rows = zip(tags, counts)\nfor (tag, n) in rows:\n  echo tag, \":\", n", dark: true)
#output("a:2\nb:7")
#bar("Read the code")
#listing("zip(tags, counts)", dark: false)
#text("The result is a sequence of pairs. It stops at the shorter input, so the final tag has no corresponding row.")

#listing("for (tag, n) in rows:", dark: false)
#text("Parentheses destructure the tuple in each element. Without them the two loop names would request an index and a whole pair.")

#note[#text("Check equal lengths first if dropping an unmatched value would corrupt a report. ")#word("unzip")#text(" separates an existing sequence of pairs into columns but cannot recover discarded input.")]
#bar("Change one line")
#listing("let counts = [2, 7]", dark: false)
#cap("With")
#listing("let counts = [2, 7, 0]", dark: true)
#output("a:2\nb:7\nc:0", label: "Now")
#text("Supplying a real zero count gives the final tag a partner.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(72, "Also  ·  Yield positions with values", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, false),(126, true),(127, false),(128, false),(129, false),(130, false),))

#foot(126)

#mast("117   /   Reshape collections", "Initialize independent cells", 127)
#cap("main.nim")
#listing("import std/sequtils\n\ntype Cell = ref object\n  hits: int\n\nlet cells = newSeqWith(3, Cell())\ninc cells[0].hits\necho cells.mapIt(it.hits)", dark: true)
#output("@[1, 0, 0]")
#bar("Read the code")
#listing("newSeqWith(3, Cell())", dark: false)
#text("The initialization expression runs for each element. Three constructor calls produce three independent objects.")

#listing("inc cells[0].hits", dark: false)
#text("The sequence binding is immutable, but a reference inside it permits updating its target. Only the first object's counter changes.")

#note[#text("For a rectangular value grid use ")#word("newSeqWith(rows, newSeq[int](cols))")#text(". For reference elements, decide explicitly whether repeated entries should share an identity.")]
#bar("Change one line")
#listing("let cells = newSeqWith(3, Cell())", dark: false)
#cap("With")
#listing("let cells = repeat(Cell(), 3)", dark: true)
#output("@[1, 1, 1]", label: "Now")
#text("The constructor ran once. Repeating that reference gave all three slots access to one counter.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(66, "Also  ·  Find sharing inside a copy", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, false),(126, false),(127, true),(128, false),(129, false),(130, false),))

#foot(127)

#mast("118   /   Reshape collections", "Reverse a copy or the source", 128)
#cap("main.nim")
#listing("import std/algorithm\n\nvar order = @[1, 2, 3, 4]\nlet saved = order.reversed\norder.reverse(1, 2)\necho order\necho saved", dark: true)
#output("@[1, 3, 2, 4]\n@[4, 3, 2, 1]")
#bar("Read the code")
#listing("order.reversed", dark: false)
#text("Return a new sequence in reverse order. The original still starts with 1 before the next statement.")

#listing("order.reverse(1, 2)", dark: false)
#text("Reverse the inclusive interval from index 1 to index 2 in the existing sequence. Only the middle pair trades places.")

#note[#text("Use a separate result when both orderings matter. In-place reversal can reuse the existing storage. Check the bounds before calling the interval form on a dynamic window.")]
#bar("Change one line")
#listing("order.reverse(1, 2)", dark: false)
#cap("With")
#listing("order.reverse()", dark: true)
#output("@[4, 3, 2, 1]\n@[4, 3, 2, 1]", label: "Now")
#text("Both operations now cover the entire input. Equal contents do not make the two sequences aliases.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(33, "Also  ·  Copy a sequence of strings", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, false),(126, false),(127, false),(128, true),(129, false),(130, false),))

#foot(128)

#mast("119   /   Reshape collections", "Remove runs of repeated values", 129)
#cap("main.nim")
#listing("import std/sequtils\n\nlet ids = @[2, 2, 5, 5, 5, 9]\nlet unique = ids.deduplicate(isSorted = true)\necho unique", dark: true)
#output("@[2, 5, 9]")
#bar("Read the code")
#listing("isSorted = true", dark: false)
#text("Promise that equal items are already grouped by sorting. The algorithm can compare adjacent values instead of looking through the previous output.")

#listing("let unique =", dark: false)
#text("The result owns the retained sequence. The input still contains all six entries.")

#note[#text("Do not assert sortedness for arbitrary arrival order. A set plus an output sequence preserves first occurrence efficiently for hashable values. The general ")#word("deduplicate")#text(" path may search the growing output repeatedly.")]
#bar("Change one line")
#listing("let ids = @[2, 2, 5, 5, 5, 9]", dark: false)
#cap("With")
#listing("let ids = @[2, 2, 2, 2, 2, 2]", dark: true)
#output("@[2]", label: "Now")
#text("One run of six equal values yields one representative.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(39, "Also  ·  Keep the first occurrence", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, false),(126, false),(127, false),(128, false),(129, true),(130, false),))

#foot(129)

#mast("120   /   Reshape collections", "Sort by a derived key", 130)
#cap("main.nim")
#listing("import std/algorithm\n\nlet names = @[\"pear\", \"kiwi\", \"fig\"]\nlet short = names.sortedByIt(it.len)\necho short[0], \" \", short[1]\necho names[0]", dark: true)
#output("fig pear\npear")
#bar("Read the code")
#listing("names.sortedByIt(it.len)", dark: false)
#text("Return a sequence ordered by length. The stable sort preserves input order for pear and kiwi, which have equal keys.")

#listing("echo names[0]", dark: false)
#text("The original still begins with pear. ")#word("sortedByIt")#text(" creates a separate ordering rather than mutating the source.")

#note[#text("Supply a pure key expression: comparisons can evaluate it repeatedly. If computing a key is expensive, first store one key per record, sort the decorated records and then project the values.")]
#bar("Change one line")
#listing("let short = names.sortedByIt(it.len)", dark: false)
#cap("With")
#listing("let short = names.sortedByIt(it)", dark: true)
#output("fig kiwi\npear", label: "Now")
#text("Lexical order breaks the length tie in the opposite direction while leaving the input alone.")

#rule()
#tag(193, "Choose  ·  Reshape collections", dark: true)
#tag(8, "Chapter index  ·  Reshape collections", dark: false)
#tag(221, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(44, "Also  ·  Break ties in a ranking", dark: false)
#tag(275, "Syntax  ·  Reshape collections", dark: false)
#rail(((125, false),(126, false),(127, false),(128, false),(129, false),(130, true),))

#foot(130)

#mast("121   /   Define operations on a type", "Give a value a display spelling", 131)
#cap("main.nim")
#listing("type Version = object\n  major, minor: int\n\nfunc `$`(v: Version): string =\n  $v.major & \".\" & $v.minor\n\nlet current = Version(major: 2, minor: 4)\necho \"release \", current", dark: true)
#output("release 2.4")
#bar("Read the code")
#listing("func `$`(v: Version): string =", dark: false)
#text("Backticks let the dollar operator appear in the declaration's name slot. Its result type is the text representation of a version.")

#listing("echo \"release \", current", dark: false)
#word("echo")#text(" converts its arguments to strings. The new overload handles the object while the built-in integer overloads handle its fields.")

#note[#text("A display spelling need not be a stable storage format. Use a separate encoder if another system will parse the representation or if fields must be escaped.")]
#bar("Change one line")
#listing("$v.major & \".\" & $v.minor", dark: false)
#cap("With")
#listing("\"v\" & $v.major & \".\" & $v.minor", dark: true)
#output("release v2.4", label: "Now")
#text("The prefix is part of the value's display operation. The printing call does not change.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(50, "Also  ·  Format a report row", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, true),(132, false),(133, false),(134, false),(135, false),(136, false),))

#foot(131)

#mast("122   /   Define operations on a type", "Expose indexed reads and writes", 132)
#cap("main.nim")
#listing("type Grid = object\n  data: array[4, int]\n\ntype Axis = range[0..1]\nfunc `[]`(g: Grid; y, x: Axis): int =\n  g.data[y * 2 + x]\nproc `[]=`(g: var Grid; y, x: Axis;\n           n: int) =\n  g.data[y * 2 + x] = n\n\nvar g: Grid\ng[1, 0] = 8\necho g[1, 0], \" \", g[0, 1]", dark: true)
#output("8 0")
#bar("Read the code")
#listing("func `[]`(g: Grid; y, x: Axis): int =", dark: false)
#text("A two-index read maps a row and column into one flat slot. A two-by-two grid has a stride of two.")

#listing("g[1, 0] = 8", dark: false)
#text("Assignment syntax calls the separate ")#word("[]=")#text(" operation with the value last. It needs a writable receiver.")

#note[#text("The small range type restricts each coordinate independently. Checking only the flat index could accidentally treat an excessive column as the start of the next row.")]
#bar("Change one line")
#listing("g[1, 0] = 8", dark: false)
#cap("With")
#listing("g[0, 1] = 8", dark: true)
#output("0 8", label: "Now")
#text("Swapping row and column selects flat slot one rather than two. The read order stays the same.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(67, "Also  ·  Return a writable slot", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, false),(132, true),(133, false),(134, false),(135, false),(136, false),))

#foot(132)

#mast("123   /   Define operations on a type", "Validate a property update", 133)
#cap("main.nim")
#listing("type Volume = object\n  level: int\n\nfunc percent(v: Volume): int = v.level\nproc `percent=`(v: var Volume; n: int) =\n  v.level = clamp(n, 0, 100)\n\nvar v: Volume\nv.percent = 120\necho v.percent", dark: true)
#output("100")
#bar("Read the code")
#listing("`percent=`", dark: false)
#text("The trailing equals sign belongs to the setter's name. Reading ")#word("percent")#text(" calls the separate getter.")

#listing("v.percent = 120", dark: false)
#text("There is no field named percent. The assignment calls the setter, which stores the nearest allowed level.")

#note[#text("Clamping is a deliberate policy for a control. If a rejected update must be reported to the caller, a named procedure with a success result communicates more than property syntax.")]
#bar("Change one line")
#listing("v.percent = 120", dark: false)
#cap("With")
#listing("v.percent = -3", dark: true)
#output("0", label: "Now")
#text("The lower end of the allowed interval now supplies the stored value.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(97, "Also  ·  Hide writable fields", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, false),(132, false),(133, true),(134, false),(135, false),(136, false),))

#foot(133)

#mast("124   /   Define operations on a type", "Iterate over a custom range", 134)
#cap("main.nim")
#listing("type Span = object\n  first, stop: int\n\niterator items(s: Span): int =\n  for i in s.first ..< s.stop:\n    yield i\n\nlet morning = Span(first: 8, stop: 11)\nfor hour in morning:\n  echo hour", dark: true)
#output("8\n9\n10")
#bar("Read the code")
#listing("iterator items(s: Span): int =", dark: false)
#text("Define the single-value traversal for a span. The range excludes its end, so adjacent windows can share a boundary without repeating it.")

#listing("for hour in morning:", dark: false)
#text("A single loop variable selects ")#word("items(morning)")#text(" automatically. The loop does not need to know how the span is stored.")

#note[#text("Use ")#word("items")#text(" for the natural element order. Add ")#word("pairs")#text(" if the type has a meaningful index or key too. Name alternative traversal orders explicitly.")]
#bar("Change one line")
#listing("let morning = Span(first: 8, stop: 11)", dark: false)
#cap("With")
#listing("let morning = Span(first: 8, stop: 9)", dark: true)
#output("8", label: "Now")
#text("A one-hour span emits one start position even though its endpoints are different.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(71, "Also  ·  Yield values on demand", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, false),(132, false),(133, false),(134, true),(135, false),(136, false),))

#foot(134)

#mast("125   /   Define operations on a type", "Support indexed traversal", 135)
#cap("main.nim")
#listing("type Page = object\n  start: int\n  names: seq[string]\n\niterator pairs(p: Page): (int, string) =\n  for i, name in p.names:\n    yield (p.start + i, name)\n\nlet p = Page(start: 8, names: @[\"a\", \"b\"])\nfor pos, name in p:\n  echo pos, \" \", name", dark: true)
#output("8 a\n9 b")
#bar("Read the code")
#listing("iterator pairs(p: Page): (int, string) =", dark: false)
#text("A two-name loop over a page asks for a ")#word("pairs")#text(" iterator. This one supplies a global position as the first component.")

#listing("yield (p.start + i, name)", dark: false)
#text("The inner loop indexes the local sequence from zero. Add the page offset exactly once before emitting a pair.")

#note[#text("A custom index need not be a valid local sequence index. Document whether consumers receive offsets, stable identifiers or keys so they do not index the wrong collection.")]
#bar("Change one line")
#listing("let p = Page(start: 8, names: @[\"a\", \"b\"])", dark: false)
#cap("With")
#listing("let p = Page(start: 0, names: @[\"a\", \"b\"])", dark: true)
#output("0 a\n1 b", label: "Now")
#text("The local and global positions happen to coincide on the first page.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(134, "Also  ·  Iterate over a custom range", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, false),(132, false),(133, false),(134, false),(135, true),(136, false),))

#foot(135)

#mast("126   /   Define operations on a type", "Define identity for a lookup", 136)
#cap("main.nim")
#listing("import std/[hashes, tables]\n\ntype User = object\n  id: int\n  name: string\nfunc `==`(a, b: User): bool = a.id == b.id\nfunc hash(u: User): Hash = hash(u.id)\n\nvar hits = initTable[User, int]()\nhits[User(id: 7, name: \"Jo\")] = 3\nlet key = User(id: 7, name: \"Bo\")\necho hits.getOrDefault(key)", dark: true)
#output("3")
#bar("Read the code")
#listing("a.id == b.id", dark: false)
#text("This application defines identity by id alone. Different display names do not make two keys distinct.")

#listing("hash(u.id)", dark: false)
#text("Hash using the same identity fields. Keys that compare equal must produce equal hashes. Equal hashes alone do not imply equal keys.")

#note[#text("Keep identity stable while a key is stored. A table keyed directly by integer ids may be simpler if names are display data. This custom type makes the lookup policy explicit across uses.")]
#bar("Change one line")
#listing("let key = User(id: 7, name: \"Bo\")", dark: false)
#cap("With")
#listing("let key = User(id: 8, name: \"Jo\")", dark: true)
#output("0", label: "Now")
#text("Matching the old display name cannot compensate for a different id. The miss returns the integer default.")

#rule()
#tag(194, "Choose  ·  Define operations on a type", dark: true)
#tag(8, "Chapter index  ·  Define operations on a type", dark: false)
#tag(222, "Write  ·  Format coordinates consistently", dark: false)
#tag(35, "Also  ·  Separate absence from zero", dark: false)
#tag(276, "Syntax  ·  Define operations on a type", dark: false)
#rail(((131, false),(132, false),(133, false),(134, false),(135, false),(136, true),))

#foot(136)

#mast("127   /   Read unfamiliar declarations", "Recognize the same identifier", 137)
#cap("main.nim")
#listing("let itemCount = 3\nlet ItemCount = 9\necho item_count, \" \", ItemCount", dark: true)
#output("3 9")
#bar("Read the code")
#listing("item_count", dark: false)
#text("This spelling finds ")#word("itemCount")#text(". Nim ignores underscores and differences in ASCII letter case after the first character in ordinary identifier comparisons.")

#listing("let ItemCount = 9", dark: false)
#text("The first character remains case-sensitive. The capital I makes this a different name despite the identical suffix.")

#note[#text("Keep one spelling throughout your own code. Style-insensitive matching helps when reading bindings or older APIs. It does not change how string comparisons or string-keyed tables behave.")]
#bar("Change one line")
#listing("echo item_count, \" \", ItemCount", dark: false)
#cap("With")
#listing("echo itemCount, \" \", itemCOUNT", dark: true)
#output("3 3", label: "Now")
#text("Both names now start with lowercase i. Later changes of capitalization no longer distinguish them.")

#bar("Compiler check · rejected")
#listing("let item_count = 9", dark: true)
#output("redefinition", label: "Error")
#text("A second declaration in the same scope collides with the first because the underscore adds no distinction.")

#cap("Use instead")
#listing("let ItemCount = 9", dark: false)
#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(96, "Also  ·  Control visible names", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, true),(138, false),(139, false),(140, false),(141, false),(142, false),))

#foot(137)

#mast("128   /   Read unfamiliar declarations", "Give a local calculation scope", 138)
#cap("main.nim")
#listing("let price = 50\nlet due = block:\n  let discount = 7\n  let price = 40\n  price - discount\necho price, \" \", due", dark: true)
#output("50 33")
#bar("Read the code")
#listing("let due = block:", dark: false)
#text("The block's final expression supplies the value, while its intermediate names stay local to the block.")

#listing("let price = 40", dark: false)
#text("This declaration shadows the outer binding until the end of the block. It does not assign to the outer ")#word("let")#text(".")

#note[#text("Use a block expression to keep a one-off calculation together. If the name hiding is accidental, prefer an explicit name such as ")#word("salePrice")#text(". A procedure is a better boundary for repeated use.")]
#bar("Change one line")
#listing("let price = 40", dark: false)
#cap("With")
#listing("let salePrice = 40", dark: true)
#output("50 43", label: "Now")
#text("The subtraction still refers to ")#word("price")#text(". Renaming only the inner declaration makes it read the outer 50 instead.")

#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(12, "Also  ·  Choose a value lazily", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, false),(138, true),(139, false),(140, false),(141, false),(142, false),))

#foot(138)

#mast("129   /   Read unfamiliar declarations", "Supply field defaults", 139)
#cap("main.nim")
#listing("type Retry = object\n  attempts: int = 3\n  waitMs: int = 50\n\nlet custom = Retry(waitMs: 0)\nlet base = Retry()\necho custom.attempts, \" \", custom.waitMs\necho base.attempts, \" \", base.waitMs", dark: true)
#output("3 0\n3 50")
#bar("Read the code")
#listing("attempts: int = 3", dark: false)
#text("Give a field a default in the type declaration. An object constructor can omit it without getting the usual integer zero.")

#listing("Retry(waitMs: 0)", dark: false)
#text("Supplying zero intentionally overrides the default. The constructor distinguishes an omitted field from an explicitly supplied zero.")

#note[#text("Defaults keep ordinary construction short. If fields constrain each other, use a validating factory and keep invalid combinations out of the public interface.")]
#bar("Change one line")
#listing("let custom = Retry(waitMs: 0)", dark: false)
#cap("With")
#listing("let custom = Retry(attempts: 0)", dark: true)
#output("0 50\n3 50", label: "Now")
#text("Only the named field loses its default. The independently constructed base remains unchanged.")

#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(23, "Also  ·  Copy a value object", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, false),(138, false),(139, true),(140, false),(141, false),(142, false),))

#foot(139)

#mast("130   /   Read unfamiliar declarations", "Make a return value optional to use", 140)
#cap("main.nim")
#listing("proc addOne(xs: var seq[int]; n: int):\n    int {.discardable.} =\n  xs.add n\n  xs.len\n\nvar ids: seq[int]\naddOne(ids, 5)\nlet size = addOne(ids, 8)\necho size, \" \", ids", dark: true)
#output("2 @[5, 8]")
#bar("Read the code")
#listing("{.discardable.}", dark: false)
#text("The procedure returns the new length. This pragma lets a caller use just the mutation without writing an explicit ")#word("discard")#text(".")

#listing("let size = addOne(ids, 8)", dark: false)
#text("Another call captures the same procedure's result. The pragma has no effect on whether the body runs.")

#note[#text("Reserve this convention for operations with a meaningful primary side effect. Keep failure indicators hard to ignore. An ordinary unused return value can be explicitly discarded at an individual call site.")]
#bar("Change one line")
#listing("addOne(ids, 5)", dark: false)
#cap("With")
#listing("discard addOne(ids, 3)", dark: true)
#output("2 @[3, 8]", label: "Now")
#text("Writing ")#word("discard")#text(" explicitly still performs the first insertion. Only the inserted number changes.")

#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(19, "Also  ·  Update only on success", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, false),(138, false),(139, false),(140, true),(141, false),(142, false),))

#foot(140)

#mast("131   /   Read unfamiliar declarations", "Declare a later procedure", 141)
#cap("main.nim")
#listing("func odd(n: int): bool\n\nfunc even(n: int): bool =\n  if n == 0: true else: odd(n - 1)\n\nfunc odd(n: int): bool =\n  if n == 0: false else: even(n - 1)\n\necho even(4)", dark: true)
#output("true")
#bar("Read the code")
#listing("func odd(n: int): bool", dark: false)
#text("The first line ends without an equals sign or body. It makes the signature available before the implementation below.")

#listing("else: even(n - 1)", dark: false)
#text("Now both directions of the dependency can be resolved. For this small nonnegative input each call decreases the distance to zero.")

#note[#text("This illustrates declaration order. In actual parity code use ")#word("mod")#text(" to avoid recursion and to cover negative inputs. A forward declaration is useful when two procedures genuinely need one another.")]
#bar("Change one line")
#listing("echo even(4)", dark: false)
#cap("With")
#listing("echo even(5)", dark: true)
#output("false", label: "Now")
#text("One more step reaches the opposite base case. The two procedures agree about where the sequence stops.")

#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(95, "Also  ·  Export a small API", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, false),(138, false),(139, false),(140, false),(141, true),(142, false),))

#foot(141)

#mast("132   /   Read unfamiliar declarations", "Visit unlike fields", 142)
#cap("main.nim")
#listing("type ResultRow = object\n  name: string\n  count: int\n  active: bool\n\nlet r = ResultRow(name: \"ink\", count: 4)\nfor key, value in fieldPairs(r):\n  when value is int:\n    echo key, \"=\", value", dark: true)
#output("count=4")
#bar("Read the code")
#listing("fieldPairs(r)", dark: false)
#text("The compiler expands a traversal over fields. Each expansion can have a different type for ")#word("value")#text("; no heterogeneous sequence is needed.")

#listing("when value is int:", dark: false)
#text("Select the body at compile time for the integer field. Only its name and value reach ")#word("echo")#text(".")

#note[#text("This is useful for small structural utilities. Depending on field names couples the output to the type declaration, so define an explicit schema when external consumers require stable keys.")]
#bar("Change one line")
#listing("when value is int:", dark: false)
#cap("With")
#listing("when value is bool:", dark: true)
#output("active=false", label: "Now")
#text("The boolean field was not set by the constructor. Its default is now visible.")

#rule()
#tag(195, "Choose  ·  Read unfamiliar declarations", dark: true)
#tag(9, "Chapter index  ·  Read unfamiliar declarations", dark: false)
#tag(223, "Write  ·  Override just the delay", dark: false)
#tag(88, "Also  ·  Specialize a branch", dark: false)
#tag(277, "Syntax  ·  Read unfamiliar declarations", dark: false)
#rail(((137, false),(138, false),(139, false),(140, false),(141, false),(142, true),))

#foot(142)

#mast("133   /   Build text and URLs", "Append to one string", 143)
#cap("main.nim")
#listing("let parts = [\"red\", \"\", \"blue\"]\nvar line = newStringOfCap(32)\nfor part in parts:\n  if part.len == 0: continue\n  if line.len > 0: line.add ','\n  line.add part\necho line", dark: true)
#output("red,blue")
#bar("Read the code")
#listing("newStringOfCap(32)", dark: false)
#text("Reserve initial space while keeping the length zero. Appending beyond the reservation can still grow the string.")

#listing("if line.len > 0: line.add ','", dark: false)
#text("Emit a separator only after some nonempty text has already been written. This works because the previous guard skips empty pieces.")

#note[#text("For a known list of fields that must all survive, use ")#word("join")#text(". Building incrementally makes it easier to skip records or emit different formatting for each one.")]
#bar("Change one line")
#listing("if part.len == 0: continue", dark: false)
#cap("With")
#listing("if part == \"blue\": continue", dark: true)
#output("red,", label: "Now")
#text("The empty field now contributes a comma after red. The new policy leaves a trailing separator.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(22, "Also  ·  Accept a list of arguments", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, true),(144, false),(145, false),(146, false),(147, false),(148, false),))

#foot(143)

#mast("134   /   Build text and URLs", "Keep a final empty line", 144)
#cap("main.nim")
#listing("import std/strutils\n\nlet data = \"a\\r\\nb\\n\"\nlet rows = data.splitLines()\necho rows.len\nfor row in rows: echo \"[\", row, \"]\"", dark: true)
#output("3\n[a]\n[b]\n[]")
#bar("Read the code")
#listing("data.splitLines()", dark: false)
#text("In this value context the call returns a sequence. A CRLF pair is one separator and the final newline leaves an empty suffix.")

#listing("for row in rows:", dark: false)
#text("Traverse the materialized strings. The empty final element is visible because the output adds brackets around each value.")

#note[#text("Splitting an existing string at line boundaries and reading records from a stream have different end rules. Choose deliberately when a trailing blank field carries information.")]
#bar("Change one line")
#listing("let data = \"a\\r\\nb\\n\"", dark: false)
#cap("With")
#listing("let data = \"a\\r\\nb\"", dark: true)
#output("2\n[a]\n[b]", label: "Now")
#text("The last row no longer ends at a separator. There is no empty suffix to preserve.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(104, "Also  ·  Read lines from a stream", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, false),(144, true),(145, false),(146, false),(147, false),(148, false),))

#foot(144)

#mast("135   /   Build text and URLs", "Remove only a real suffix", 145)
#cap("main.nim")
#listing("import std/strutils\n\nvar name = \"data.log.log\"\nname.removeSuffix(\".log\")\necho name", dark: true)
#output("data.log")
#bar("Read the code")
#listing("var name = \"data.log.log\"", dark: false)
#text("The destination must be writable. This API changes its argument instead of returning an independently transformed string.")

#listing("name.removeSuffix(\".log\")", dark: false)
#text("Remove one complete matching suffix at the end. The same bytes earlier in the string do not participate.")

#note[#text("Use ")#word("endsWith")#text(" to inspect without changing a value. A global replacement would remove every occurrence, and trimming a set of characters does not express a literal suffix.")]
#bar("Change one line")
#listing("name.removeSuffix(\".log\")", dark: false)
#cap("With")
#listing("name.removeSuffix(\".txt\")", dark: true)
#output("data.log.log", label: "Now")
#text("The requested suffix is absent. The original spelling survives in full.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(48, "Also  ·  Locate the final delimiter", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, false),(144, false),(145, true),(146, false),(147, false),(148, false),))

#foot(145)

#mast("136   /   Build text and URLs", "Encode a query value", 146)
#cap("main.nim")
#listing("import std/uri\n\nlet fields = [(\"q\", \"tea & cake\"),\n              (\"page\", \"2\")]\necho encodeQuery(fields)", dark: true)
#output("q=tea+%26+cake&page=2")
#bar("Read the code")
#listing("\"tea & cake\"", dark: false)
#text("The ampersand belongs to one value. Concatenating it directly into a query could give it the meaning of a field separator.")

#listing("encodeQuery(fields)", dark: false)
#text("Encode components before inserting separators. Here spaces become plus signs and the literal ampersand becomes ")#word("%26")#text(".")

#note[#text("Keep unencoded values until constructing the query. Encoding already escaped text again also escapes its percent signs. Apply path and query rules to their own components.")]
#bar("Change one line")
#listing("echo encodeQuery(fields)", dark: false)
#cap("With")
#listing("echo encodeQuery(fields, usePlus = false)", dark: true)
#output("q=tea%20%26%20cake&page=2", label: "Now")
#text("The value is unchanged, but spaces now use percent encoding. The actual field separator is still a literal ampersand.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(147, "Also  ·  Read repeated query keys", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, false),(144, false),(145, false),(146, true),(147, false),(148, false),))

#foot(146)

#mast("137   /   Build text and URLs", "Read repeated query keys", 147)
#cap("main.nim")
#listing("import std/uri\n\nlet query = \"tag=a+b&tag=c%2Bd\"\nfor k, v in decodeQuery(query):\n  echo k, \":\", v", dark: true)
#output("tag:a b\ntag:c+d")
#bar("Read the code")
#listing("decodeQuery(query)", dark: false)
#text("Visit decoded name and value pairs. Both occurrences of the same key reach the loop; a single-value table assignment would overwrite one.")

#listing("\"tag=a+b&tag=c%2Bd\"", dark: false)
#text("With the default query convention a raw plus represents a space. ")#word("%2B")#text(" represents a literal plus in the second value.")

#note[#text("Choose a duplicate policy before building a table. Preserve the sequence of pairs when order matters, or group values into a sequence per key when looking them up later.")]
#bar("Change one line")
#listing("let query = \"tag=a+b&tag=c%2Bd\"", dark: false)
#cap("With")
#listing("let query = \"tag=a%26b&tag=c\"", dark: true)
#output("tag:a&b\ntag:c", label: "Now")
#text("The encoded ampersand belongs to a decoded value. It does not introduce a third key.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(36, "Also  ·  Append to a bucket", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, false),(144, false),(145, false),(146, false),(147, true),(148, false),))

#foot(147)

#mast("138   /   Build text and URLs", "Separate URL components", 148)
#cap("main.nim")
#listing("import std/uri\n\nlet base = \"https://example.org\"\nlet u = parseUri(base & \"/a?q=7#row\")\necho u.hostname, \" \", u.path\necho u.query, \" / \", u.anchor", dark: true)
#output("example.org /a\nq=7 / row")
#bar("Read the code")
#listing("parseUri(base & \"/a?q=7#row\")", dark: false)
#text("Parse a string into components without performing a network request. The path starts at the slash following the authority.")

#listing("u.query, \" / \", u.anchor", dark: false)
#text("The query excludes the question mark. The anchor is the fragment following the hash mark; neither is part of the path.")

#note[#text("Parse the overall structure before decoding individual components. A syntactically parsed URI still needs application-level checks such as whether the requested scheme is supported.")]
#bar("Change one line")
#listing("let u = parseUri(base & \"/a?q=7#row\")", dark: false)
#cap("With")
#listing("let u = parseUri(base & \"/b?q=8#next\")", dark: true)
#output("example.org /b\nq=8 / next", label: "Now")
#text("The origin stays the same while the path, query and fragment all change independently.")

#rule()
#tag(196, "Choose  ·  Build text and URLs", dark: true)
#tag(9, "Chapter index  ·  Build text and URLs", dark: false)
#tag(224, "Write  ·  Collect repeated tags", dark: false)
#tag(146, "Also  ·  Encode a query value", dark: false)
#tag(278, "Syntax  ·  Build text and URLs", dark: false)
#rail(((143, false),(144, false),(145, false),(146, false),(147, false),(148, true),))

#foot(148)

#mast("139   /   Manage a directory of files", "Normalize a relative path", 149)
#cap("main.nim")
#listing("import std/os\n\nlet raw = \"work\" / \"old\" / \"..\" / \"new\"\nlet path = normalizedPath(raw)\necho extractFilename(path)\necho parentDir(path)", dark: true)
#output("new\nwork")
#bar("Read the code")
#listing("normalizedPath(raw)", dark: false)
#text("Simplify path components lexically. In this example the old directory and the following parent traversal cancel each other.")

#listing("parentDir(path)", dark: false)
#text("Extract the directory portion after normalization. No part of this example needs to exist on disk.")

#note[#text("Lexical normalization cannot tell where a symbolic link leads. Use it for representation, and do not infer filesystem identity or authorization from a normalized spelling alone.")]
#bar("Change one line")
#listing("let raw = \"work\" / \"old\" / \"..\" / \"new\"", dark: false)
#cap("With")
#listing("let raw = \"work\" / \".\" / \"new\"", dark: true)
#output("new\nwork", label: "Now")
#text("A current-directory component also disappears, so two spellings reach the same normalized path.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(102, "Also  ·  Separate a filename", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, true),(150, false),(151, false),(152, false),(153, false),(154, false),))

#foot(149)

#mast("140   /   Manage a directory of files", "List matching files in order", 150)
#cap("main.nim")
#listing("import std/[os, tempfiles, algorithm]\n\nproc list(ext: string) =\n  let dir = createTempDir(\"list\", \"\")\n  defer: removeDir(dir)\n  for s in [\"b.md\", \"a.md\", \"x.txt\"]:\n    writeFile(dir / s, s)\n  var names: seq[string]\n  for k, path in walkDir(dir):\n    if k == pcFile and splitFile(path).ext == ext:\n      names.add extractFilename(path)\n  names.sort()\n  for s in names: echo s\n\nlist(\".md\")", dark: true)
#output("a.md\nb.md")
#bar("Read the code")
#listing("for k, path in walkDir(dir):", dark: false)
#text("The iterator supplies the kind and the path for each immediate entry. Check the kind before treating an entry as a regular file.")

#listing("names.sort()", dark: false)
#text("Directory enumeration need not arrive in the desired order. Sort the selected basenames before printing a reproducible report.")

#note[#text("This fixture owns its temporary directory, so recursive cleanup is appropriate. On arbitrary directories also decide whether to include symbolic links and how to report access failures.")]
#bar("Change one line")
#listing("list(\".md\")", dark: false)
#cap("With")
#listing("list(\".txt\")", dark: true)
#output("x.txt", label: "Now")
#text("Only the text file satisfies the new extension filter. No assumption about traversal order is needed.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(44, "Also  ·  Break ties in a ranking", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, false),(150, true),(151, false),(152, false),(153, false),(154, false),))

#foot(150)

#mast("141   /   Manage a directory of files", "Traverse nested directories", 151)
#cap("main.nim")
#listing("import std/[os, tempfiles]\n\nproc count(): int =\n  let root = createTempDir(\"tree\", \"\")\n  defer: removeDir(root)\n  createDir(root / \"sub\")\n  writeFile(root / \"a\", \"1\")\n  writeFile(root / \"sub\" / \"b\", \"2\")\n  for path in walkDirRec(root):\n    inc result\n\necho count()", dark: true)
#output("2")
#bar("Read the code")
#listing("createDir(root / \"sub\")", dark: false)
#text("Create the parent before writing a child file. All names live under this call's fresh temporary root.")

#listing("walkDirRec(root)", dark: false)
#text("The default traversal descends into directories and yields files. The subdirectory is not counted as a third file.")

#note[#text("This simple count is independent of enumeration order. When displaying names from several directories, keep relative paths so identical basenames do not become indistinguishable.")]
#bar("Change one line")
#listing("writeFile(root / \"sub\" / \"b\", \"2\")", dark: false)
#cap("With")
#listing("writeFile(root / \"a\", \"2\")", dark: true)
#output("1", label: "Now")
#text("The second write now replaces the contents of an existing file instead of creating a second entry.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(150, "Also  ·  List matching files in order", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, false),(150, false),(151, true),(152, false),(153, false),(154, false),))

#foot(151)

#mast("142   /   Manage a directory of files", "Copy a file before changing it", 152)
#cap("main.nim")
#listing("import std/[os, tempfiles]\n\nproc demo() =\n  let dir = createTempDir(\"save\", \"\")\n  defer: removeDir(dir)\n  let src = dir / \"draft\"\n  let dst = dir / \"saved\"\n  writeFile(src, \"first\")\n  copyFile(src, dst)\n  echo fileExists(src), \" \", readFile(dst)\n\ndemo()", dark: true)
#output("true first")
#bar("Read the code")
#listing("copyFile(src, dst)", dark: false)
#text("Create a separate file at the destination. The source still exists after a successful copy.")

#listing("fileExists(src)", dark: false)
#text("This observation checks the result of the operation. It is not a lock against another process changing the file later.")

#note[#text("Both paths are controlled by this temporary fixture. Establish an overwrite policy before copying into a real user's directory. A move changes where the original is available and can cross filesystem boundaries.")]
#bar("Change one line")
#listing("copyFile(src, dst)", dark: false)
#cap("With")
#listing("moveFile(src, dst)", dark: true)
#output("false first", label: "Now")
#text("The destination still contains the text, but the original name is gone after the move.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(103, "Also  ·  Round-trip a temporary file", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, false),(150, false),(151, false),(152, true),(153, false),(154, false),))

#foot(152)

#mast("143   /   Manage a directory of files", "Append instead of replacing", 153)
#cap("main.nim")
#listing("import std/[os, tempfiles]\n\nproc demo() =\n  let dir = createTempDir(\"log\", \"\")\n  defer: removeDir(dir)\n  let path = dir / \"events\"\n  writeFile(path, \"A\")\n  block:\n    let f = open(path, fmAppend)\n    defer: close(f)\n    f.write(\"B\")\n  echo readFile(path)\n\ndemo()", dark: true)
#output("AB")
#bar("Read the code")
#listing("open(path, fmAppend)", dark: false)
#text("Open a writer that appends at the end. The existing A remains part of the file.")

#listing("f.write(\"B\")", dark: false)
#text("Write only the supplied text, without a line terminator. Leaving the inner block closes the file before the following read.")

#note[#text("Opening an existing file with ")#word("fmWrite")#text(" truncates it. Choose the mode deliberately. The example has one writer; it makes no claim about multi-writer record boundaries.")]
#bar("Change one line")
#listing("let f = open(path, fmAppend)", dark: false)
#cap("With")
#listing("let f = open(path, fmWrite)", dark: true)
#output("B", label: "Now")
#text("The file is cleared when opened, before the new data is written.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(106, "Also  ·  Handle a failed open", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, false),(150, false),(151, false),(152, false),(153, true),(154, false),))

#foot(153)

#mast("144   /   Manage a directory of files", "Measure stored bytes", 154)
#cap("main.nim")
#listing("import std/[os, tempfiles, unicode]\n\nproc show(text: string) =\n  let dir = createTempDir(\"size\", \"\")\n  defer: removeDir(dir)\n  let path = dir / \"note\"\n  writeFile(path, text)\n  echo getFileSize(path), \" \", text.runeLen\n\nshow(\"Aλ\")", dark: true)
#output("3 2")
#bar("Read the code")
#listing("getFileSize(path)", dark: false)
#text("Read the logical file length in bytes. No file contents need to be loaded to answer that question.")

#listing("text.runeLen", dark: false)
#text("Count decoded code points in the input text. The Greek letter occupies two UTF-8 bytes, so the two measurements differ.")

#note[#text("Use byte sizes for transfer limits and storage budgets. A file can change between measurement and reading; enforce strict limits while consuming the data as well.")]
#bar("Change one line")
#listing("show(\"Aλ\")", dark: false)
#cap("With")
#listing("show(\"AB\")", dark: true)
#output("2 2", label: "Now")
#text("Two ASCII letters occupy exactly two bytes. The two counts agree only because of the chosen text.")

#rule()
#tag(197, "Choose  ·  Manage a directory of files", dark: true)
#tag(9, "Chapter index  ·  Manage a directory of files", dark: false)
#tag(225, "Write  ·  Select a report filename", dark: false)
#tag(51, "Also  ·  Distinguish bytes and runes", dark: false)
#tag(279, "Syntax  ·  Manage a directory of files", dark: false)
#rail(((149, false),(150, false),(151, false),(152, false),(153, false),(154, true),))

#foot(154)

#mast("145   /   Combine operations in a program", "Tally normalized tags", 155)
#cap("main.nim")
#listing("import std/[strutils, tables]\n\nproc tally(text: string) =\n  var counts = initCountTable[string]()\n  for word in text.splitWhitespace:\n    counts.inc word.toLowerAscii\n  for key in [\"nim\", \"zip\"]:\n    echo key, \":\", counts[key]\n\ntally(\"Nim  nim\\tZIP\")", dark: true)
#output("nim:2\nzip:1")
#bar("Read the code")
#listing("counts.inc word.toLowerAscii", dark: false)
#text("Normalize before counting so keys differing only in ASCII case share a bucket. The iterator splits runs of spaces and tabs.")

#listing("for key in [\"nim\", \"zip\"]:", dark: false)
#text("Query a fixed reporting vocabulary. This both fixes the output order and includes missing keys with count zero.")

#note[#text("Tokenization policy is part of the result. This code does not remove punctuation. If a comma separates tags, split on commas explicitly instead of assuming whitespace alone is enough.")]
#bar("Change one line")
#listing("tally(\"Nim  nim\\tZIP\")", dark: false)
#cap("With")
#listing("tally(\"nim, nim\")", dark: true)
#output("nim:1\nzip:0", label: "Now")
#text("The first token includes a comma and lands in another bucket. The missing zip count still appears.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(37, "Also  ·  Count repeated words", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, true),(156, false),(157, false),(158, false),(159, false),(160, false),))

#foot(155)

#mast("146   /   Combine operations in a program", "Sum a sliding window", 156)
#cap("main.nim")
#listing("import std/deques\n\nproc windows(xs: openArray[int]; width: int) =\n  if width <= 0: return\n  var q = initDeque[int]()\n  var total = 0\n  for x in xs:\n    if q.len == width: total -= q.popFirst()\n    q.addLast x\n    total += x\n    if q.len == width: echo total\n\nwindows([3, 2, 4, 1], 3)", dark: true)
#output("9\n7")
#bar("Read the code")
#listing("if q.len == width: total -= q.popFirst()", dark: false)
#text("Evict the oldest item before appending a replacement. Removing 3 drops the first full sum from 9 to 6.")

#listing("if q.len == width: echo total", dark: false)
#text("Suppress incomplete windows. After appending 1 the second full sum is 7.")

#note[#text("Keep at most one window in memory and do constant work per item instead of summing overlapping slices. This small input assumes every intermediate total fits an integer.")]
#bar("Change one line")
#listing("windows([3, 2, 4, 1], 3)", dark: false)
#cap("With")
#listing("windows([3, 2, 4, 1], 2)", dark: true)
#output("5\n6\n5", label: "Now")
#text("The first result arrives one item sooner and the same input now contains three complete windows.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(74, "Also  ·  Drain a queue in order", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, false),(156, true),(157, false),(158, false),(159, false),(160, false),))

#foot(156)

#mast("147   /   Combine operations in a program", "Import rows with line numbers", 157)
#cap("main.nim")
#listing("import std/strutils\n\nproc importRows(rows: openArray[string]) =\n  var accepted: seq[int]\n  for i, raw in rows:\n    try:\n      accepted.add parseInt(raw.strip)\n    except ValueError:\n      echo \"bad row \", i + 1\n  echo accepted\n\nimportRows([\" 7\", \"?\", \"0\"])", dark: true)
#output("bad row 2\n@[7, 0]")
#bar("Read the code")
#listing("accepted.add parseInt(raw.strip)", dark: false)
#text("Prepare and validate a value before adding it. An exception during conversion prevents the append from running.")

#listing("echo \"bad row \", i + 1", dark: false)
#text("Report the input's one-based line number. A count of accepted rows would lose the positions of earlier failures.")

#note[#text("The handler is inside the loop so a malformed field does not end the batch. This contract deliberately accepts partial success. Stage all entries separately if a single bad row should cancel the import.")]
#bar("Change one line")
#listing("importRows([\" 7\", \"?\", \"0\"])", dark: false)
#cap("With")
#listing("importRows([\"?\", \"?\", \"0\"])", dark: true)
#output("bad row 1\nbad row 2\n@[0]", label: "Now")
#text("Two independent failures are reported and zero still reaches the output.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(62, "Also  ·  Add context and rethrow", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, false),(156, false),(157, true),(158, false),(159, false),(160, false),))

#foot(157)

#mast("148   /   Combine operations in a program", "Rank a grouped report", 158)
#cap("main.nim")
#listing("import std/[tables, algorithm, sequtils]\n\nlet rows = [(\"b\", 2), (\"a\", 3), (\"b\", 1)]\nvar totals = initTable[string, int]()\nfor (name, qty) in rows:\n  totals.mgetOrPut(name, 0) += qty\nlet keys = toSeq(totals.keys)\nfor k in keys.sortedByIt((-totals[it], it)):\n  echo k, \":\", totals[k]", dark: true)
#output("a:3\nb:3")
#bar("Read the code")
#listing("totals.mgetOrPut(name, 0) += qty", dark: false)
#text("Update the existing slot or initialize a missing total to zero. The two b entries contribute to the same total.")

#listing("(-totals[it], it)", dark: false)
#text("Ascending tuple order on a negated quantity puts higher totals first. The second key sorts ties by name independently of table traversal order.")

#note[#text("Use this key only when totals and their negations fit. In particular the lowest signed integer has no representable positive counterpart. A reversed ")#word("cmp")#text(" avoids that negation for unrestricted values.")]
#bar("Change one line")
#listing("let rows = [(\"b\", 2), (\"a\", 3), (\"b\", 1)]", dark: false)
#cap("With")
#listing("let rows = [(\"b\", 2), (\"a\", 3), (\"b\", 2)]", dark: true)
#output("b:4\na:3", label: "Now")
#text("The extra unit breaks the tie. The primary key now takes precedence over alphabetical order.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(130, "Also  ·  Sort by a derived key", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, false),(156, false),(157, false),(158, true),(159, false),(160, false),))

#foot(158)

#mast("149   /   Combine operations in a program", "Validate all changes before writing", 159)
#cap("main.nim")
#listing("proc debit(stock: var seq[int];\n           amounts: openArray[int]): bool =\n  if amounts.len != stock.len: return false\n  var draft = stock\n  for i, n in amounts:\n    if n < 0 or n > draft[i]: return false\n    draft[i] -= n\n  stock = move(draft)\n  true\n\nvar bins = @[4, 2]\nlet ok = debit(bins, [3, 5])\necho ok, \" \", bins", dark: true)
#output("false @[4, 2]")
#bar("Read the code")
#listing("var draft = stock", dark: false)
#text("Stage changes in a sequence of integer values. The first subtraction modifies the draft only. The second request exceeds the available amount.")

#listing("stock = move(draft)", dark: false)
#text("Publish the draft only after every check succeeds. No code needs to roll back earlier changes on a rejected request.")

#note[#text("This gives all-or-nothing behavior for validation failures in a single thread. It costs a copy. A sequence of references would require a different staging policy because the referents could still be shared.")]
#bar("Change one line")
#listing("let ok = debit(bins, [3, 5])", dark: false)
#cap("With")
#listing("let ok = debit(bins, [3, 2])", dark: true)
#output("true @[1, 0]", label: "Now")
#text("The second request now exactly fits. Both subtractions become visible together.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(120, "Also  ·  Check a length before adding", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, false),(156, false),(157, false),(158, false),(159, true),(160, false),))

#foot(159)

#mast("150   /   Combine operations in a program", "Separate parsing from presentation", 160)
#cap("quantities.nim")
#listing("import std/[options, strutils]\n\nproc units*(raw: string): Option[int] =\n  try:\n    let n = parseInt(raw.strip)\n    if n >= 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: true)
#cap("main.nim")
#listing("import std/options\nimport quantities\n\nfor field in [\"3\", \"?\", \"0\"]:\n  let n = units(field)\n  if n.isSome: echo n.get, \" units\"\n  else: echo \"check input\"", dark: true)
#output("3 units\ncheck input\n0 units")
#bar("Read the code")
#listing("proc units*(raw: string): Option[int] =", dark: false)
#text("The public operation owns trimming, conversion and the domain rule. Representation errors and negative values both produce absence.")

#listing("if n.isSome: echo n.get, \" units\"", dark: false)
#text("The program owns the wording. A successful zero is displayed rather than mistaken for missing input.")

#note[#text("Save both files together. Clients import ")#word("std/options")#text(" explicitly because importing the parser does not re-export that module. To distinguish malformed text from negative quantities, replace the option with a tagged result.")]
#bar("Change one line")
#listing("for field in [\"3\", \"?\", \"0\"]:", dark: false)
#cap("With")
#listing("for field in [\"-3\", \" 8 \", \"0\"]:", dark: true)
#output("check input\n8 units\n0 units", label: "Now")
#text("The negative integer parses but fails the domain rule. The padded integer succeeds after trimming.")

#rule()
#tag(198, "Choose  ·  Combine operations in a program", dark: true)
#tag(10, "Chapter index  ·  Combine operations in a program", dark: false)
#tag(226, "Write  ·  Keep a failed transfer atomic", dark: false)
#tag(95, "Also  ·  Export a small API", dark: false)
#tag(280, "Syntax  ·  Combine operations in a program", dark: false)
#rail(((155, false),(156, false),(157, false),(158, false),(159, false),(160, true),))

#foot(160)

#mast("151   /   Write a command-line tool", "Accept exactly one argument", 161)
#cap("main.nim")
#listing("import std/os\n\nif paramCount() != 1:\n  stderr.writeLine \"usage: label NAME\"\n  quit(2)\nlet name = paramStr(1)\necho \"To: \", name", dark: true)
#output("[\"Ada Lee\"]", label: "Arguments")
#output("\"\"", label: "stdin")
#output("To: Ada Lee", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 151")#text(".")

#bar("Read the code")
#listing("paramCount() != 1", dark: false)
#text("Count the arguments supplied to the program. The executable itself is not counted. The guard rejects both missing and surplus names.")

#listing("paramStr(1)", dark: false)
#text("Command-line indices start at one for user input. Index zero refers to the program. The single argument here contains a space.")

#note[#text("Pass ")#word("\"Ada Lee\"")#text(" as one quoted argument in a shell. With an argument vector, supply a single string without adding quote characters. ")#word("commandLineParams()")#text(" returns a zero-based sequence of just the user arguments.")]
#bar("Change one line")
#listing("echo \"To: \", name", dark: false)
#cap("With")
#listing("echo \"From: \", name", dark: true)
#output("From: Ada Lee", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Changing the label leaves the space inside the argument intact. The program never splits it into words.")

#bar("Same program, different input")
#output("[\"Ada\", \"Lee\"]", label: "Arguments")
#output("\"\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("usage: label NAME", label: "stderr")
#output("2", label: "Exit")
#text("Two argument slots reach the guard. Quoting the full name at the shell would preserve it as one argument.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(101, "Also  ·  Read a command line", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, true),(162, false),(163, false),(164, false),(165, false),(166, false),))

#foot(161)

#mast("152   /   Write a command-line tool", "Read a numeric option", 162)
#cap("main.nim")
#listing("import std/[parseopt, strutils]\n\nproc usage() {.noreturn.} =\n  stderr.writeLine \"use --limit:1..9\"\n  quit(2)\n\nvar limit = 3\nvar p = initOptParser()\nfor kind, key, val in p.getopt():\n  if kind != cmdLongOption or key != \"limit\":\n    usage()\n  try:\n    limit = parseInt(val)\n  except ValueError:\n    usage()\n  if limit notin 1..9: usage()\necho limit", dark: true)
#output("[\"--limit:4\"]", label: "Arguments")
#output("\"\"", label: "stdin")
#output("4", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 152")#text(".")

#bar("Read the code")
#listing("initOptParser()", dark: false)
#text("With no argument list this parser consumes the program's real options. The token ")#word("--limit:4")#text(" supplies a long option with key limit and value 4 as text.")

#listing("if limit notin 1..9: usage()", dark: false)
#text("Conversion alone does not establish the allowed range. Every occurrence has to be valid. The last accepted one wins and the default survives only when there are none.")

#note[#text("The ")#word("noreturn")#text(" pragma promises that the diagnostic procedure never returns to the statement after the call. Here it writes a short message to the error stream and terminates the process with the chosen usage status.")]
#bar("Change one line")
#listing("echo limit", dark: false)
#cap("With")
#listing("echo \"limit=\", limit", dark: true)
#output("limit=4", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("The second spelling is convenient for a person reading a log, but a consumer expecting just an integer would need to change too.")

#bar("Same program, different input")
#output("[\"--limit:10\"]", label: "Arguments")
#output("\"\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("use --limit:1..9", label: "stderr")
#output("2", label: "Exit")
#text("Ten parses as an integer but fails the application's range check. No default result is printed on error.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(53, "Also  ·  Require a complete integer", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, false),(162, true),(163, false),(164, false),(165, false),(166, false),))

#foot(162)

#mast("153   /   Write a command-line tool", "Distinguish a blank line from EOF", 163)
#cap("main.nim")
#listing("var line: string\nif stdin.readLine(line):\n  echo \"[\", line, \"]\"\nelse:\n  stderr.writeLine \"no record\"\n  quit(1)", dark: true)
#output("[]", label: "Arguments")
#output("\"\\n\"", label: "stdin")
#output("[]", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 153")#text(".")

#bar("Read the code")
#listing("stdin.readLine(line)", dark: false)
#text("Ask for one record from the input stream. The boolean tells you whether a record was delivered; the variable receives its text without the line ending.")

#listing("echo \"[\", line, \"]\"", dark: false)
#text("The first run contains just a newline. The successful read leaves a string of length zero between the brackets.")

#note[#text("Use the boolean overload when end of input is a normal branch. An empty stream and an empty record are different inputs. This program reads only the first record even if more are available.")]
#bar("Change one line")
#listing("echo \"[\", line, \"]\"", dark: false)
#cap("With")
#listing("echo \"bytes: \", line.len", dark: true)
#output("bytes: 0", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Counting the returned bytes excludes the newline that made the read successful.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("no record", label: "stderr")
#output("1", label: "Exit")
#text("Immediately closing the pipe supplies no line at all. This takes the failure branch rather than printing an empty pair of brackets.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(104, "Also  ·  Read lines from a stream", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, false),(162, false),(163, true),(164, false),(165, false),(166, false),))

#foot(163)

#mast("154   /   Write a command-line tool", "Stream numbered lines", 164)
#cap("main.nim")
#listing("var number = 0\nfor line in stdin.lines:\n  inc number\n  if line.len == 0: continue\n  stdout.writeLine number, \":\", line", dark: true)
#output("[]", label: "Arguments")
#output("\"oak\\n\\nelm\"", label: "stdin")
#output("1:oak\n3:elm", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 154")#text(".")

#bar("Read the code")
#listing("for line in stdin.lines:", dark: false)
#text("Consume one line at a time. The loop does not need to store earlier lines and accepts the final unterminated line.")

#listing("inc number", dark: false)
#text("Count before filtering. The gap in the output preserves the original row positions, so a reader can find elm on line three.")

#note[#word("writeLine")#text(" appends a line terminator after writing its arguments. A filter that must preserve the exact original byte stream, including the absence of a final newline, needs a different read strategy.")]
#bar("Change one line")
#listing("if line.len == 0: continue", dark: false)
#cap("With")
#listing("if line.len == 0: break", dark: true)
#output("1:oak", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("A blank line now ends the report. The remaining input is never visited.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"\\n\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Both lines are deliberately skipped. Empty output alone cannot tell a caller whether the program failed.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(105, "Also  ·  Process a file one line at a time", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, false),(162, false),(163, false),(164, true),(165, false),(166, false),))

#foot(164)

#mast("155   /   Write a command-line tool", "Keep diagnostics off the data stream", 165)
#cap("main.nim")
#listing("import std/strutils\n\nvar kept, bad: int\nfor line in stdin.lines:\n  try:\n    let n = parseInt(line)\n    echo n\n    inc kept\n  except ValueError:\n    inc bad\nstderr.writeLine \"rejected: \", bad\nif kept == 0: quit(1)", dark: true)
#output("[]", label: "Arguments")
#output("\"7\\nx\\n0\\n\"", label: "stdin")
#output("7\n0", label: "stdout")
#output("rejected: 1", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 155")#text(".")

#bar("Read the code")
#listing("echo n", dark: false)
#text("Only accepted numbers go to standard output. The next program in a pipeline can parse these lines without recognizing diagnostic text.")

#listing("if kept == 0: quit(1)", dark: false)
#text("The exit status expresses a policy: at least one usable record counts as success, even if other rows failed. The summary still reports the rejected count.")

#note[#text("Test the two streams independently. Once written, an output row cannot be taken back by exiting with an error. If a consumer requires an all-or-nothing result, stage the output until validation finishes.")]
#bar("Change one line")
#listing("echo n", dark: false)
#cap("With")
#listing("echo \"ok:\", n", dark: true)
#output("ok:7\nok:0", label: "stdout")
#output("rejected: 1", label: "stderr")
#output("0", label: "Exit")
#text("Each accepted record gains a prefix. The rejection count and success policy stay the same.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"x\\ny\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("rejected: 2", label: "stderr")
#output("1", label: "Exit")
#text("The summary still appears on the error stream. With no usable records the command now signals failure.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(157, "Also  ·  Import rows with line numbers", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, false),(162, false),(163, false),(164, false),(165, true),(166, false),))

#foot(165)

#mast("156   /   Write a command-line tool", "Stop without an extra read", 166)
#cap("main.nim")
#listing("import std/[os, strutils]\n\nproc run(): int =\n  if paramCount() != 1: return 2\n  var left: int\n  try: left = parseInt(paramStr(1))\n  except ValueError: return 2\n  if left < 0: return 2\n  var line: string\n  while left > 0 and stdin.readLine(line):\n    echo line\n    dec left\n\nlet status = run()\nif status != 0:\n  stderr.writeLine \"need a count >= 0\"\nquit(status)", dark: true)
#output("[\"2\"]", label: "Arguments")
#output("\"one\\ntwo\\nthree\\n\"", label: "stdin")
#output("one\ntwo", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 156")#text(".")

#bar("Read the code")
#listing("left > 0 and stdin.readLine(line)", dark: false)
#text("Check the remaining budget first. Reversing the operands would ask for one more line after the limit was reached, which can block on an open pipe.")

#listing("let status = run()", dark: false)
#text("The procedure returns a usage status on invalid input. Its implicit integer result remains zero on success, including an early end of input.")

#note[#text("An explicit procedure boundary lets local cleanup run as the procedure returns. Keep the final process exit in the outer program. A zero limit is valid and consumes no records.")]
#bar("Change one line")
#listing("while left > 0 and stdin.readLine(line):", dark: false)
#cap("With")
#listing("while left > 1 and stdin.readLine(line):", dark: true)
#output("one", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("With a limit of two, the new test stops when one slot is still available. The output is short by one record.")

#bar("Same program, different input")
#output("[\"0\"]", label: "Arguments")
#output("\"one\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Zero requests no records. The left operand of the loop condition is false before the read can run.")

#rule()
#tag(199, "Choose  ·  Write a command-line tool", dark: true)
#tag(10, "Chapter index  ·  Write a command-line tool", dark: false)
#tag(227, "Write  ·  Read up to a quota", dark: false)
#tag(15, "Also  ·  Walk up to a boundary", dark: false)
#tag(281, "Syntax  ·  Write a command-line tool", dark: false)
#rail(((161, false),(162, false),(163, false),(164, false),(165, false),(166, true),))

#foot(166)

#mast("157   /   Validate records from a pipe", "Split settings at one delimiter", 167)
#cap("main.nim")
#listing("import std/strutils\n\nfor line in stdin.lines:\n  let cut = line.find('=')\n  if cut < 0:\n    stderr.writeLine \"missing =\"\n    quit(1)\n  let key = line[0 ..< cut].strip\n  let value = line.substr(cut + 1).strip\n  if key.len == 0:\n    stderr.writeLine \"empty key\"\n    quit(1)\n  echo key, \":\", value", dark: true)
#output("[]", label: "Arguments")
#output("\" path = a=b\\n\"", label: "stdin")
#output("path:a=b", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 157")#text(".")

#bar("Read the code")
#listing("line.find('=')", dark: false)
#text("Find the first separator once. A negative position means the row has no delimiter. A position of zero means a delimiter exists but there is no key before it.")

#listing("line.substr(cut + 1).strip", dark: false)
#text("Start just after the first equals sign. The rest of the row, including further equals signs, belongs to the value. Leading and trailing spaces are discarded.")

#note[#text("Check the normalized key, not just the position of the delimiter. A run of spaces before the equals sign occupies bytes but still produces an empty key.")]
#bar("Change one line")
#listing("let cut = line.find('=')", dark: false)
#cap("With")
#listing("let cut = line.rfind('=')", dark: true)
#output("path = a:b", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("The final separator moves part of the intended value into the key. A row with just one equals sign would hide the mistake.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"  =value\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("empty key", label: "stderr")
#output("1", label: "Exit")
#text("After trimming the two spaces no key remains. A nonzero delimiter position was not enough.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(47, "Also  ·  Split only once", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, true),(168, false),(169, false),(170, false),(171, false),(172, false),))

#foot(167)

#mast("158   /   Validate records from a pipe", "Require a fixed CSV width", 168)
#cap("main.nim")
#listing("import std/[parsecsv, streams]\n\nproc report(): int =\n  var p: CsvParser\n  p.open(newFileStream(stdin), \"input\")\n  defer: p.close()\n  try:\n    while p.readRow(2):\n      echo p.row[0]\n  except CsvError:\n    stderr.writeLine \"invalid CSV row\"\n    return 1\n\nquit(report())", dark: true)
#output("[]", label: "Arguments")
#output("\"\\\"Li, Bo\\\",7\\nKay,8\\n\"", label: "stdin")
#output("Li, Bo\nKay", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 158")#text(".")

#bar("Read the code")
#listing("newFileStream(stdin)", dark: false)
#text("Adapt the open standard input file to the stream API used by the CSV parser. The parser owns this stream for the rest of the report. Closing it also closes that input.")

#listing("while p.readRow(2):", dark: false)
#text("Ask the parser to require exactly two decoded columns on each row. The quoted comma in the first name is part of the first field.")

#note[#text("The handler covers malformed CSV as well as a wrong field count. It returns from the procedure so the registered cleanup runs before the process exits. An earlier valid record may already have reached the output.")]
#bar("Change one line")
#listing("echo p.row[0]", dark: false)
#cap("With")
#listing("echo p.row[1]", dark: true)
#output("7\n8", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Column one in zero-based indexing is the second decoded field. Both outputs are still strings.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"Kay,8\\nAda\\n\"", label: "stdin")
#output("Kay", label: "stdout")
#output("invalid CSV row", label: "stderr")
#output("1", label: "Exit")
#text("The one-column row triggers a width error. Kay was already written; the caller must decide whether to retain that partial output.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(57, "Also  ·  Read a quoted row", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, false),(168, true),(169, false),(170, false),(171, false),(172, false),))

#foot(168)

#mast("159   /   Validate records from a pipe", "Enforce a JSON Lines schema", 169)
#cap("main.nim")
#listing("import std/json\n\nproc report(): int =\n  var row = 0\n  for line in stdin.lines:\n    inc row\n    try:\n      let doc = parseJson(line)\n      let qty = doc{\"qty\"}\n      if qty != nil and qty.kind == JInt:\n        echo qty.getInt\n        continue\n    except JsonParsingError: discard\n    stderr.writeLine \"bad row \", row\n    return 1\n\nquit(report())", dark: true)
#output("[]", label: "Arguments")
#output("\"{\\\"qty\\\":0}\\n{\\\"qty\\\":12}\\n\"", label: "stdin")
#output("0\n12", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 159")#text(".")

#bar("Read the code")
#listing("let doc = parseJson(line)", dark: false)
#text("Decode one complete JSON value per input line. A syntax error takes the handler. Valid JSON still has to satisfy the expected shape.")

#listing("if qty != nil and qty.kind == JInt:", dark: false)
#text("Accept an integer, including zero. A missing member, a JSON null and a quoted number do not meet the contract.")

#note[#text("The ")#word("continue")#text(" marks the only success path. Both parser failures and wrong shapes reach the same line-number diagnostic. Each accepted line is emitted immediately; later failure does not retract it.")]
#bar("Change one line")
#listing("echo qty.getInt", dark: false)
#cap("With")
#listing("echo \"qty=\", qty.getInt", dark: true)
#output("qty=0\nqty=12", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Adding a field name is a presentation decision. It changes neither decoding nor validation.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"{\\\"qty\\\":0}\\n{\\\"qty\\\":\\\"12\\\"}\\n\"", label: "stdin")
#output("0", label: "stdout")
#output("bad row 2", label: "stderr")
#output("1", label: "Exit")
#text("A string containing digits is valid JSON but has the wrong type. The earlier zero was valid and has already been printed.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(58, "Also  ·  Inspect a JSON value", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, false),(168, false),(169, true),(170, false),(171, false),(172, false),))

#foot(169)

#mast("160   /   Validate records from a pipe", "Deduplicate after normalization", 170)
#cap("main.nim")
#listing("import std/[sets, strutils]\n\nvar seen = initHashSet[string]()\nfor raw in stdin.lines:\n  let name = raw.strip\n  if name.len == 0: continue\n  let key = name.toLowerAscii\n  if not seen.containsOrIncl(key):\n    echo name", dark: true)
#output("[]", label: "Arguments")
#output("\" Ada \\nADA\\nLi\\n\"", label: "stdin")
#output("Ada\nLi", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 160")#text(".")

#bar("Read the code")
#listing("let key = name.toLowerAscii", dark: false)
#text("Compute a lookup spelling separately from the text to print. The comparison ignores ASCII case and surrounding whitespace, while the first display spelling survives.")

#listing("if not seen.containsOrIncl(key):", dark: false)
#text("Remember each key as it arrives. Print only when the key was previously absent. Output order comes from the input stream, not hash traversal.")

#note[#text("The set grows with distinct keys. This is deliberately an ASCII policy, not a general Unicode equivalence rule. A file containing only blank records is a successful empty report.")]
#bar("Change one line")
#listing("let key = name.toLowerAscii", dark: false)
#cap("With")
#listing("let key = name", dark: true)
#output("Ada\nADA\nLi", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("The uppercase spelling is no longer a duplicate. Trimming still removes surrounding spaces.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"  \\n\\t\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Both inputs trim to empty strings. Neither produces a key or an output line.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(39, "Also  ·  Keep the first occurrence", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, false),(168, false),(169, false),(170, true),(171, false),(172, false),))

#foot(170)

#mast("161   /   Validate records from a pipe", "Keep the most recent records", 171)
#cap("main.nim")
#listing("import std/deques\n\nconst capacity = 2\nvar recent = initDeque[string]()\nfor line in stdin.lines:\n  if recent.len == capacity:\n    discard recent.popFirst()\n  recent.addLast line\nfor line in recent.items:\n  echo line", dark: true)
#output("[]", label: "Arguments")
#output("\"a\\nb\\nc\\n\"", label: "stdin")
#output("b\nc", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 161")#text(".")

#bar("Read the code")
#listing("if recent.len == capacity:", dark: false)
#text("Make room before appending. With a positive capacity the equality test ensures the queue is nonempty before removal.")

#listing("for line in recent.items:", dark: false)
#text("Wait until end of input to know which lines are last. Iteration visits the retained suffix from oldest to newest without consuming it.")

#note[#text("This bounds the number of retained rows, not their byte count. A single row can still be large. If the capacity comes from a user, handle zero or negative values before the loop.")]
#bar("Change one line")
#listing("const capacity = 2", dark: false)
#cap("With")
#listing("const capacity = 1", dark: true)
#output("c", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Every arrival after the first evicts its predecessor. The final record is the only survivor.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"last\"", label: "stdin")
#output("last", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("The shorter stream produces one line. The program never fabricates a second row to fill the queue.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(74, "Also  ·  Drain a queue in order", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, false),(168, false),(169, false),(170, false),(171, true),(172, false),))

#foot(171)

#mast("162   /   Validate records from a pipe", "Commit a complete order batch", 172)
#cap("main.nim")
#listing("import std/strutils\n\nproc fill(stock: int): int =\n  var left = stock\n  for line in stdin.lines:\n    var n: int\n    try: n = parseInt(line)\n    except ValueError: return 1\n    if n < 0 or n > left: return 1\n    left -= n\n  echo \"left=\", left\n\nlet status = fill(10)\nif status != 0:\n  stderr.writeLine \"batch rejected\"\nquit(status)", dark: true)
#output("[]", label: "Arguments")
#output("\"4\\n3\\n\"", label: "stdin")
#output("left=3", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("Arguments are listed separately. In stdin, ")#word("\\n")#text(" marks a line break. From the ZIP run ")#word("python replay.py 162")#text(".")

#bar("Read the code")
#listing("if n < 0 or n > left: return 1", dark: false)
#text("Check each request against the running balance. An accepted debit never takes the remaining count below zero. No growing list of requests is required.")

#listing("echo \"left=\", left", dark: false)
#text("Publish a result only after every input record has passed. Earlier subtractions affect a local variable that is discarded on the failure path.")

#note[#text("Moving the write below the loop gives this report an all-or-nothing validation policy. The same technique cannot roll back external writes that a procedure already performed inside the loop.")]
#bar("Change one line")
#listing("let status = fill(10)", dark: false)
#cap("With")
#listing("let status = fill(7)", dark: true)
#output("left=0", label: "stdout")
#output("(empty)", label: "stderr")
#output("0", label: "Exit")
#text("An exact fit is valid. The command still emits a successful result even when there is no stock left.")

#bar("Same program, different input")
#output("[]", label: "Arguments")
#output("\"4\\n7\\n\"", label: "stdin")
#output("(empty)", label: "stdout")
#output("batch rejected", label: "stderr")
#output("1", label: "Exit")
#text("Four units have already been deducted locally. Seven more would exceed the remaining six, so the command exits before publishing any balance.")

#rule()
#tag(200, "Choose  ·  Validate records from a pipe", dark: true)
#tag(10, "Chapter index  ·  Validate records from a pipe", dark: false)
#tag(228, "Write  ·  Publish only a complete batch", dark: false)
#tag(159, "Also  ·  Validate all changes before writing", dark: false)
#tag(282, "Syntax  ·  Validate records from a pipe", dark: false)
#rail(((167, false),(168, false),(169, false),(170, false),(171, false),(172, true),))

#foot(172)

#mast("Decisions", "Choose an approach", 173)
#text("Pick a task, compare the two approaches and follow either link to a complete program.")

#tag(174, "01   Bind values and branch", dark: false)
#tag(175, "02   Design a procedure", dark: false)
#tag(176, "03   Model records and states", dark: false)
#tag(177, "04   Edit a sequence", dark: false)
#tag(178, "05   Look up and group data", dark: false)
#tag(179, "06   Transform and order data", dark: false)
#tag(180, "07   Work with text", dark: false)
#tag(181, "08   Parse external input", dark: false)
#tag(182, "09   Handle missing data and errors", dark: false)
#tag(183, "10   Control sharing and lifetime", dark: false)
#tag(184, "11   Stream and schedule items", dark: false)
#tag(185, "12   Pass behavior to code", dark: false)
#tag(186, "13   Reuse code across types", dark: false)
#tag(187, "14   Run code at compile time", dark: false)
#tag(188, "15   Organize and test modules", dark: false)
#tag(189, "16   Use files and arguments", dark: false)
#tag(190, "17   Exchange data and measure time", dark: false)
#tag(191, "18   Coordinate asynchronous work", dark: false)
#tag(192, "19   Calculate within bounds", dark: false)
#tag(193, "20   Reshape collections", dark: false)
#tag(194, "21   Define operations on a type", dark: false)
#tag(195, "22   Read unfamiliar declarations", dark: false)
#tag(196, "23   Build text and URLs", dark: false)
#tag(197, "24   Manage a directory of files", dark: false)
#tag(198, "25   Combine operations in a program", dark: false)
#tag(199, "26   Write a command-line tool", dark: false)
#tag(200, "27   Validate records from a pipe", dark: false)

#foot(173)

#mast("Choose  /  01", "Bind values and branch", 174)
#bar("Can the value change?")
#tag(11, "Keep a starting balance", dark: false)
#text("Bind a runtime snapshot with ")#word("let")#text("; use ")#word("var")#text(" to update the slot.")

#tag(89, "Precompute a lookup", dark: false)
#text("Use ")#word("const")#text(" when the compiler must compute the initializer.")

#bar("Which branch should win?")
#tag(12, "Choose a value lazily", dark: false)
#text("Use ")#word("if")#text(" for overlapping predicates where the first match wins.")

#tag(13, "Classify a status code", dark: false)
#text("Use ")#word("case")#text(" for separate alternatives of one selector.")

#bar("Who advances the cursor?")
#tag(14, "Stop at a sentinel", dark: false)
#text("Use ")#word("for")#text(" to visit an existing sequence and stop on a sentinel.")

#tag(15, "Walk up to a boundary", dark: false)
#text("Keep a ")#word("while")#text(" cursor when its final position is itself a result.")

#tag(173, "All decisions", dark: true)

#foot(174)

#mast("Choose  /  02", "Design a procedure", 175)
#bar("How should data leave a call?")
#tag(18, "Return two named results", dark: false)
#text("Return a named tuple for two new values.")

#tag(19, "Update only on success", dark: false)
#text("Take a ")#word("var")#text(" parameter when the caller's existing slot must change.")

#bar("Where do the arguments come from?")
#tag(20, "Read arrays and sequences", dark: false)
#text("Use ")#word("openArray")#text(" to read a buffer the caller already has.")

#tag(22, "Accept a list of arguments", dark: false)
#text("Use ")#word("varargs")#text(" for a list of separate call-site expressions.")

#bar("Does behavior depend on type?")
#tag(21, "Pick an overload by type", dark: false)
#text("Overload when each type needs a different implementation.")

#tag(83, "Tie inputs to one type", dark: false)
#text("Use a generic procedure when one implementation serves several types.")

#tag(173, "All decisions", dark: true)

#foot(175)

#mast("Choose  /  03", "Model records and states", 176)
#bar("One state or several?")
#tag(24, "Index by a meaningful name", dark: false)
#text("Store a single enum value for mutually exclusive states.")

#tag(25, "Combine small sets of flags", dark: false)
#text("Use a ")#word("set")#text(" of enum members for independently selectable rights.")

#bar("Which numbers are interchangeable?")
#tag(26, "Keep units distinct", dark: false)
#text("Choose ")#word("distinct")#text(" for units that must not mix implicitly.")

#tag(28, "Validate a bounded integer", dark: false)
#text("Choose a ")#word("range")#text(" to bound the values of one ordinal domain.")

#bar("Which fields always exist?")
#tag(23, "Copy a value object", dark: false)
#text("A plain object keeps the same fields for every instance.")

#tag(27, "Attach data to each case", dark: false)
#text("A case object associates different payloads with each tag.")

#tag(173, "All decisions", dark: true)

#foot(176)

#mast("Choose  /  04", "Edit a sequence", 177)
#bar("Do slots already exist?")
#tag(29, "Reserve room or create slots", dark: false)
#text("Use ")#word("newSeqOfCap")#text(" to reserve for later appends.")

#tag(34, "Reuse a working buffer", dark: false)
#text("Use ")#word("setLen")#text(" to change the count of addressable elements.")

#bar("Should the source change?")
#tag(32, "Write through the loop variable", dark: false)
#text("Write through ")#word("mitems")#text(" for an in-place update of existing elements.")

#tag(33, "Copy a sequence of strings", dark: false)
#text("Make an independent value copy before changing a draft.")

#bar("Does a window need to survive?")
#tag(20, "Read arrays and sequences", dark: false)
#text("Pass ")#word("toOpenArray")#text(" directly to a consumer for a temporary read.")

#tag(30, "Cut a middle section", dark: false)
#text("Slice a sequence when the selected values must outlive the call.")

#tag(173, "All decisions", dark: true)

#foot(177)

#mast("Choose  /  05", "Look up and group data", 178)
#bar("What does a missing key mean?")
#tag(35, "Separate absence from zero", dark: false)
#text("Check ")#word("hasKey")#text(" when absence and a stored zero must differ.")

#tag(37, "Count repeated words", dark: false)
#text("A ")#word("CountTable")#text(" supplies zero for an unseen item.")

#bar("Does lookup change the table?")
#tag(36, "Append to a bucket", dark: false)
#text("Use ")#word("mgetOrPut")#text(" to obtain or create a writable bucket.")

#tag(40, "Remove and retrieve a key", dark: false)
#text("Use ")#word("pop")#text(" to retrieve an existing value and consume the entry.")

#bar("What determines display order?")
#tag(38, "Preserve insertion order", dark: false)
#text("Iterate an ")#word("OrderedTable")#text(" to retain first insertion order.")

#tag(39, "Keep the first occurrence", dark: false)
#text("Iterate the source and use a hash set only to suppress repeats.")

#tag(173, "All decisions", dark: true)

#foot(178)

#mast("Choose  /  06", "Transform and order data", 179)
#bar("How many outputs per input?")
#tag(41, "Project each item", dark: false)
#text("Use ")#word("mapIt")#text(" for exactly one result per source item.")

#tag(42, "Keep matching elements", dark: false)
#text("Use ")#word("filterIt")#text(" when a rejected item should disappear.")

#bar("Can the traversal end early?")
#tag(43, "Start a running total", dark: false)
#text("Use a seeded ")#word("foldl")#text(" to combine every value into one result.")

#tag(46, "Ask whether any item fails", dark: false)
#text("Use ")#word("anyIt")#text(" or ")#word("allIt")#text(" for a decision that may finish early.")

#bar("Is the data already ordered?")
#tag(44, "Break ties in a ranking", dark: false)
#text("Use a comparator to establish a consistent ranking.")

#tag(45, "Locate a sorted interval", dark: false)
#text("Find duplicate boundaries only after establishing the matching order.")

#tag(173, "All decisions", dark: true)

#foot(179)

#mast("Choose  /  07", "Work with text", 180)
#bar("Which delimiter matters?")
#tag(47, "Split only once", dark: false)
#text("Limit ")#word("split")#text(" to one cut when the value can contain separators.")

#tag(48, "Locate the final delimiter", dark: false)
#text("Use ")#word("rfind")#text(" when the final delimiter introduces the wanted suffix.")

#bar("What does a position count?")
#tag(51, "Distinguish bytes and runes", dark: false)
#text("A string index addresses a byte, suitable for ASCII separators.")

#tag(52, "Walk Unicode code points", dark: false)
#text("Iterate ")#word("runes")#text(" when one step should consume a UTF-8 code point.")

#bar("How fixed is the output shape?")
#tag(22, "Accept a list of arguments", dark: false)
#text("Use ")#word("join")#text(" for any number of uniformly separated pieces.")

#tag(50, "Format a report row", dark: false)
#text("Use ")#word("fmt")#text(" when positions have specific widths or precision.")

#tag(173, "All decisions", dark: true)

#foot(180)

#mast("Choose  /  08", "Parse external input", 181)
#bar("Must the integer consume the field?")
#tag(53, "Require a complete integer", dark: false)
#text("Use ")#word("strutils.parseInt")#text(" for a complete integer.")

#tag(54, "Measure a numeric prefix", dark: false)
#text("Use ")#word("parseutils.parseInt")#text(" for a numeric prefix followed by a unit.")

#bar("Is the grammar fixed?")
#tag(55, "Match an entire shape", dark: false)
#text("Use ")#word("scanf")#text(" with ")#word("$.")#text(" to enforce an exact small pattern.")

#tag(57, "Read a quoted row", dark: false)
#text("Use a CSV parser when quoting can hide separators or line breaks.")

#bar("How stable is the schema?")
#tag(58, "Inspect a JSON value", dark: false)
#text("Inspect a ")#word("JsonNode")#text(" when the shape needs a runtime decision.")

#tag(107, "Decode a typed record", dark: false)
#text("Decode a known structure with ")#word("jsonTo")#text(" and validate its domain.")

#tag(173, "All decisions", dark: true)

#foot(181)

#mast("Choose  /  09", "Handle missing data and errors", 182)
#bar("Does the caller need a reason?")
#tag(59, "Return a possible index", dark: false)
#text("Return an ")#word("Option")#text(" for an ordinary miss.")

#tag(27, "Attach data to each case", dark: false)
#text("Return a case object when each failure needs a payload.")

#bar("Where should recovery happen?")
#tag(62, "Add context and rethrow", dark: false)
#text("Rethrow after adding context when only a caller can decide.")

#tag(64, "Check a procedure's error contract", dark: false)
#text("Handle the exception here to meet an empty ")#word("raises")#text(" list.")

#bar("Does the resource have an owner?")
#tag(63, "Clean up on early exit", dark: false)
#text("Register ")#word("defer")#text(" for a single local scope.")

#tag(70, "Observe scope destruction", dark: false)
#text("Use destruction hooks only with a complete value ownership policy.")

#tag(173, "All decisions", dark: true)

#foot(182)

#mast("Choose  /  10", "Control sharing and lifetime", 183)
#bar("Do copies share identity?")
#tag(23, "Copy a value object", dark: false)
#text("Copy an object with value fields for independent records.")

#tag(65, "Share an object by identity", dark: false)
#text("Copy a ")#word("ref")#text(" when both paths must observe the same object.")

#bar("May a caller assign through the result?")
#tag(67, "Return a writable slot", dark: false)
#text("Return ")#word("var")#text(" to expose a stable writable slot.")

#tag(68, "Expose a read-only field", dark: false)
#text("Return ")#word("lent")#text(" to permit inspection through a read-only path.")

#bar("Is the previous owner still needed?")
#tag(33, "Copy a sequence of strings", dark: false)
#text("Keep an ordinary value copy to preserve the source.")

#tag(69, "Hand a buffer to a sink", dark: false)
#text("Use a ")#word("sink")#text(" parameter for a value the callee intends to retain.")

#tag(173, "All decisions", dark: true)

#foot(183)

#mast("Choose  /  11", "Stream and schedule items", 184)
#bar("Who controls the next step?")
#tag(71, "Yield values on demand", dark: false)
#text("Use an inline iterator for direct ")#word("for")#text(" traversal.")

#tag(73, "Resume a saved iterator", dark: false)
#text("Keep a closure iterator when calls must resume a saved position.")

#bar("Which queued item comes first?")
#tag(74, "Drain a queue in order", dark: false)
#text("Insert at the tail and pop at the head for arrival order.")

#tag(76, "Pull the smallest priority", dark: false)
#text("Use a heap when the next job is the minimum by a priority key.")

#bar("Where should a match stop the search?")
#tag(14, "Stop at a sentinel", dark: false)
#word("break")#text(" leaves the innermost loop.")

#tag(75, "Stop a nested search", dark: false)
#word("break search")#text(" exits a named block including all nested loops.")

#tag(173, "All decisions", dark: true)

#foot(184)

#mast("Choose  /  12", "Pass behavior to code", 185)
#bar("What must callbacks remember?")
#tag(78, "Keep state between calls", dark: false)
#text("Capture a shared counter for a running history.")

#tag(79, "Freeze each loop value", dark: false)
#text("Use ")#word("capture")#text(" to preserve one binding per delayed action.")

#bar("How long is the callback?")
#tag(81, "Write a short transformation", dark: false)
#text("An arrow works well for a short expression with an inferred input.")

#tag(80, "Pass a trailing code block", dark: false)
#text("Use a trailing ")#word("do")#text(" block when an API expects a multi-line action.")

#bar("Who chooses the implementation?")
#tag(77, "Accept a predicate", dark: false)
#text("Pass a predicate when the caller selects a policy.")

#tag(82, "Dispatch on runtime type", dark: false)
#text("Use a ")#word("method")#text(" for selection by the runtime object type.")

#tag(173, "All decisions", dark: true)

#foot(185)

#mast("Choose  /  13", "Reuse code across types", 186)
#bar("What connects the inputs?")
#tag(83, "Tie inputs to one type", dark: false)
#text("Use a shared ")#word("T")#text(" when several positions must agree.")

#tag(84, "Restrict a numeric operation", dark: false)
#text("Add a type class to restrict the family of possible types.")

#bar("Is the argument a type or a value?")
#tag(85, "Pass a type as an argument", dark: false)
#text("Accept ")#word("typedesc")#text(" to select a result element type.")

#tag(86, "Make a size part of the type", dark: false)
#text("Accept a static integer when it determines an array's shape.")

#bar("Is an operation required?")
#tag(87, "Require an operation", dark: false)
#text("A concept rejects a type without the required operation.")

#tag(92, "Probe an expression", dark: false)
#text("Probe with ")#word("compiles")#text(" when a fallback implementation is useful.")

#tag(173, "All decisions", dark: true)

#foot(186)

#mast("Choose  /  14", "Run code at compile time", 187)
#bar("What should the compiler produce?")
#tag(89, "Precompute a lookup", dark: false)
#text("A ")#word("const")#text(" initializer computes a value.")

#tag(93, "Inspect a syntax tree", dark: false)
#text("A macro constructs syntax that replaces its invocation.")

#bar("Should the argument run once?")
#tag(90, "Evaluate an expression once", dark: false)
#text("Bind a template input locally before using it twice.")

#tag(91, "Wrap a block of statements", dark: false)
#text("Accept an ")#word("untyped")#text(" body to control where the block runs.")

#bar("Where does a build choice come from?")
#tag(88, "Specialize a branch", dark: false)
#text("Use ")#word("when")#text(" on a known type for a specialization.")

#tag(94, "Select a build setting", dark: false)
#text("Use ")#word("booldefine")#text(" for a setting chosen by the build command.")

#tag(173, "All decisions", dark: true)

#foot(187)

#mast("Choose  /  15", "Organize and test modules", 188)
#bar("What belongs to the public API?")
#tag(97, "Hide writable fields", dark: false)
#text("Export a getter to keep a field private.")

#tag(98, "Re-export a dependency", dark: false)
#text("Re-export a dependency when clients should use its vocabulary.")

#bar("How many names should be visible?")
#tag(95, "Export a small API", dark: false)
#text("Import the module to access its public interface.")

#tag(96, "Control visible names", dark: false)
#text("Use ")#word("from")#text(" for selected names or a module alias for qualification.")

#bar("Who should run the example?")
#tag(99, "Check runnable documentation", dark: false)
#text("Place a public example in ")#word("runnableExamples")#text(" for documentation.")

#tag(100, "Test boundary cases", dark: false)
#text("Run a boundary table as a separate executable check.")

#tag(173, "All decisions", dark: true)

#foot(188)

#mast("Choose  /  16", "Use files and arguments", 189)
#bar("Is the input already a path?")
#tag(101, "Read a command line", dark: false)
#text("Separate options and positional arguments with ")#word("getopt")#text(".")

#tag(102, "Separate a filename", dark: false)
#text("Split a filename with ")#word("splitFile")#text(" to preserve dots in the stem.")

#bar("How much input belongs in memory?")
#tag(103, "Round-trip a temporary file", dark: false)
#text("Use ")#word("readFile")#text(" when the entire file is bounded and needed at once.")

#tag(105, "Process a file one line at a time", dark: false)
#text("Iterate ")#word("lines")#text(" for a running result over a large file.")

#bar("What should the test depend on?")
#tag(104, "Read lines from a stream", dark: false)
#text("A string stream covers line handling without a filesystem.")

#tag(106, "Handle a failed open", dark: false)
#text("A temporary directory exercises real open failures and cleanup.")

#tag(173, "All decisions", dark: true)

#foot(189)

#mast("Choose  /  17", "Exchange data and measure time", 190)
#bar("Which way does the conversion run?")
#tag(107, "Decode a typed record", dark: false)
#text("Decode an incoming tree into a typed record with ")#word("jsonTo")#text(".")

#tag(108, "Encode nested values", dark: false)
#text("Use ")#word("toJson")#text(" to build a tree and ")#word("$")#text(" to produce text.")

#bar("Which clock answers the question?")
#tag(110, "Represent an instant in UTC", dark: false)
#text("Use a UTC instant for an event timestamp.")

#tag(112, "Check an elapsed budget", dark: false)
#text("Use monotonic samples for a local elapsed-time budget.")

#bar("Do fractions affect a decision?")
#tag(111, "Subtract two instants", dark: false)
#text("Compare durations before discarding fractional seconds.")

#tag(16, "Split seconds into parts", dark: false)
#text("For a whole number of seconds, use ")#word("div")#text(" and ")#word("mod")#text(" for display.")

#tag(173, "All decisions", dark: true)

#foot(190)

#mast("Choose  /  18", "Coordinate asynchronous work", 191)
#bar("Where is the waiting?")
#tag(113, "Wait at the outer boundary", dark: false)
#text("Use ")#word("await")#text(" at a cooperative suspension point.")

#tag(116, "Wait for a worker thread", dark: false)
#text("Use a worker thread for code that must execute independently.")

#bar("What must finish first?")
#tag(114, "Collect two pending results", dark: false)
#text("Start independent futures before collecting them with ")#word("all")#text(".")

#tag(115, "Observe an asynchronous failure", dark: false)
#text("Observe completion inside a handler when failure changes the next step.")

#bar("How much state must change together?")
#tag(117, "Count across threads", dark: false)
#text("Use ")#word("fetchAdd")#text(" for one atomic counter.")

#tag(118, "Protect a pair of updates", dark: false)
#text("Use the same lock around all accesses to a related pair.")

#tag(173, "All decisions", dark: true)

#foot(191)

#mast("Choose  /  19", "Calculate within bounds", 192)
#bar("Can the intermediate value fit?")
#tag(119, "Widen before adding", dark: false)
#text("Widen before an arithmetic operation on two narrow inputs.")

#tag(120, "Check a length before adding", dark: false)
#text("Compare against remaining capacity when even a sum of machine integers might overflow.")

#bar("Which direction is down?")
#tag(121, "Round a negative measurement", dark: false)
#text("Use ")#word("floor")#text(" for a grid boundary at or below a floating coordinate.")

#tag(124, "Wrap a cursor backwards", dark: false)
#text("Use ")#word("floorMod")#text(" for a circular position with a positive integer period.")

#bar("Are values exact?")
#tag(122, "Compare approximate readings", dark: false)
#text("Choose a scale-appropriate tolerance for measured values.")

#tag(123, "Unpack two bytes explicitly", dark: false)
#text("Preserve exact bits and state the byte order for a packed integer.")

#tag(173, "All decisions", dark: true)

#foot(192)

#mast("Choose  /  20", "Reshape collections", 193)
#bar("How do rows arise?")
#tag(125, "Construct while filtering", dark: false)
#text("Use ")#word("collect")#text(" to filter and construct each output in one traversal.")

#tag(126, "Pair parallel columns", dark: false)
#text("Use ")#word("zip")#text(" for parallel columns, checking their lengths when required.")

#bar("Which copies should be independent?")
#tag(127, "Initialize independent cells", dark: false)
#text("Use ")#word("newSeqWith")#text(" to run a constructor separately for each slot.")

#tag(128, "Reverse a copy or the source", dark: false)
#text("Use ")#word("reversed")#text(" for a new ordering without changing the source.")

#bar("Are equal elements already grouped?")
#tag(129, "Remove runs of repeated values", dark: false)
#text("Use the sorted fast path of ")#word("deduplicate")#text(" only for sorted input.")

#tag(130, "Sort by a derived key", dark: false)
#text("Use ")#word("sortedByIt")#text(" to establish an explicit key order on a copy.")

#tag(173, "All decisions", dark: true)

#foot(193)

#mast("Choose  /  21", "Define operations on a type", 194)
#bar("Which write syntax fits?")
#tag(132, "Expose indexed reads and writes", dark: false)
#text("Define ")#word("[]=")#text(" for coordinates in an indexed collection.")

#tag(133, "Validate a property update", dark: false)
#text("Define a setter for a named property with a simple update policy.")

#bar("What will the loop consume?")
#tag(134, "Iterate over a custom range", dark: false)
#text("Define ")#word("items")#text(" to emit one element per iteration.")

#tag(135, "Support indexed traversal", dark: false)
#text("Define ")#word("pairs")#text(" to associate a meaningful position with each value.")

#bar("What defines a record?")
#tag(131, "Give a value a display spelling", dark: false)
#text("Use ")#word("$")#text(" to choose a useful display representation.")

#tag(136, "Define identity for a lookup", dark: false)
#text("Define equality and hashing together when identity omits a displayed field.")

#tag(173, "All decisions", dark: true)

#foot(194)

#mast("Choose  /  22", "Read unfamiliar declarations", 195)
#bar("Does this name refer to the same binding?")
#tag(137, "Recognize the same identifier", dark: false)
#text("Compare the first character before ignoring underscores and later ASCII case.")

#tag(138, "Give a local calculation scope", dark: false)
#text("Check whether an inner block introduces a fresh local with the same spelling.")

#bar("Who supplies the default?")
#tag(17, "Name an optional argument", dark: false)
#text("Use default parameters to make call arguments optional.")

#tag(139, "Supply field defaults", dark: false)
#text("Use field initializers when every ordinary constructor needs the same defaults.")

#bar("Which part of the signature matters?")
#tag(140, "Make a return value optional to use", dark: false)
#text("A ")#word("discardable")#text(" return can be ignored at a call site.")

#tag(141, "Declare a later procedure", dark: false)
#text("A header without a body may declare a procedure implemented later.")

#tag(173, "All decisions", dark: true)

#foot(195)

#mast("Choose  /  23", "Build text and URLs", 196)
#bar("Which empty strings matter?")
#tag(143, "Append to one string", dark: false)
#text("Skip empty pieces explicitly when building a compact list.")

#tag(144, "Keep a final empty line", dark: false)
#text("Keep the final empty suffix when splitting text for exact record counts.")

#bar("Is the input structured?")
#tag(145, "Remove only a real suffix", dark: false)
#text("Use ")#word("removeSuffix")#text(" for a literal ending.")

#tag(148, "Separate URL components", dark: false)
#text("Use ")#word("parseUri")#text(" to separate path, query and fragment before examining them.")

#bar("Are values going in or coming out?")
#tag(146, "Encode a query value", dark: false)
#text("Use ")#word("encodeQuery")#text(" to separate literal text from query syntax.")

#tag(147, "Read repeated query keys", dark: false)
#text("Use ")#word("decodeQuery")#text(" to visit repeated keys without losing their order.")

#tag(173, "All decisions", dark: true)

#foot(196)

#mast("Choose  /  24", "Manage a directory of files", 197)
#bar("Which entries belong in the report?")
#tag(150, "List matching files in order", dark: false)
#text("Visit immediate entries with ")#word("walkDir")#text(" and check their kind.")

#tag(151, "Traverse nested directories", dark: false)
#text("Use ")#word("walkDirRec")#text(" when descendants count too.")

#bar("What should happen to the old contents?")
#tag(152, "Copy a file before changing it", dark: false)
#text("Copy a file to preserve it at another path.")

#tag(153, "Append instead of replacing", dark: false)
#text("Open for append to retain the existing prefix while adding more data.")

#bar("Is a filesystem query necessary?")
#tag(149, "Normalize a relative path", dark: false)
#text("Normalize a path string without accessing the disk.")

#tag(154, "Measure stored bytes", dark: false)
#text("Use ")#word("getFileSize")#text(" to inspect the actual stored byte count.")

#tag(173, "All decisions", dark: true)

#foot(197)

#mast("Choose  /  25", "Combine operations in a program", 198)
#bar("How long should history last?")
#tag(155, "Tally normalized tags", dark: false)
#text("Count every occurrence across the full input.")

#tag(156, "Sum a sliding window", dark: false)
#text("Evict an old item from a deque to maintain a fixed-size window.")

#bar("What does a bad input cancel?")
#tag(157, "Import rows with line numbers", dark: false)
#text("Handle failures per row when partial imports are welcome.")

#tag(159, "Validate all changes before writing", dark: false)
#text("Apply changes to a draft when one rejection must cancel the full batch.")

#bar("Where should presentation live?")
#tag(158, "Rank a grouped report", dark: false)
#text("Choose a deterministic report order separately from aggregation.")

#tag(160, "Separate parsing from presentation", dark: false)
#text("Let the caller choose display text while a module handles parsing.")

#tag(173, "All decisions", dark: true)

#foot(198)

#mast("Choose  /  26", "Write a command-line tool", 199)
#bar("What did the caller pass?")
#tag(161, "Accept exactly one argument", dark: false)
#text("Check ")#word("paramCount")#text(" before using a fixed positional argument.")

#tag(162, "Read a numeric option", dark: false)
#text("Parse named settings when arguments carry option names and values.")

#bar("What stops the stream?")
#tag(163, "Distinguish a blank line from EOF", dark: false)
#text("Use the read result to distinguish an empty record from exhaustion.")

#tag(166, "Stop without an extra read", dark: false)
#text("Test a quota before reading when input might stay open after the last needed row.")

#bar("Where should a message go?")
#tag(164, "Stream numbered lines", dark: false)
#text("Send report rows to standard output, preserving input line numbers.")

#tag(165, "Keep diagnostics off the data stream", dark: false)
#text("Send diagnostics to standard error and use the exit status to communicate success.")

#tag(173, "All decisions", dark: true)

#foot(199)

#mast("Choose  /  27", "Validate records from a pipe", 200)
#bar("What makes a row valid?")
#tag(167, "Split settings at one delimiter", dark: false)
#text("Locate a single delimiter and validate both sides when extra separators belong to the value.")

#tag(168, "Require a fixed CSV width", dark: false)
#text("Ask a CSV parser to check decoded width when quoted separators are legal.")

#bar("Which rows must stay in memory?")
#tag(170, "Deduplicate after normalization", dark: false)
#text("Store every distinct key to suppress repeats over the entire input.")

#tag(171, "Keep the most recent records", dark: false)
#text("Keep a bounded suffix when only the most recent rows matter.")

#bar("Can earlier results survive an error?")
#tag(169, "Enforce a JSON Lines schema", dark: false)
#text("Emit each validated JSON record immediately if partial success is useful.")

#tag(172, "Commit a complete order batch", dark: false)
#text("Publish only after end of input if one bad row invalidates the entire report.")

#tag(173, "All decisions", dark: true)

#foot(200)

#mast("Practice", "Write the code", 201)
#text("Open ")#word("practice/01/work.nim")#text(" in the extracted kit. Replace the error pragma with your body. Run ")#word("nim c -r work.nim")#text(" from that folder. A passing run is silent. A failed run reports every mismatch and exits with status 1.")

#tag(298, "Debug the faulty programs first", dark: true)
#tag(202, "01   Count partially filled crates", dark: false)
#tag(203, "02   Sum only valid readings", dark: false)
#tag(204, "03   Require every permission", dark: false)
#tag(205, "04   Drop just the first match", dark: false)
#tag(206, "05   Keep tags in arrival order", dark: false)
#tag(207, "06   Count a sorted run", dark: false)
#tag(208, "07   Take a setting's value", dark: false)
#tag(209, "08   Accept only whole dimensions", dark: false)
#tag(210, "09   Keep zero and reject bad input", dark: false)
#tag(211, "10   Make a separate counter", dark: false)
#tag(212, "11   Service the oldest request", dark: false)
#tag(213, "12   Remember a running total", dark: false)
#tag(214, "13   Return a generic endpoint", dark: false)
#tag(215, "14   Evaluate a supplied call once", dark: false)
#tag(216, "15   Test both ends of a range", dark: false)
#tag(217, "16   Count blank records too", dark: false)
#tag(218, "17   Enforce a fractional deadline", dark: false)
#tag(219, "18   Preserve request order", dark: false)
#tag(220, "19   Add two byte counts", dark: false)
#tag(221, "20   Refuse unequal column sizes", dark: false)
#tag(222, "21   Format coordinates consistently", dark: false)
#tag(223, "22   Override just the delay", dark: false)
#tag(224, "23   Collect repeated tags", dark: false)
#tag(225, "24   Select a report filename", dark: false)
#tag(226, "25   Keep a failed transfer atomic", dark: false)
#tag(227, "26   Read up to a quota", dark: false)
#tag(228, "27   Publish only a complete batch", dark: false)
#tag(229, "Compare solutions and near misses", dark: true)

#foot(201)

#mast("Write  /  01", "Count partially filled crates", 202)
#listing("func crates(n: int): int =\n  # Write the body here", dark: true)
#text("Return the crates needed for n items. Each crate holds six. Assume n is nonnegative, including zero.")

#listing("crates(0)", dark: false)
#output("0", label: "Case 1")
#listing("crates(1)", dark: false)
#output("1", label: "Case 2")
#listing("crates(6)", dark: false)
#output("1", label: "Case 3")
#listing("crates(7)", dark: false)
#output("2", label: "Case 4")
#bar("Hint")
#text("Work through 0, 1, 6 and 7 on paper. How many items can you remove before the number of crates must drop by one?")

#tag(12, "Review  ·  Choose a value lazily", dark: false)
#tag(299, "Debug a faulty implementation", dark: false)
#tag(229, "Show solution and near miss", dark: true)

#foot(202)

#mast("Write  /  02", "Sum only valid readings", 203)
#listing("func total(xs: openArray[int]): int =\n  # Write the body here", dark: true)
#text("Sum the nonnegative entries, stopping at the first minus one. Ignore other negatives. Assume the total fits in an int.")

#listing("total([])", dark: false)
#output("0", label: "Case 1")
#listing("total([2, -2, 3])", dark: false)
#output("5", label: "Case 2")
#listing("total([2, -1, 3])", dark: false)
#output("2", label: "Case 3")
#listing("total([-1, 8])", dark: false)
#output("0", label: "Case 4")
#bar("Hint")
#text("A negative reading can mean either skip this number or stop reading altogether. Which test has to run first?")

#tag(20, "Review  ·  Read arrays and sequences", dark: false)
#tag(300, "Debug a faulty implementation", dark: false)
#tag(230, "Show solution and near miss", dark: true)

#foot(203)

#mast("Write  /  03", "Require every permission", 204)
#listing("type Right = enum see, change, share\nfunc canEdit(r: set[Right]): bool =\n  # Write the body here", dark: true)
#text("Editing requires both seeing and changing. Extra rights are allowed. Return whether the request is permitted.")

#listing("canEdit({})", dark: false)
#output("false", label: "Case 1")
#listing("canEdit({see})", dark: false)
#output("false", label: "Case 2")
#listing("canEdit({see, change})", dark: false)
#output("true", label: "Case 3")
#listing("canEdit({see, change, share})", dark: false)
#output("true", label: "Case 4")
#bar("Hint")
#text("Try granting a third permission to someone who can already edit. Should that revoke anything?")

#tag(25, "Review  ·  Combine small sets of flags", dark: false)
#tag(301, "Debug a faulty implementation", dark: false)
#tag(231, "Show solution and near miss", dark: true)

#foot(204)

#mast("Write  /  04", "Drop just the first match", 205)
#listing("func drop(xs: seq[int]; n: int): seq[int] =\n  # Write the body here", dark: true)
#text("Return a copy without the first target, preserving order. Leave an absent target alone.")

#listing("drop(@[], 1)", dark: false)
#output("newSeq[int]()", label: "Case 1")
#listing("drop(@[2, 1, 2], 2)", dark: false)
#output("@[1, 2]", label: "Case 2")
#listing("drop(@[4, 7, 1], 7)", dark: false)
#output("@[4, 1]", label: "Case 3")
#listing("drop(@[1, 2], 3)", dark: false)
#output("@[1, 2]", label: "Case 4")
#bar("Hint")
#text("After removing one item you no longer need to search. Make sure a failed search cannot become a deletion index.")

#tag(31, "Review  ·  Remove a slot", dark: false)
#tag(302, "Debug a faulty implementation", dark: false)
#tag(232, "Show solution and near miss", dark: true)

#foot(205)

#mast("Write  /  05", "Keep tags in arrival order", 206)
#listing("import std/sets\nproc unique(xs: seq[string]): seq[string] =\n  # Write the body here", dark: true)
#text("Return each distinct string once in order of first appearance. Case matters. The empty string is a valid tag.")

#listing("unique(@[])", dark: false)
#output("newSeq[string]()", label: "Case 1")
#listing("unique(@[\"a\", \"a\"])", dark: false)
#output("@[\"a\"]", label: "Case 2")
#listing("unique(@[\"b\", \"a\", \"b\"])", dark: false)
#output("@[\"b\", \"a\"]", label: "Case 3")
#listing("unique(@[\"\", \"X\", \"x\"])", dark: false)
#output("@[\"\", \"X\", \"x\"]", label: "Case 4")
#bar("Hint")
#text("Decide whether to emit a tag while walking the original sequence. What must you remember about earlier tags?")

#tag(39, "Review  ·  Keep the first occurrence", dark: false)
#tag(303, "Debug a faulty implementation", dark: false)
#tag(233, "Show solution and near miss", dark: true)

#foot(206)

#mast("Write  /  06", "Count a sorted run", 207)
#listing("import std/algorithm\nfunc countKey(xs: openArray[int];\n              k: int): int =\n  # Write the body here", dark: true)
#text("Count occurrences of k in an ascending array, allowing duplicates. Do not traverse the whole run.")

#listing("countKey([], 3)", dark: false)
#output("0", label: "Case 1")
#listing("countKey([1, 3], 2)", dark: false)
#output("0", label: "Case 2")
#listing("countKey([2, 3], 3)", dark: false)
#output("1", label: "Case 3")
#listing("countKey([3, 3, 3, 4], 3)", dark: false)
#output("3", label: "Case 4")
#bar("Hint")
#text("Imagine inserting one copy just before the run and another just after it. Work out the distance between those two positions in the original array.")

#tag(45, "Review  ·  Locate a sorted interval", dark: false)
#tag(304, "Debug a faulty implementation", dark: false)
#tag(234, "Show solution and near miss", dark: true)

#foot(207)

#mast("Write  /  07", "Take a setting's value", 208)
#listing("import std/strutils\nfunc value(line: string): string =\n  # Write the body here", dark: true)
#text("Return everything after the first equals sign with surrounding spaces removed. If the sign is absent, return an empty string.")

#listing("value(\"a= b \")", dark: false)
#output("\"b\"", label: "Case 1")
#listing("value(\"a=b=c\")", dark: false)
#output("\"b=c\"", label: "Case 2")
#listing("value(\"x\")", dark: false)
#output("\"\"", label: "Case 3")
#listing("value(\"a=\")", dark: false)
#output("\"\"", label: "Case 4")
#bar("Hint")
#text("In ")#word("x=a=b")#text(", only one of the two equals signs is punctuation. Preserve the other one as data.")

#tag(47, "Review  ·  Split only once", dark: false)
#tag(305, "Debug a faulty implementation", dark: false)
#tag(235, "Show solution and near miss", dark: true)

#foot(208)

#mast("Write  /  08", "Accept only whole dimensions", 209)
#listing("import std/strscans\nproc valid(s: string): bool =\n  # Write the body here", dark: true)
#text("Recognize two positive integers separated by a lowercase x. Require the entire input to match. Assume the integers fit.")

#listing("valid(\"4x9\")", dark: false)
#output("true", label: "Case 1")
#listing("valid(\"0x2\")", dark: false)
#output("false", label: "Case 2")
#listing("valid(\"4x9px\")", dark: false)
#output("false", label: "Case 3")
#listing("valid(\"4\")", dark: false)
#output("false", label: "Case 4")
#bar("Hint")
#text("The input can start with a valid pair and still have bytes left. Check consumption separately from positivity.")

#tag(55, "Review  ·  Match an entire shape", dark: false)
#tag(306, "Debug a faulty implementation", dark: false)
#tag(236, "Show solution and near miss", dark: true)

#foot(209)

#mast("Write  /  09", "Keep zero and reject bad input", 210)
#listing("import std/[strutils, options]\nproc amount(s: string): Option[int] =\n  # Write the body here", dark: true)
#text("Parse a nonnegative integer with strutils.parseInt. Return an empty option on invalid text or a negative result.")

#listing("amount(\"7\")", dark: false)
#output("some(7)", label: "Case 1")
#listing("amount(\"0\")", dark: false)
#output("some(0)", label: "Case 2")
#listing("amount(\"-1\")", dark: false)
#output("none(int)", label: "Case 3")
#listing("amount(\"?\")", dark: false)
#output("none(int)", label: "Case 4")
#bar("Hint")
#text("List the inputs that carry a payload. Zero needs its own spot on the number line between negative and positive.")

#tag(59, "Review  ·  Return a possible index", dark: false)
#tag(307, "Debug a faulty implementation", dark: false)
#tag(237, "Show solution and near miss", dark: true)

#foot(210)

#mast("Write  /  10", "Make a separate counter", 211)
#listing("type Counter = ref object\n  n: int\nproc clone(c: Counter): Counter =\n  # Write the body here", dark: true)
#text("Given a non-nil counter, return a new one with the same count. Changing it must leave the input alone.")

#bar("Test helper")
#listing("proc afterChange(): int =\n  let a = Counter()\n  let b = clone(a)\n  inc b.n\n  a.n", dark: true)
#listing("clone(Counter(n: 3)).n", dark: false)
#output("3", label: "Case 1")
#listing("clone(Counter()).n", dark: false)
#output("0", label: "Case 2")
#listing("clone(Counter(n: -1)).n", dark: false)
#output("-1", label: "Case 3")
#listing("afterChange()", dark: false)
#output("0", label: "Case 4")
#bar("Hint")
#text("An equality check on the two counts is insufficient. Which operation would distinguish two handles to one counter from two separate counters?")

#tag(66, "Review  ·  Find sharing inside a copy", dark: false)
#tag(308, "Debug a faulty implementation", dark: false)
#tag(238, "Show solution and near miss", dark: true)

#foot(211)

#mast("Write  /  11", "Service the oldest request", 212)
#listing("import std/deques\nproc serve(xs: seq[int]): seq[int] =\n  # Write the body here", dark: true)
#text("Enqueue the given numbers in order and remove up to two requests from the front. Return the removed values in service order.")

#listing("serve(@[])", dark: false)
#output("newSeq[int]()", label: "Case 1")
#listing("serve(@[5])", dark: false)
#output("@[5]", label: "Case 2")
#listing("serve(@[5, 7])", dark: false)
#output("@[5, 7]", label: "Case 3")
#listing("serve(@[5, 7, 9])", dark: false)
#output("@[5, 7]", label: "Case 4")
#bar("Hint")
#text("Draw the queue after three arrivals. Mark the end holding the oldest request and identify both reasons service must stop.")

#tag(74, "Review  ·  Drain a queue in order", dark: false)
#tag(309, "Debug a faulty implementation", dark: false)
#tag(239, "Show solution and near miss", dark: true)

#foot(212)

#mast("Write  /  12", "Remember a running total", 213)
#listing("proc balance(start: int): proc(n: int): int =\n  # Write the body here", dark: true)
#text("Return a callback that adds each argument to its own running balance and returns the updated value. Assume additions fit.")

#bar("Test helper")
#listing("proc twoCalls(): int =\n  let b = balance(1)\n  discard b(2)\n  b(3)", dark: true)
#listing("balance(5)(2)", dark: false)
#output("7", label: "Case 1")
#listing("balance(0)(-2)", dark: false)
#output("-2", label: "Case 2")
#listing("balance(8)(0)", dark: false)
#output("8", label: "Case 3")
#listing("twoCalls()", dark: false)
#output("6", label: "Case 4")
#bar("Hint")
#text("A factory call should initialize the balance once. A callback invocation should find the balance left by the previous call.")

#tag(78, "Review  ·  Keep state between calls", dark: false)
#tag(310, "Debug a faulty implementation", dark: false)
#tag(240, "Show solution and near miss", dark: true)

#foot(213)

#mast("Write  /  13", "Return a generic endpoint", 214)
#listing("func lastOr[T](xs: openArray[T];\n               fallback: T): T =\n  # Write the body here", dark: true)
#text("Return the last item of any nonempty input or a fallback of the same type on empty input.")

#listing("lastOr(newSeq[int](), 7)", dark: false)
#output("7", label: "Case 1")
#listing("lastOr([1], 9)", dark: false)
#output("1", label: "Case 2")
#listing("lastOr([3, 5], 8)", dark: false)
#output("5", label: "Case 3")
#listing("lastOr([\"a\", \"b\"], \"?\")", dark: false)
#output("\"b\"", label: "Case 4")
#bar("Hint")
#text("First rule out an empty input. The endpoint you want stays one position from the end as the length changes.")

#tag(83, "Review  ·  Tie inputs to one type", dark: false)
#tag(311, "Debug a faulty implementation", dark: false)
#tag(241, "Show solution and near miss", dark: true)

#foot(214)

#mast("Write  /  14", "Evaluate a supplied call once", 215)
#listing("var calls = 0\nproc tick(): int =\n  inc calls\n  calls\ntemplate doubled(x: int): int =\n  # Write the body here", dark: true)
#text("Implement a template that adds an integer expression to itself but evaluates it only once. Assume the sum fits.")

#listing("doubled(0)", dark: false)
#output("0", label: "Case 1")
#listing("doubled(3)", dark: false)
#output("6", label: "Case 2")
#listing("doubled(tick())", dark: false)
#output("2", label: "Case 3")
#listing("calls", dark: false)
#output("1", label: "Case 4")
#bar("Hint")
#text("Substitute ")#word("tick()")#text(" for each occurrence of the template parameter on paper. How many calls would that expansion make?")

#tag(90, "Review  ·  Evaluate an expression once", dark: false)
#tag(312, "Debug a faulty implementation", dark: false)
#tag(242, "Show solution and near miss", dark: true)

#foot(215)

#mast("Write  /  15", "Test both ends of a range", 216)
#listing("func rating*(n: int): int =\n  # Write the body here", dark: true)
#text("Return a value clamped to the inclusive interval 1 through 5. Export the procedure for use in another module.")

#listing("rating(0)", dark: false)
#output("1", label: "Case 1")
#listing("rating(1)", dark: false)
#output("1", label: "Case 2")
#listing("rating(5)", dark: false)
#output("5", label: "Case 3")
#listing("rating(6)", dark: false)
#output("5", label: "Case 4")
#bar("Hint")
#text("For each endpoint, test the endpoint itself and a value just outside it. Which of those four cases must change?")

#tag(100, "Review  ·  Test boundary cases", dark: false)
#tag(313, "Debug a faulty implementation", dark: false)
#tag(243, "Show solution and near miss", dark: true)

#foot(216)

#mast("Write  /  16", "Count blank records too", 217)
#listing("import std/streams\nproc rows(text: string): int =\n  # Write the body here", dark: true)
#text("Count all lines delivered by a string stream, including empty lines. Do not add a record just because the input ends in a newline.")

#listing("rows(\"\")", dark: false)
#output("0", label: "Case 1")
#listing("rows(\"abc\")", dark: false)
#output("1", label: "Case 2")
#listing("rows(\"abc\\n\")", dark: false)
#output("1", label: "Case 3")
#listing("rows(\"a\\n\\nb\")", dark: false)
#output("3", label: "Case 4")
#bar("Hint")
#text("An empty line and end of input both seem to contain no text. Look at what the stream reports about the read itself.")

#tag(104, "Review  ·  Read lines from a stream", dark: false)
#tag(314, "Debug a faulty implementation", dark: false)
#tag(244, "Show solution and near miss", dark: true)

#foot(217)

#mast("Write  /  17", "Enforce a fractional deadline", 218)
#listing("import std/times\nfunc expired(d: Duration): bool =\n  # Write the body here", dark: true)
#text("Return true once an elapsed duration has reached at least 1500 milliseconds, including equality.")

#listing("expired(initDuration())", dark: false)
#output("false", label: "Case 1")
#listing("expired(initDuration(milliseconds = 1499))", dark: false)
#output("false", label: "Case 2")
#listing("expired(initDuration(milliseconds = 1500))", dark: false)
#output("true", label: "Case 3")
#listing("expired(initDuration(seconds = 2))", dark: false)
#output("true", label: "Case 4")
#bar("Hint")
#text("At what stage could 1499 and 1500 milliseconds turn into the same number? Keep enough precision to tell them apart.")

#tag(111, "Review  ·  Subtract two instants", dark: false)
#tag(315, "Debug a faulty implementation", dark: false)
#tag(245, "Show solution and near miss", dark: true)

#foot(218)

#mast("Write  /  18", "Preserve request order", 219)
#listing("import std/asyncdispatch\nproc fetch(n: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return n\nproc pair(a, b: int): Future[seq[int]] =\n  # Write the body here", dark: true)
#text("Start two asynchronous calls using the supplied fetch procedure. Return a future of the results in argument order.")

#listing("waitFor(pair(1, 1))", dark: false)
#output("@[1, 1]", label: "Case 1")
#listing("waitFor(pair(1, 9))", dark: false)
#output("@[1, 9]", label: "Case 2")
#listing("waitFor(pair(8, 2))", dark: false)
#output("@[8, 2]", label: "Case 3")
#listing("waitFor(pair(0, -1))", dark: false)
#output("@[0, -1]", label: "Case 4")
#bar("Hint")
#text("Keep both future handles before collecting either value. Do not infer the intended result order from the completion times.")

#tag(114, "Review  ·  Collect two pending results", dark: false)
#tag(316, "Debug a faulty implementation", dark: false)
#tag(246, "Show solution and near miss", dark: true)

#foot(219)

#mast("Write  /  19", "Add two byte counts", 220)
#listing("func combined(a, b: uint8): int =\n  # Write the body here", dark: true)
#text("Return the mathematical sum of two unsigned bytes as an int. The full range from zero to 510 must be representable.")

#listing("combined(0, 0)", dark: false)
#output("0", label: "Case 1")
#listing("combined(255, 0)", dark: false)
#output("255", label: "Case 2")
#listing("combined(255, 1)", dark: false)
#output("256", label: "Case 3")
#listing("combined(255, 255)", dark: false)
#output("510", label: "Case 4")
#bar("Hint")
#text("Check the type of the operands at the instant addition takes place. Is there enough room for 256?")

#tag(119, "Review  ·  Widen before adding", dark: false)
#tag(317, "Debug a faulty implementation", dark: false)
#tag(247, "Show solution and near miss", dark: true)

#foot(220)

#mast("Write  /  20", "Refuse unequal column sizes", 221)
#listing("import std/[options, sequtils]\ntype Rows = seq[(int, int)]\nproc pair(a, b: seq[int]):\n    Option[Rows] =\n  # Write the body here", dark: true)
#text("Pair two sequences by position. Return an empty option if the lengths differ. Two empty columns form a valid empty result.")

#listing("pair(@[], @[])", dark: false)
#output("some(newSeq[(int, int)]())", label: "Case 1")
#listing("pair(@[1], @[2])", dark: false)
#output("some(@[(1, 2)])", label: "Case 2")
#listing("pair(@[1], @[])", dark: false)
#output("none(Rows)", label: "Case 3")
#listing("pair(@[1], @[2, 3])", dark: false)
#output("none(Rows)", label: "Case 4")
#bar("Hint")
#text("Ask whether the result alone could distinguish two empty inputs from one empty input paired with a nonempty one.")

#tag(126, "Review  ·  Pair parallel columns", dark: false)
#tag(318, "Debug a faulty implementation", dark: false)
#tag(248, "Show solution and near miss", dark: true)

#foot(221)

#mast("Write  /  21", "Format coordinates consistently", 222)
#listing("type Point = tuple[x, y: int]\nfunc `$`(p: Point): string =\n  # Write the body here", dark: true)
#text("Define a display operator for a point. Put the horizontal coordinate first, then a comma and the vertical coordinate with no spaces.")

#listing("$(Point((0, 0)))", dark: false)
#output("\"0,0\"", label: "Case 1")
#listing("$(Point((1, 2)))", dark: false)
#output("\"1,2\"", label: "Case 2")
#listing("$(Point((-3, 3)))", dark: false)
#output("\"-3,3\"", label: "Case 3")
#listing("$(Point((8, 8)))", dark: false)
#output("\"8,8\"", label: "Case 4")
#bar("Hint")
#text("Give the two coordinates different signs. Write down the two integer strings separately before joining them.")

#tag(131, "Review  ·  Give a value a display spelling", dark: false)
#tag(319, "Debug a faulty implementation", dark: false)
#tag(249, "Show solution and near miss", dark: true)

#foot(222)

#mast("Write  /  22", "Override just the delay", 223)
#listing("type Policy = object\n  attempts: int = 3\n  delay: int = 20\nfunc retry(n: int): Policy =\n  # Write the body here", dark: true)
#text("Build a retry policy for the supplied delay. Clamp a negative delay to zero. Preserve the attempt count declared on the type.")

#listing("retry(5).delay", dark: false)
#output("5", label: "Case 1")
#listing("retry(5).attempts", dark: false)
#output("3", label: "Case 2")
#listing("retry(0).delay", dark: false)
#output("0", label: "Case 3")
#listing("retry(-1).delay", dark: false)
#output("0", label: "Case 4")
#bar("Hint")
#text("Which field should the constructor fill automatically? A delay of zero has a meaning distinct from omitting the delay.")

#tag(139, "Review  ·  Supply field defaults", dark: false)
#tag(320, "Debug a faulty implementation", dark: false)
#tag(250, "Show solution and near miss", dark: true)

#foot(223)

#mast("Write  /  23", "Collect repeated tags", 224)
#listing("import std/uri\nproc tags(q: string): seq[string] =\n  # Write the body here", dark: true)
#text("Decode the query and collect every value whose key is tag. Keep the original order and decode query spaces.")

#listing("tags(\"page=2\")", dark: false)
#output("newSeq[string]()", label: "Case 1")
#listing("tags(\"tag=a+b\")", dark: false)
#output("@[\"a b\"]", label: "Case 2")
#listing("tags(\"tag=a&tag=b\")", dark: false)
#output("@[\"a\", \"b\"]", label: "Case 3")
#listing("tags(\"a=x&tag=a%26b\")", dark: false)
#output("@[\"a&b\"]", label: "Case 4")
#bar("Hint")
#text("One matching key tells you nothing about later keys. Keep scanning after the first match.")

#tag(147, "Review  ·  Read repeated query keys", dark: false)
#tag(321, "Debug a faulty implementation", dark: false)
#tag(251, "Show solution and near miss", dark: true)

#foot(224)

#mast("Write  /  24", "Select a report filename", 225)
#listing("import std/[os, strutils]\nfunc csvFile(name: string): bool =\n  # Write the body here", dark: true)
#text("Accept filenames whose final extension is csv, ignoring ASCII case. A suffix like .csv.bak is not a CSV file.")

#listing("csvFile(\"sales.csv\")", dark: false)
#output("true", label: "Case 1")
#listing("csvFile(\"report.CSV\")", dark: false)
#output("true", label: "Case 2")
#listing("csvFile(\"sales.csv.bak\")", dark: false)
#output("false", label: "Case 3")
#listing("csvFile(\"notes\")", dark: false)
#output("false", label: "Case 4")
#bar("Hint")
#text("First separate the filename into its components. Case folding is needed on just one of them.")

#tag(150, "Review  ·  List matching files in order", dark: false)
#tag(322, "Debug a faulty implementation", dark: false)
#tag(252, "Show solution and near miss", dark: true)

#foot(225)

#mast("Write  /  25", "Keep a failed transfer atomic", 226)
#listing("type Bins = tuple[left, right: int]\nfunc transfer(b: Bins; n: int): Bins =\n  # Write the body here", dark: true)
#text("Move n units between two bins only if n is nonnegative and available. On failure return the unchanged pair. Assume both bins start nonnegative and their sum fits.")

#listing("transfer((4, 2), 3)", dark: false)
#output("(1, 5)", label: "Case 1")
#listing("transfer((4, 2), 4)", dark: false)
#output("(0, 6)", label: "Case 2")
#listing("transfer((4, 2), 5)", dark: false)
#output("(4, 2)", label: "Case 3")
#listing("transfer((4, 2), -1)", dark: false)
#output("(4, 2)", label: "Case 4")
#bar("Hint")
#text("List every reason to reject a request before computing the new pair. A negative transfer can preserve the total and still be wrong.")

#tag(159, "Review  ·  Validate all changes before writing", dark: false)
#tag(323, "Debug a faulty implementation", dark: false)
#tag(253, "Show solution and near miss", dark: true)

#foot(226)

#mast("Write  /  26", "Read up to a quota", 227)
#listing("import std/streams\nproc take(s: Stream; n: int): int =\n  # Write the body here", dark: true)
#text("Take at most n lines from a stream. Return how many you consumed. A nonpositive quota must leave the stream untouched. The helper checks which line comes next.")

#bar("Test helper")
#listing("proc checkNext(n: int): string =\n  let s = newStringStream(\"a\\nb\\nc\\n\")\n  defer: s.close()\n  let used = take(s, n)\n  var row: string\n  if not s.readLine(row): row = \"end\"\n  $used & \":\" & row", dark: true)
#listing("checkNext(0)", dark: false)
#output("\"0:a\"", label: "Case 1")
#listing("checkNext(1)", dark: false)
#output("\"1:b\"", label: "Case 2")
#listing("checkNext(3)", dark: false)
#output("\"3:end\"", label: "Case 3")
#listing("checkNext(5)", dark: false)
#output("\"3:end\"", label: "Case 4")
#bar("Hint")
#text("When you reach the limit, does the loop evaluate the read operation another time just to decide whether to stop?")

#tag(166, "Review  ·  Stop without an extra read", dark: false)
#tag(324, "Debug a faulty implementation", dark: false)
#tag(254, "Show solution and near miss", dark: true)

#foot(227)

#mast("Write  /  27", "Publish only a complete batch", 228)
#listing("import std/strutils\nproc receipt(rows: seq[string]): string =\n  # Write the body here", dark: true)
#text("Start with ten units. Read nonnegative decimal requests using parseInt. Return the final balance as text, or the single word rejected if any field is malformed, negative or too large.")

#listing("receipt(@[])", dark: false)
#output("\"10\"", label: "Case 1")
#listing("receipt(@[\"4\", \"6\"])", dark: false)
#output("\"0\"", label: "Case 2")
#listing("receipt(@[\"4\", \"?\"])", dark: false)
#output("\"rejected\"", label: "Case 3")
#listing("receipt(@[\"4\", \"7\"])", dark: false)
#output("\"rejected\"", label: "Case 4")
#bar("Hint")
#text("A valid first row can be followed by a bad one. Where can you return a balance without committing to it too early?")

#tag(172, "Review  ·  Commit a complete order batch", dark: false)
#tag(325, "Debug a faulty implementation", dark: false)
#tag(255, "Show solution and near miss", dark: true)

#foot(228)

#mast("Answer  /  01", "Count partially filled crates", 229)
#listing("func crates(n: int): int =\n  if n == 0: 0 else: 1 + (n - 1) div 6", dark: true)
#text("Reserve one crate for the first item, then count the complete groups of six among the remaining items. The zero case needs no reservation.")

#bar("Why the near miss fails")
#listing("  n div 6", dark: false)
#text("Counting only full crates loses every partial crate. Exact multiples hide the mistake.")

#listing("crates(1)", dark: false)
#output("0", label: "Case 2 · Got")
#output("1", label: "Need")
#listing("crates(7)", dark: false)
#output("1", label: "Case 4 · Got")
#output("2", label: "Need")
#tag(202, "Back to the problem", dark: false)
#tag(299, "Back to the repair", dark: false)
#tag(203, "Next problem", dark: false)

#foot(229)

#mast("Answer  /  02", "Sum only valid readings", 230)
#listing("func total(xs: openArray[int]): int =\n  for x in xs:\n    if x == -1: break\n    if x >= 0: result += x", dark: true)
#text("Handle the sentinel before applying the general filter. The implicit integer result starts at zero.")

#bar("Why the near miss fails")
#listing("  for x in xs:\n    if x >= 0: result += x", dark: false)
#text("Treating minus one as just another invalid reading allows later entries into the sum.")

#listing("total([2, -1, 3])", dark: false)
#output("5", label: "Case 3 · Got")
#output("2", label: "Need")
#listing("total([-1, 8])", dark: false)
#output("8", label: "Case 4 · Got")
#output("0", label: "Need")
#tag(203, "Back to the problem", dark: false)
#tag(300, "Back to the repair", dark: false)
#tag(204, "Next problem", dark: false)

#foot(230)

#mast("Answer  /  03", "Require every permission", 231)
#listing("type Right = enum see, change, share\nfunc canEdit(r: set[Right]): bool =\n  {see, change} <= r", dark: true)
#text("The required set must be a subset of the supplied rights. Order is irrelevant.")

#bar("Why the near miss fails")
#listing("  {see, change} == r", dark: false)
#text("Equality rejects a caller who has all required rights plus one more.")

#listing("canEdit({see, change, share})", dark: false)
#output("false", label: "Case 4 · Got")
#output("true", label: "Need")
#tag(204, "Back to the problem", dark: false)
#tag(301, "Back to the repair", dark: false)
#tag(205, "Next problem", dark: false)

#foot(231)

#mast("Answer  /  04", "Drop just the first match", 232)
#listing("func drop(xs: seq[int]; n: int): seq[int] =\n  result = xs\n  let i = result.find(n)\n  if i >= 0: result.delete(i)", dark: true)
#text("Search once in the copied value. Guard the miss sentinel before deleting a single slot.")

#bar("Why the near miss fails")
#listing("  for x in xs:\n    if x != n: result.add x", dark: false)
#text("A filter has no memory of the first removal and drops every match.")

#listing("drop(@[2, 1, 2], 2)", dark: false)
#output("@[1]", label: "Case 2 · Got")
#output("@[1, 2]", label: "Need")
#tag(205, "Back to the problem", dark: false)
#tag(302, "Back to the repair", dark: false)
#tag(206, "Next problem", dark: false)

#foot(232)

#mast("Answer  /  05", "Keep tags in arrival order", 233)
#listing("import std/sets\nproc unique(xs: seq[string]): seq[string] =\n  var seen = initHashSet[string]()\n  for x in xs:\n    if not seen.containsOrIncl(x):\n      result.add x", dark: true)
#text("Record the entire history in the set. The result sequence follows input order because the loop visits the source.")

#bar("Why the near miss fails")
#listing("  for x in xs:\n    if result.len == 0 or result[^1] != x:\n      result.add x", dark: false)
#text("Comparing against the previous output catches adjacent repeats but loses the history of earlier tags.")

#listing("unique(@[\"b\", \"a\", \"b\"])", dark: false)
#output("@[\"b\", \"a\", \"b\"]", label: "Case 3 · Got")
#output("@[\"b\", \"a\"]", label: "Need")
#tag(206, "Back to the problem", dark: false)
#tag(303, "Back to the repair", dark: false)
#tag(207, "Next problem", dark: false)

#foot(233)

#mast("Answer  /  06", "Count a sorted run", 234)
#listing("import std/algorithm\nfunc countKey(xs: openArray[int];\n              k: int): int =\n  xs.upperBound(k) - xs.lowerBound(k)", dark: true)
#text("Subtract the first valid insertion position from the position after all equal keys. No indexing is needed.")

#bar("Why the near miss fails")
#listing("  int(xs.binarySearch(k) >= 0)", dark: false)
#text("Converting a successful search to one bit answers presence, not multiplicity.")

#listing("countKey([3, 3, 3, 4], 3)", dark: false)
#output("1", label: "Case 4 · Got")
#output("3", label: "Need")
#tag(207, "Back to the problem", dark: false)
#tag(304, "Back to the repair", dark: false)
#tag(208, "Next problem", dark: false)

#foot(234)

#mast("Answer  /  07", "Take a setting's value", 235)
#listing("import std/strutils\nfunc value(line: string): string =\n  let pair = line.split('=', maxsplit = 1)\n  if pair.len == 2: result = pair[1].strip", dark: true)
#text("Limit the number of cuts to one. A missing second field leaves the default string result empty.")

#bar("Why the near miss fails")
#listing("  let pair = line.split('=')\n  if pair.len >= 2: result = pair[1].strip", dark: false)
#text("Unrestricted splitting produces three fields for the second call, but the code keeps only the middle field.")

#listing("value(\"a=b=c\")", dark: false)
#output("\"b\"", label: "Case 2 · Got")
#output("\"b=c\"", label: "Need")
#tag(208, "Back to the problem", dark: false)
#tag(305, "Back to the repair", dark: false)
#tag(209, "Next problem", dark: false)

#foot(235)

#mast("Answer  /  08", "Accept only whole dimensions", 236)
#listing("import std/strscans\nproc valid(s: string): bool =\n  var a, b: int\n  scanf(s, \"$ix$i$.\", a, b) and\n    a > 0 and b > 0", dark: true)
#text("Check complete consumption in the pattern. Only a successful match permits both comparisons to run.")

#bar("Why the near miss fails")
#listing("  var a, b: int\n  scanf(s, \"$ix$i\", a, b) and\n    a > 0 and b > 0", dark: false)
#text("Without the end marker, a valid prefix masks an unsupported suffix.")

#listing("valid(\"4x9px\")", dark: false)
#output("true", label: "Case 3 · Got")
#output("false", label: "Need")
#tag(209, "Back to the problem", dark: false)
#tag(306, "Back to the repair", dark: false)
#tag(210, "Next problem", dark: false)

#foot(236)

#mast("Answer  /  09", "Keep zero and reject bad input", 237)
#listing("import std/[strutils, options]\nproc amount(s: string): Option[int] =\n  try:\n    let n = parseInt(s)\n    if n >= 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: true)
#text("The exception handler and the negative branch converge on absence. Zero takes the successful return path.")

#bar("Why the near miss fails")
#listing("  try:\n    let n = parseInt(s)\n    if n > 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: false)
#text("A strict positive check discards a legitimate zero along with invalid values.")

#listing("amount(\"0\")", dark: false)
#output("none(int)", label: "Case 2 · Got")
#output("some(0)", label: "Need")
#tag(210, "Back to the problem", dark: false)
#tag(307, "Back to the repair", dark: false)
#tag(211, "Next problem", dark: false)

#foot(237)

#mast("Answer  /  10", "Make a separate counter", 238)
#listing("type Counter = ref object\n  n: int\nproc clone(c: Counter): Counter =\n  Counter(n: c.n)", dark: true)
#text("Construct a fresh object and initialize the integer from the source. The mutation probe distinguishes independent identity from matching contents.")

#bar("Why the near miss fails")
#listing("  c", dark: false)
#text("Returning the reference passes all three initial value tests. The final write exposes that both names reach the same object.")

#listing("afterChange()", dark: false)
#output("1", label: "Case 4 · Got")
#output("0", label: "Need")
#tag(211, "Back to the problem", dark: false)
#tag(308, "Back to the repair", dark: false)
#tag(212, "Next problem", dark: false)

#foot(238)

#mast("Answer  /  11", "Service the oldest request", 239)
#listing("import std/deques\nproc serve(xs: seq[int]): seq[int] =\n  var q = xs.toDeque\n  while q.len > 0 and result.len < 2:\n    result.add q.popFirst()", dark: true)
#text("Check both available input and remaining service capacity. Removing at the head implements arrival order.")

#bar("Why the near miss fails")
#listing("  var q = xs.toDeque\n  while q.len > 0 and result.len < 2:\n    result.add q.popLast()", dark: false)
#text("Removing at the tail makes the newest request run first. An empty or single-item queue cannot expose the difference.")

#listing("serve(@[5, 7])", dark: false)
#output("@[7, 5]", label: "Case 3 · Got")
#output("@[5, 7]", label: "Need")
#listing("serve(@[5, 7, 9])", dark: false)
#output("@[9, 7]", label: "Case 4 · Got")
#output("@[5, 7]", label: "Need")
#tag(212, "Back to the problem", dark: false)
#tag(309, "Back to the repair", dark: false)
#tag(213, "Next problem", dark: false)

#foot(239)

#mast("Answer  /  12", "Remember a running total", 240)
#listing("proc balance(start: int): proc(n: int): int =\n  var total = start\n  result = proc(n: int): int =\n    total += n\n    total", dark: true)
#text("Allocate one variable per factory call and capture it in the returned procedure. Both calls in the final check reach that same variable.")

#bar("Why the near miss fails")
#listing("  result = proc(n: int): int = start + n", dark: false)
#text("Using the starting balance for every call ignores previous transactions. A single call cannot expose the missing state.")

#listing("twoCalls()", dark: false)
#output("4", label: "Case 4 · Got")
#output("6", label: "Need")
#tag(213, "Back to the problem", dark: false)
#tag(310, "Back to the repair", dark: false)
#tag(214, "Next problem", dark: false)

#foot(240)

#mast("Answer  /  13", "Return a generic endpoint", 241)
#listing("func lastOr[T](xs: openArray[T];\n               fallback: T): T =\n  if xs.len == 0: fallback else: xs[^1]", dark: true)
#text("Share one type across the input elements, fallback and result. Index from the end only on the nonempty path.")

#bar("Why the near miss fails")
#listing("  if xs.len == 0: fallback else: xs[0]", dark: false)
#text("Returning slot zero works on a singleton but changes the endpoint for longer inputs of either type.")

#listing("lastOr([3, 5], 8)", dark: false)
#output("3", label: "Case 3 · Got")
#output("5", label: "Need")
#listing("lastOr([\"a\", \"b\"], \"?\")", dark: false)
#output("\"a\"", label: "Case 4 · Got")
#output("\"b\"", label: "Need")
#tag(214, "Back to the problem", dark: false)
#tag(311, "Back to the repair", dark: false)
#tag(215, "Next problem", dark: false)

#foot(241)

#mast("Answer  /  14", "Evaluate a supplied call once", 242)
#listing("var calls = 0\nproc tick(): int =\n  inc calls\n  calls\ntemplate doubled(x: int): int =\n  block:\n    let v = x\n    v + v", dark: true)
#text("Store the expansion in a hygienic local. The last two checks run in order and measure both the value and the number of calls.")

#bar("Why the near miss fails")
#listing("  x + x", dark: false)
#text("Substituting twice invokes the counter twice. Literals alone would make this version look correct.")

#listing("doubled(tick())", dark: false)
#output("3", label: "Case 3 · Got")
#output("2", label: "Need")
#listing("calls", dark: false)
#output("2", label: "Case 4 · Got")
#output("1", label: "Need")
#tag(215, "Back to the problem", dark: false)
#tag(312, "Back to the repair", dark: false)
#tag(216, "Next problem", dark: false)

#foot(242)

#mast("Answer  /  15", "Test both ends of a range", 243)
#listing("func rating*(n: int): int =\n  clamp(n, 1, 5)", dark: true)
#text("Clamping enforces both bounds. Check a point just outside each end as well as both inclusive endpoints.")

#bar("Why the near miss fails")
#listing("  min(n, 5)", dark: false)
#text("An upper cap satisfies three of these tests but still permits values below one.")

#listing("rating(0)", dark: false)
#output("0", label: "Case 1 · Got")
#output("1", label: "Need")
#tag(216, "Back to the problem", dark: false)
#tag(313, "Back to the repair", dark: false)
#tag(217, "Next problem", dark: false)

#foot(243)

#mast("Answer  /  16", "Count blank records too", 244)
#listing("import std/streams\nproc rows(text: string): int =\n  let s = newStringStream(text)\n  defer: s.close()\n  var line: string\n  while s.readLine(line): inc result", dark: true)
#text("Use the success flag of the read operation. It distinguishes an empty record from exhaustion.")

#bar("Why the near miss fails")
#listing("  let s = newStringStream(text)\n  defer: s.close()\n  var line: string\n  while s.readLine(line):\n    if line.len > 0: inc result", dark: false)
#text("Checking the content instead discards the middle record in the final input.")

#listing("rows(\"a\\n\\nb\")", dark: false)
#output("2", label: "Case 4 · Got")
#output("3", label: "Need")
#tag(217, "Back to the problem", dark: false)
#tag(314, "Back to the repair", dark: false)
#tag(218, "Next problem", dark: false)

#foot(244)

#mast("Answer  /  17", "Enforce a fractional deadline", 245)
#listing("import std/times\nfunc expired(d: Duration): bool =\n  d >= initDuration(milliseconds = 1500)", dark: true)
#text("Compare durations in their native representation so the fractional second remains part of the boundary.")

#bar("Why the near miss fails")
#listing("  d.inSeconds >= 1", dark: false)
#text("Rounding the threshold down to one second makes the timer expire too early.")

#listing("expired(initDuration(milliseconds = 1499))", dark: false)
#output("true", label: "Case 2 · Got")
#output("false", label: "Need")
#tag(218, "Back to the problem", dark: false)
#tag(315, "Back to the repair", dark: false)
#tag(219, "Next problem", dark: false)

#foot(245)

#mast("Answer  /  18", "Preserve request order", 246)
#listing("import std/asyncdispatch\nproc fetch(n: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return n\nproc pair(a, b: int): Future[seq[int]] =\n  let first = fetch(a)\n  let second = fetch(b)\n  all(first, second)", dark: true)
#text("The procedure can return the combined future directly. Only the test harness waits synchronously.")

#bar("Why the near miss fails")
#listing("  let first = fetch(a)\n  let second = fetch(b)\n  all(second, first)", dark: false)
#text("Starting in the intended order is insufficient if the futures are then passed to ")#word("all")#text(" in reverse order. Equal values hide this bug.")

#listing("waitFor(pair(1, 9))", dark: false)
#output("@[9, 1]", label: "Case 2 · Got")
#output("@[1, 9]", label: "Need")
#listing("waitFor(pair(8, 2))", dark: false)
#output("@[2, 8]", label: "Case 3 · Got")
#output("@[8, 2]", label: "Need")
#listing("waitFor(pair(0, -1))", dark: false)
#output("@[-1, 0]", label: "Case 4 · Got")
#output("@[0, -1]", label: "Need")
#tag(219, "Back to the problem", dark: false)
#tag(316, "Back to the repair", dark: false)
#tag(220, "Next problem", dark: false)

#foot(246)

#mast("Answer  /  19", "Add two byte counts", 247)
#listing("func combined(a, b: uint8): int =\n  int(a) + int(b)", dark: true)
#text("The operands are integers by the time addition runs. Even the largest pair fits this wider type.")

#bar("Why the near miss fails")
#listing("  int(a + b)", dark: false)
#text("A cast after byte addition observes only the wrapped value. Testing 255 and 256 as adjacent totals catches this error.")

#listing("combined(255, 1)", dark: false)
#output("0", label: "Case 3 · Got")
#output("256", label: "Need")
#listing("combined(255, 255)", dark: false)
#output("254", label: "Case 4 · Got")
#output("510", label: "Need")
#tag(220, "Back to the problem", dark: false)
#tag(317, "Back to the repair", dark: false)
#tag(221, "Next problem", dark: false)

#foot(247)

#mast("Answer  /  20", "Refuse unequal column sizes", 248)
#listing("import std/[options, sequtils]\ntype Rows = seq[(int, int)]\nproc pair(a, b: seq[int]):\n    Option[Rows] =\n  if a.len != b.len: return none(Rows)\n  some(zip(a, b))", dark: true)
#text("Validate the two lengths before zipping. Neither side is allowed to lose data, even if a common prefix could be formed.")

#bar("Why the near miss fails")
#listing("  some(zip(a, b))", dark: false)
#text("Wrapping every result in ")#word("some")#text(" silently treats truncated data as complete. The two asymmetric tests expose both directions.")

#listing("pair(@[1], @[])", dark: false)
#output("some(@[])", label: "Case 3 · Got")
#output("none(Rows)", label: "Need")
#listing("pair(@[1], @[2, 3])", dark: false)
#output("some(@[(1, 2)])", label: "Case 4 · Got")
#output("none(Rows)", label: "Need")
#tag(221, "Back to the problem", dark: false)
#tag(318, "Back to the repair", dark: false)
#tag(222, "Next problem", dark: false)

#foot(248)

#mast("Answer  /  21", "Format coordinates consistently", 249)
#listing("type Point = tuple[x, y: int]\nfunc `$`(p: Point): string =\n  $p.x & \",\" & $p.y", dark: true)
#text("Use the named fields rather than numeric positions and format each integer with its built-in operator. The sign is part of each field's spelling.")

#bar("Why the near miss fails")
#listing("  $p.y & \",\" & $p.x", dark: false)
#text("The diagonal points cannot expose a coordinate swap. Use an asymmetric point and an input with a sign to distinguish the orders.")

#listing("$(Point((1, 2)))", dark: false)
#output("\"2,1\"", label: "Case 2 · Got")
#output("\"1,2\"", label: "Need")
#listing("$(Point((-3, 3)))", dark: false)
#output("\"3,-3\"", label: "Case 3 · Got")
#output("\"-3,3\"", label: "Need")
#tag(222, "Back to the problem", dark: false)
#tag(319, "Back to the repair", dark: false)
#tag(223, "Next problem", dark: false)

#foot(249)

#mast("Answer  /  22", "Override just the delay", 250)
#listing("type Policy = object\n  attempts: int = 3\n  delay: int = 20\nfunc retry(n: int): Policy =\n  Policy(delay: max(n, 0))", dark: true)
#text("Name only the delay field in the constructor. Explicit zero is an allowed choice even though the declared default is twenty.")

#bar("Why the near miss fails")
#listing("  if n <= 0: Policy() else: Policy(delay: n)", dark: false)
#text("Falling back to the whole default object also resets the delay. That makes an immediate retry impossible.")

#listing("retry(0).delay", dark: false)
#output("20", label: "Case 3 · Got")
#output("0", label: "Need")
#listing("retry(-1).delay", dark: false)
#output("20", label: "Case 4 · Got")
#output("0", label: "Need")
#tag(223, "Back to the problem", dark: false)
#tag(320, "Back to the repair", dark: false)
#tag(224, "Next problem", dark: false)

#foot(250)

#mast("Answer  /  23", "Collect repeated tags", 251)
#listing("import std/uri\nproc tags(q: string): seq[string] =\n  for key, val in decodeQuery(q):\n    if key == \"tag\": result.add val", dark: true)
#text("The decoder already separates and decodes the components. Accumulate each selected value rather than overwriting the previous one.")

#bar("Why the near miss fails")
#listing("  for key, val in decodeQuery(q):\n    if key == \"tag\": return @[val]", dark: false)
#text("Returning after the first hit makes a multi-valued key behave like a single field. The third case requires both results.")

#listing("tags(\"tag=a&tag=b\")", dark: false)
#output("@[\"a\"]", label: "Case 3 · Got")
#output("@[\"a\", \"b\"]", label: "Need")
#tag(224, "Back to the problem", dark: false)
#tag(321, "Back to the repair", dark: false)
#tag(225, "Next problem", dark: false)

#foot(251)

#mast("Answer  /  24", "Select a report filename", 252)
#listing("import std/[os, strutils]\nfunc csvFile(name: string): bool =\n  splitFile(name).ext.toLowerAscii == \".csv\"", dark: true)
#text("Compare the extension portion after folding its ASCII letters. Earlier dots can belong to the stem.")

#bar("Why the near miss fails")
#listing("  name.toLowerAscii.contains(\".csv\")", dark: false)
#text("A substring test accepts a backup file because the old extension is still present in the middle of the name.")

#listing("csvFile(\"sales.csv.bak\")", dark: false)
#output("true", label: "Case 3 · Got")
#output("false", label: "Need")
#tag(225, "Back to the problem", dark: false)
#tag(322, "Back to the repair", dark: false)
#tag(226, "Next problem", dark: false)

#foot(252)

#mast("Answer  /  25", "Keep a failed transfer atomic", 253)
#listing("type Bins = tuple[left, right: int]\nfunc transfer(b: Bins; n: int): Bins =\n  if n < 0 or n > b.left: return b\n  (b.left - n, b.right + n)", dark: true)
#text("Check both bounds before constructing the new tuple. Returning the original value requires no partial update or undo operation.")

#bar("Why the near miss fails")
#listing("  if n > b.left: return b\n  (b.left - n, b.right + n)", dark: false)
#text("Checking only the available amount allows a negative request to move stock in the opposite direction. The total still balances, so check the individual bins too.")

#listing("transfer((4, 2), -1)", dark: false)
#output("(left: 5, right: 1)", label: "Case 4 · Got")
#output("(4, 2)", label: "Need")
#tag(226, "Back to the problem", dark: false)
#tag(323, "Back to the repair", dark: false)
#tag(227, "Next problem", dark: false)

#foot(253)

#mast("Answer  /  26", "Read up to a quota", 254)
#listing("import std/streams\nproc take(s: Stream; n: int): int =\n  var line: string\n  while result < n and s.readLine(line):\n    inc result", dark: true)
#text("Test the quota first so the short circuit protects the caller's next unread record. A zero quota should not even attempt to read.")

#bar("Why the near miss fails")
#listing("  var line: string\n  while s.readLine(line) and result < n:\n    inc result", dark: false)
#text("The returned count alone would pass all four tests. Putting the read first consumes a record that no loop iteration processes. Inspecting the next record exposes that loss.")

#listing("checkNext(0)", dark: false)
#output("\"0:b\"", label: "Case 1 · Got")
#output("\"0:a\"", label: "Need")
#listing("checkNext(1)", dark: false)
#output("\"1:c\"", label: "Case 2 · Got")
#output("\"1:b\"", label: "Need")
#tag(227, "Back to the problem", dark: false)
#tag(324, "Back to the repair", dark: false)
#tag(228, "Next problem", dark: false)

#foot(254)

#mast("Answer  /  27", "Publish only a complete batch", 255)
#listing("import std/strutils\nproc receipt(rows: seq[string]): string =\n  var left = 10\n  for row in rows:\n    try:\n      let n = parseInt(row)\n      if n < 0 or n > left: return \"rejected\"\n      left -= n\n    except ValueError: return \"rejected\"\n  $left", dark: true)
#text("Only successful exhaustion reaches the final conversion to text. Both conversion failure and a debit outside the allowed range leave through the rejection path.")

#bar("Why the near miss fails")
#listing("  var left = 10\n  for row in rows:\n    try:\n      let n = parseInt(row)\n      if n < 0 or n > left: return \"rejected\"\n      left -= n\n    except ValueError: break\n  $left", dark: false)
#text("Breaking the loop treats malformed input as a normal end of file. The returned balance covers only the prefix, which violates the requirement to validate the entire batch.")

#listing("receipt(@[\"4\", \"?\"])", dark: false)
#output("\"6\"", label: "Case 3 · Got")
#output("\"rejected\"", label: "Need")
#tag(228, "Back to the problem", dark: false)
#tag(325, "Back to the repair", dark: false)
#tag(201, "All problems", dark: false)

#foot(255)

#mast("Read syntax  /  01", "Bind values and branch", 256)
#tag(11, "Keep a starting balance", dark: true)
#listing("let opening = stock", dark: false)
#text("This binds the current integer, 18. Later writes to ")#word("stock")#text(" cannot change that snapshot.")

#tag(12, "Choose a value lazily", dark: true)
#listing("let batches =", dark: false)
#text("The indented ")#word("if")#text(" supplies one value per iteration. Both branches return integers; a value-producing ")#word("if")#text(" needs a fallback.")

#tag(13, "Classify a status code", dark: true)
#listing("of 200..299: \"store\"", dark: false)
#text("Both endpoints belong to this interval. Each label covers distinct values and the selected branch ends without a ")#word("break")#text(".")

#tag(14, "Stop at a sentinel", dark: true)
#listing("for i, x in readings:", dark: false)
#text("The two names request index and item via ")#word("pairs")#text(". This array starts at index zero. ")#word("for x in readings")#text(" would use ")#word("items")#text(" instead.")

#tag(15, "Walk up to a boundary", dark: true)
#listing("i < line.len and line[i] != ':'", dark: false)
#word("and")#text(" checks the left operand first. At the end it skips the index operation, which would otherwise be out of bounds.")

#tag(16, "Split seconds into parts", dark: true)
#listing("seconds div 60", dark: false)
#text("Integer division discards the fractional part toward zero. Use ")#word("/")#text(" for a floating-point quotient.")


#foot(256)

#mast("Read syntax  /  02", "Design a procedure", 257)
#tag(17, "Name an optional argument", dark: true)
#listing("unit = \"pc\"", dark: false)
#text("The default gives ")#word("unit")#text(" a string type. Naming this parameter at the call lets us skip ")#word("n")#text(" without repeating its default.")

#tag(18, "Return two named results", dark: true)
#listing("tuple[", dark: false)
#text("The return type names two integer fields. A caller keeping the tuple as ")#word("let span = splitTime(93)")#text(" can read ")#word("span.secs")#text(" directly.")

#tag(19, "Update only on success", dark: true)
#listing("left: var int", dark: false)
#word("left")#text(" names the caller's writable storage. A literal or a ")#word("let")#text(" binding cannot supply this parameter.")

#tag(20, "Read arrays and sequences", dark: true)
#listing("xs: openArray[int]", dark: false)
#text("This parameter accepts arrays and sequences of integers. Inside the function the first element has index zero regardless of the original bounds.")

#tag(21, "Pick an overload by type", dark: true)
#listing("func tag(id: int): string =", dark: false)
#word("func")#text(" is shorthand for a procedure with the ")#word("noSideEffect")#text(" restriction. It can still build a result using mutable local variables.")

#tag(22, "Accept a list of arguments", dark: true)
#listing("varargs[string, `$`]", dark: false)
#text("Extra arguments are gathered for the call. The second parameter names the conversion to apply to arguments such as the integer 14. Backticks let an operator act as a name.")


#foot(257)

#mast("Read syntax  /  03", "Model records and states", 258)
#tag(23, "Copy a value object", dark: true)
#listing("Ticket(title: \"Map\")", dark: false)
#text("The constructor names the field being set. With no explicit initializer for ")#word("votes")#text(", its integer default is zero.")

#tag(24, "Index by a meaningful name", dark: true)
#listing("array[Size, int]", dark: false)
#text("The index type fixes the array's bounds. A dense three-member enum supplies exactly three positions in declaration order.")

#tag(25, "Combine small sets of flags", dark: true)
#listing("mine.incl edit", dark: false)
#text("A built-in set records each member once. Adding an existing member has no further effect. ")#word("excl")#text(" clears that membership.")

#tag(26, "Keep units distinct", dark: true)
#listing("distinct int", dark: false)
#text("The representation comes from ")#word("int")#text(" but an ordinary integer is not automatically an amount of money. A type alias alone would preserve interchangeability.")

#tag(27, "Attach data to each case", dark: true)
#listing("case kind: Kind", dark: false)
#text("The discriminator selects the available fields. A successful zero and a failed lookup have different shapes.")

#tag(28, "Validate a bounded integer", dark: true)
#listing("range[0..100]", dark: false)
#text("The endpoints 0 and 100 both belong to the type. Use ")#word("low")#text(" and ")#word("high")#text(" to query the bounds instead of repeating them in the guard.")


#foot(258)

#mast("Read syntax  /  04", "Edit a sequence", 259)
#tag(29, "Reserve room or create slots", dark: true)
#listing("newSeqOfCap[int](4)", dark: false)
#text("Ask for storage for four integers without adding any. An indexed assignment to slot zero would be premature.")

#tag(30, "Cut a middle section", dark: true)
#listing("row[1 .. ^2]", dark: false)
#text("Start at index 1. Count two positions back from the end for the inclusive upper bound. ")#word("^1")#text(" is the last element.")

#tag(31, "Remove a slot", dark: true)
#listing("jobs.delete(1)", dark: false)
#text("Remove the element at index 1. Later values move left to preserve their order. Removing near the front of a long sequence can be expensive.")

#tag(32, "Write through the loop variable", dark: true)
#listing("scores.mitems", dark: false)
#text("Each iteration supplies a writable element of ")#word("scores")#text(". Plain ")#word("items")#text(" provides no such write access.")

#tag(33, "Copy a sequence of strings", dark: true)
#listing("var draft = names", dark: false)
#text("A sequence assignment has value semantics in Nim 2.4. The original is used again below, so its observable contents must survive.")

#tag(34, "Reuse a working buffer", dark: true)
#listing("row.setLen(1)", dark: false)
#text("Keep the first element. Truncation removes the suffix from the logical sequence. Do not use an old index into that suffix.")


#foot(259)

#mast("Read syntax  /  05", "Look up and group data", 260)
#tag(35, "Separate absence from zero", dark: true)
#listing("{\"tea\": 0}.toTable", dark: false)
#text("The colon pairs a key with a value. ")#word("toTable")#text(" builds a hash table from these pairs.")

#tag(36, "Append to a bucket", dark: true)
#listing("initTable[char, seq[int]]()", dark: false)
#text("Declare the key and value types even though no entries exist yet. A key will own a growable sequence of numbers.")

#tag(37, "Count repeated words", dark: true)
#listing("toCountTable", dark: false)
#text("Each occurrence contributes one count. The initial counts are 2 for a and 1 for b.")

#tag(38, "Preserve insertion order", dark: true)
#listing("prices[\"tea\"] = 5", dark: false)
#text("Assignment to an existing key replaces its value without moving it to the end.")

#tag(39, "Keep the first occurrence", dark: true)
#listing("seen.containsOrIncl(tag)", dark: false)
#text("This returns whether the tag was already present. If absent, the same operation inserts it.")

#tag(40, "Remove and retrieve a key", dark: true)
#listing("var job: string", dark: false)
#text("Allocate a writable destination for the value. Read it in the success branch where the lookup has populated it.")


#foot(260)

#mast("Read syntax  /  06", "Transform and order data", 261)
#tag(41, "Project each item", dark: true)
#listing("words.mapIt(it.len)", dark: false)
#text("The template supplies ")#word("it")#text(" as the current string. The expression produces one integer for each input, in order.")

#tag(42, "Keep matching elements", dark: true)
#listing("scores.filterIt(it >= 5)", dark: false)
#text("Collect a separate sequence in the same order. Both occurrences of the boundary value survive.")

#tag(43, "Start a running total", dark: true)
#listing("foldl(a - b, 20)", dark: false)
#text("Start the accumulator ")#word("a")#text(" at 20. Each next cost becomes ")#word("b")#text(". Evaluate from the left: ")#word("((20 - 4) - 7) - 2")#text(".")

#tag(44, "Break ties in a ranking", dark: true)
#listing("cmp(b.pts, a.pts)", dark: false)
#text("Reverse the operands to put high scores first. ")#word("cmp")#text(" returns a comparison sign without subtracting scores and risking overflow.")

#tag(45, "Locate a sorted interval", dark: true)
#listing("xs.lowerBound(key)", dark: false)
#text("Find the first position whose value is at least the key. An insertion position can equal the length; check before indexing.")

#tag(46, "Ask whether any item fails", dark: true)
#listing("sizes.anyIt(it == 0)", dark: false)
#text("Stop as soon as a zero is found. No sequence of intermediate booleans is needed.")


#foot(261)

#mast("Read syntax  /  07", "Work with text", 262)
#tag(47, "Split only once", dark: true)
#listing("maxsplit = 1", dark: false)
#text("Limit the number of cuts, not the number of fields. The second equals sign belongs to the value.")

#tag(48, "Locate the final delimiter", dark: true)
#listing("key.rfind('.')", dark: false)
#text("Return the byte index of the last matching character. A negative result denotes a miss, not a usable index.")

#tag(49, "Normalize a label", dark: true)
#listing("raw.toLowerAscii", dark: false)
#text("Only ASCII letters change case. The call returns a string; ")#word("raw")#text(" retains its original spelling.")

#tag(50, "Format a report row", dark: true)
#listing("{id:04}", dark: false)
#text("Inside a format string the expression precedes the colon. A zero pad and a width of four give two leading zeroes here.")

#tag(51, "Distinguish bytes and runes", dark: true)
#listing("word.runeLen", dark: false)
#text("Count Unicode code points in this UTF-8 text. The final precomposed letter occupies one code point but two bytes.")

#tag(52, "Walk Unicode code points", dark: true)
#listing("validateUtf8(text) == -1", dark: false)
#text("Success is the sentinel minus one. A nonnegative result identifies a problem position for this library check.")


#foot(262)

#mast("Read syntax  /  08", "Parse external input", 263)
#tag(53, "Require a complete integer", dark: true)
#listing("parseInt(field.strip)", dark: false)
#text("Trim the field before asking ")#word("strutils")#text(" to consume it as an integer. The addition happens before conversion back to text.")

#tag(54, "Measure a numeric prefix", dark: true)
#listing("parseInt(field, n)", dark: false)
#text("The ")#word("parseutils")#text(" overload writes through ")#word("n")#text(" and returns how many bytes it consumed. An unrecognized prefix consumes zero.")

#tag(55, "Match an entire shape", dark: true)
#listing("\"$ix$i$.\"", dark: false)
#text("Each ")#word("$i")#text(" consumes an integer, the x is literal and ")#word("$.")#text(" asks for the end of the input. The trailing unit violates the last requirement.")

#tag(56, "Parse a closed vocabulary", dark: true)
#listing("parseEnum[Mode]", dark: false)
#text("The type argument identifies the target enumeration. Parsing turns external text into a value you can use in an exhaustive ")#word("case")#text(".")

#tag(57, "Read a quoted row", dark: true)
#listing("p.open(newStringStream(data), \"demo\")", dark: false)
#text("Supply an in-memory input and a source name for diagnostics. Register cleanup after opening the parser.")

#tag(58, "Inspect a JSON value", dark: true)
#listing("doc{\"qty\"}", dark: false)
#text("The brace accessor returns ")#word("nil")#text(" for a missing path. An explicit JSON null instead has a node with kind ")#word("JNull")#text(".")


#foot(263)

#mast("Read syntax  /  09", "Handle missing data and errors", 264)
#tag(59, "Return a possible index", dark: true)
#listing("return some(i)", dark: false)
#text("A successful search wraps the index. The first slot, zero, remains a perfectly ordinary hit.")

#tag(60, "Transform only a present value", dark: true)
#listing("delay.map(display)", dark: false)
#text("Apply the function to the contained integer only when present. The return type is now ")#word("Option[string]")#text(".")

#tag(61, "Raise a domain error", dark: true)
#listing("object of CatchableError", dark: false)
#text("Give a recoverable failure its own type so a caller can catch this condition without also swallowing unrelated exceptions.")

#tag(62, "Add context and rethrow", dark: true)
#listing("except ValueError:", dark: false)
#text("The inner handler knows the column. It can report that context while leaving the decision about the row to its caller.")

#tag(63, "Clean up on early exit", dark: true)
#listing("defer: echo \"leave\"", dark: false)
#text("Schedule this action when execution reaches the declaration. It runs when the enclosing scope exits, including on an ordinary return.")

#tag(64, "Check a procedure's error contract", dark: true)
#listing("{.raises: [].}", dark: false)
#text("The compiler checks that no tracked exception escapes. Defects are outside this catchable-error contract.")


#foot(264)

#mast("Read syntax  /  10", "Control sharing and lifetime", 265)
#tag(65, "Share an object by identity", dark: true)
#listing("ref object", dark: false)
#text("The constructor produces a managed reference to an object. A default ")#word("Counter")#text(" variable would instead contain ")#word("nil")#text(" until initialized.")

#tag(66, "Find sharing inside a copy", dark: true)
#listing("var saved = notes", dark: false)
#text("The two sequences have independent slots. Each slot initially holds a reference to the same note.")

#tag(67, "Return a writable slot", dark: true)
#listing("): var int", dark: false)
#text("A ")#word("var")#text(" result permits assignment through the call. Here the returned location belongs to the first parameter, which the caller owns.")

#tag(68, "Expose a read-only field", dark: true)
#listing("lent string", dark: false)
#text("The accessor offers read-only access to storage tied to the input. It need not create a new owned string for an immediate read.")

#tag(69, "Hand a buffer to a sink", dark: true)
#listing("s: sink string", dark: false)
#text("The callee can take ownership of a value. Passing an ordinary binding with later uses requires preserving its value, potentially by copying.")

#tag(70, "Observe scope destruction", dark: true)
#listing("proc `=destroy`(m: Mark) =", dark: false)
#text("Define a destruction hook before using the type. The parameter borrows the value being destroyed. This marker contains only an integer.")


#foot(265)

#mast("Read syntax  /  11", "Stream and schedule items", 266)
#tag(71, "Yield values on demand", dark: true)
#listing("yield n", dark: false)
#text("Supply one value to the loop body. If the loop continues, execution proceeds with the multiplication below the yield.")

#tag(72, "Yield positions with values", dark: true)
#listing("1 ..< xs.len", dark: false)
#text("Begin at the second element so ")#word("i - 1")#text(" is always valid. With fewer than two values the loop has no iterations.")

#tag(73, "Resume a saved iterator", dark: true)
#listing("var next = tickets", dark: false)
#text("Keep a stateful iterator instance. Calling that instance advances it to the next yield instead of starting a new traversal.")

#tag(74, "Drain a queue in order", dark: true)
#listing("todo.addLast \"dry\"", dark: false)
#text("Insert at the tail. The first request stays at the front.")

#tag(75, "Stop a nested search", dark: true)
#listing("block search:", dark: false)
#text("A named scope gives both loops a single destination just after the fallback message.")

#tag(76, "Pull the smallest priority", dark: true)
#listing("initHeapQueue[(int, string)]()", dark: false)
#text("The ordering key is a tuple. Compare the integer first, then compare names for equal priorities.")


#foot(266)

#mast("Read syntax  /  12", "Pass behavior to code", 267)
#tag(77, "Accept a predicate", dark: true)
#listing("keep: proc(x: int): bool", dark: false)
#text("The parameter describes a callable with one integer input and a boolean output. The loop owns the traversal policy.")

#tag(78, "Keep state between calls", dark: true)
#listing("result = proc(): int =", dark: false)
#text("Return a procedure value. Its environment holds the captured variable ")#word("n")#text(" beyond the execution of ")#word("counter")#text(".")

#tag(79, "Freeze each loop value", dark: true)
#listing("capture n:", dark: false)
#text("Create a fresh binding for the current value. Each nested procedure closes over its own integer.")

#tag(80, "Pass a trailing code block", dark: true)
#listing("action: proc(i: int)", dark: false)
#text("The action accepts an integer and returns no value. This procedure chooses how many times to invoke it.")

#tag(81, "Write a short transformation", dark: true)
#listing("x => x + tax", dark: false)
#word("std/sugar")#text(" expands the arrow into a procedure. The input sequence supplies the missing parameter type here.")

#tag(82, "Dispatch on runtime type", dark: true)
#listing("{.base.}", dark: false)
#text("Mark the base implementation of a dynamically dispatched method. The derived implementation specializes the receiver.")


#foot(267)

#mast("Read syntax  /  13", "Reuse code across types", 268)
#tag(83, "Tie inputs to one type", dark: true)
#listing("choose[T]", dark: false)
#text("Introduce a type parameter scoped to the definition. The two calls instantiate the same algorithm for different types.")

#tag(84, "Restrict a numeric operation", dark: true)
#listing("T: SomeNumber", dark: false)
#text("Constrain the type parameter to the built-in numeric family. The integer and floating-point calls each keep their own type.")

#tag(85, "Pass a type as an argument", dark: true)
#listing("kind: typedesc[T]", dark: false)
#text("The argument is a type, not an instance. Passing ")#word("bool")#text(" tells the compiler which element type to substitute for ")#word("T")#text(".")

#tag(86, "Make a size part of the type", dark: true)
#listing("N: static[int]", dark: false)
#text("Specialize using an integer known at compile time. ")#word("N")#text(" is a value parameter that can appear inside the result type.")

#tag(87, "Require an operation", dark: true)
#listing("concept x", dark: false)
#text("Describe operations that must type-check for a candidate. The concept body is checked during compilation, not run on an element.")

#tag(88, "Specialize a branch", dark: true)
#listing("when T is string:", dark: false)
#text("Test the type while instantiating the routine. Only the selected branch has to type-check for that concrete type.")


#foot(268)

#mast("Read syntax  /  14", "Run code at compile time", 269)
#tag(89, "Precompute a lookup", dark: true)
#listing("const area = square(side)", dark: false)
#text("The compiler evaluates this ordinary function for a constant initializer. The same function can also run with runtime inputs.")

#tag(90, "Evaluate an expression once", dark: true)
#listing("template twice(x: int): int =", dark: false)
#text("A template expands syntax at the call site. A type annotation checks the input but does not make it a previously evaluated procedure argument.")

#tag(91, "Wrap a block of statements", dark: true)
#listing("body: untyped", dark: false)
#text("Accept syntax before ordinary type checking of the argument. The statements are checked in the expanded program.")

#tag(92, "Probe an expression", dark: true)
#listing("when compiles(x.len):", dark: false)
#text("Ask whether the expression type-checks in this context. A failed probe picks the alternative without producing an ordinary compilation error.")

#tag(93, "Inspect a syntax tree", dark: true)
#listing("x.expectKind(nnkInfix)", dark: false)
#text("Require an infix expression at expansion time. Check the shape before relying on the positions of child nodes.")

#tag(94, "Select a build setting", dark: true)
#listing("{.booldefine.}", dark: false)
#text("Supply a boolean constant whose default can be overridden with ")#word("-d:verbose=true")#text(" when compiling.")


#foot(269)

#mast("Read syntax  /  15", "Organize and test modules", 270)
#tag(95, "Export a small API", dark: true)
#listing("tag*", dark: false)
#text("The star exports the procedure from ")#word("labels.nim")#text(". A local helper without a star remains private to the module.")

#tag(96, "Control visible names", dark: true)
#listing("from std/strutils import strip", dark: false)
#text("Bring only ")#word("strip")#text(" into unqualified use from this import. The module also has an integer parser with a different interface.")

#tag(97, "Hide writable fields", dark: true)
#listing("type Meter* = object", dark: false)
#text("Export the type, leaving ")#word("ticks")#text(" private. Code in another module can still declare a default meter with zero ticks.")

#tag(98, "Re-export a dependency", dark: true)
#listing("export options", dark: false)
#text("Make the imported module's public names available to users of ")#word("measurements")#text(". Here that includes the procedures for inspecting options.")

#tag(99, "Check runnable documentation", dark: true)
#listing("## Return twice the input.", dark: false)
#text("Double hash marks documentation attached to the exported declaration. The example is close to the contract it illustrates.")

#tag(100, "Test boundary cases", dark: true)
#listing("for (input, expected) in", dark: false)
#text("The parentheses destructure each tuple value. A two-name loop without those parentheses would instead request index and item.")


#foot(270)

#mast("Read syntax  /  16", "Use files and arguments", 271)
#tag(101, "Read a command line", dark: true)
#listing("initOptParser", dark: false)
#text("Supply an explicit argument sequence for a repeatable run. Use ")#word("initOptParser()")#text(" to read the running program's command line instead.")

#tag(102, "Separate a filename", dark: true)
#listing("\"logs\" / \"app.03.txt\"", dark: false)
#text("This overload joins path components using the platform's conventions. It does not check for a file on disk.")

#tag(103, "Round-trip a temporary file", dark: true)
#listing("createTempFile(\"row\", \".txt\")", dark: false)
#text("Create a fresh file and receive an open handle plus its actual path. A fixed demonstration filename could overwrite existing data.")

#tag(104, "Read lines from a stream", dark: true)
#listing("while s.readLine(line):", dark: false)
#text("The boolean reports whether a line was read. An empty line is still a successful read and must not be mistaken for end of input.")

#tag(105, "Process a file one line at a time", dark: true)
#listing("writeFile(path, data)", dark: false)
#text("Write the fixture into the temporary path, replacing its contents. This convenience operation is inappropriate for an existing file you must preserve.")

#tag(106, "Handle a failed open", dark: true)
#listing("f.open(dir / name, fmRead)", dark: false)
#text("This overload takes a writable file handle and reports success as a boolean. A false result does not distinguish absence from other open failures.")


#foot(271)

#mast("Read syntax  /  17", "Exchange data and measure time", 272)
#tag(107, "Decode a typed record", dark: true)
#listing("%*", dark: false)
#text("Construct a JSON tree with a nested literal syntax. Unlike parsing a string, this starts with Nim expressions and already typed values.")

#tag(108, "Encode nested values", dark: true)
#listing("batch.toJson", dark: false)
#text("Walk the record and build a JSON tree. Its sequence becomes an array. This step returns a node, not serialized bytes.")

#tag(109, "Read a configuration key", dark: true)
#listing("loadConfig(newStringStream(text))", dark: false)
#text("Read section and key syntax from an in-memory source. The same lookup works on a configuration loaded from a path.")

#tag(110, "Represent an instant in UTC", dark: true)
#listing("fromUnix(3600)", dark: false)
#text("Interpret the integer as seconds since the Unix epoch. No local time zone is required to identify the instant.")

#tag(111, "Subtract two instants", dark: true)
#listing("initDuration(", dark: false)
#text("Construct a fixed interval from named units. Adding it to an instant produces another instant.")

#tag(112, "Check an elapsed budget", dark: true)
#listing("getMonoTime()", dark: false)
#text("Capture a point on a monotonic clock. Its origin is not a calendar date, so compare differences from the same clock.")


#foot(272)

#mast("Read syntax  /  18", "Coordinate asynchronous work", 273)
#tag(113, "Wait at the outer boundary", dark: true)
#listing("Future[int]", dark: false)
#text("The call returns a future representing an eventual integer. The async transformation turns a returned integer into completion of that future.")

#tag(114, "Collect two pending results", dark: true)
#listing("let b = fetch(9)", dark: false)
#text("Start the second operation before waiting for the first. Both can be pending at the same time on one dispatcher.")

#tag(115, "Observe an asynchronous failure", dark: true)
#listing("raise newException(ValueError, \"empty\")", dark: false)
#text("Failure after suspension completes the future with an exception instead of an integer.")

#tag(116, "Wait for a worker thread", dark: true)
#listing("Thread[int]", dark: false)
#text("The type argument describes the worker's input, not a return type. This thread procedure receives an integer by value.")

#tag(117, "Count across threads", dark: true)
#listing("count.fetchAdd(1)", dark: false)
#text("Read and increment as one atomic operation. The discarded return value is the previous count. A separate load and store could lose updates.")

#tag(118, "Protect a pair of updates", dark: true)
#listing("withLock gate:", dark: false)
#text("Take the same lock for both writes and release it on leaving the protected block. A concurrent reader of the pair must follow the same protocol.")


#foot(273)

#mast("Read syntax  /  19", "Calculate within bounds", 274)
#tag(119, "Widen before adding", dark: true)
#listing("250'u8", dark: false)
#text("The suffix fixes an unsigned eight-bit type. It represents values from 0 through 255, so 250 fits but the mathematical sum does not.")

#tag(120, "Check a length before adding", dark: true)
#listing("used <= limit", dark: false)
#text("Earlier tests have already established that ")#word("used")#text(" is nonnegative. Only if the limit is at least that large will subtraction run.")

#tag(121, "Round a negative measurement", dark: true)
#listing("int(position)", dark: false)
#text("For this finite in-range value, integer conversion discards the fractional part toward zero.")

#tag(122, "Compare approximate readings", dark: true)
#listing("0.1 + 0.2", dark: false)
#text("These decimal fractions do not have exact finite binary representations. On this target their rounded sum differs slightly from the representation of 0.3.")

#tag(123, "Unpack two bytes explicitly", dark: true)
#listing("uint16(packet[0])", dark: false)
#text("Widen before shifting. The high byte needs eight more positions than its original type provides.")

#tag(124, "Wrap a cursor backwards", dark: true)
#listing("step mod size", dark: false)
#text("A negative dividend can leave a negative remainder. It cannot be used directly as a zero-based array position.")


#foot(274)

#mast("Read syntax  /  20", "Reshape collections", 275)
#tag(125, "Construct while filtering", dark: true)
#listing("let credits = collect:", dark: false)
#text("The macro constructs a collection from the values emitted by the indented body. The bare result expression here selects a sequence.")

#tag(126, "Pair parallel columns", dark: true)
#listing("zip(tags, counts)", dark: false)
#text("The result is a sequence of pairs. It stops at the shorter input, so the final tag has no corresponding row.")

#tag(127, "Initialize independent cells", dark: true)
#listing("newSeqWith(3, Cell())", dark: false)
#text("The initialization expression runs for each element. Three constructor calls produce three independent objects.")

#tag(128, "Reverse a copy or the source", dark: true)
#listing("order.reversed", dark: false)
#text("Return a new sequence in reverse order. The original still starts with 1 before the next statement.")

#tag(129, "Remove runs of repeated values", dark: true)
#listing("isSorted = true", dark: false)
#text("Promise that equal items are already grouped by sorting. The algorithm can compare adjacent values instead of looking through the previous output.")

#tag(130, "Sort by a derived key", dark: true)
#listing("names.sortedByIt(it.len)", dark: false)
#text("Return a sequence ordered by length. The stable sort preserves input order for pear and kiwi, which have equal keys.")


#foot(275)

#mast("Read syntax  /  21", "Define operations on a type", 276)
#tag(131, "Give a value a display spelling", dark: true)
#listing("func `$`(v: Version): string =", dark: false)
#text("Backticks let the dollar operator appear in the declaration's name slot. Its result type is the text representation of a version.")

#tag(132, "Expose indexed reads and writes", dark: true)
#listing("func `[]`(g: Grid; y, x: Axis): int =", dark: false)
#text("A two-index read maps a row and column into one flat slot. A two-by-two grid has a stride of two.")

#tag(133, "Validate a property update", dark: true)
#listing("`percent=`", dark: false)
#text("The trailing equals sign belongs to the setter's name. Reading ")#word("percent")#text(" calls the separate getter.")

#tag(134, "Iterate over a custom range", dark: true)
#listing("iterator items(s: Span): int =", dark: false)
#text("Define the single-value traversal for a span. The range excludes its end, so adjacent windows can share a boundary without repeating it.")

#tag(135, "Support indexed traversal", dark: true)
#listing("iterator pairs(p: Page): (int, string) =", dark: false)
#text("A two-name loop over a page asks for a ")#word("pairs")#text(" iterator. This one supplies a global position as the first component.")

#tag(136, "Define identity for a lookup", dark: true)
#listing("a.id == b.id", dark: false)
#text("This application defines identity by id alone. Different display names do not make two keys distinct.")


#foot(276)

#mast("Read syntax  /  22", "Read unfamiliar declarations", 277)
#tag(137, "Recognize the same identifier", dark: true)
#listing("item_count", dark: false)
#text("This spelling finds ")#word("itemCount")#text(". Nim ignores underscores and differences in ASCII letter case after the first character in ordinary identifier comparisons.")

#tag(138, "Give a local calculation scope", dark: true)
#listing("let due = block:", dark: false)
#text("The block's final expression supplies the value, while its intermediate names stay local to the block.")

#tag(139, "Supply field defaults", dark: true)
#listing("attempts: int = 3", dark: false)
#text("Give a field a default in the type declaration. An object constructor can omit it without getting the usual integer zero.")

#tag(140, "Make a return value optional to use", dark: true)
#listing("{.discardable.}", dark: false)
#text("The procedure returns the new length. This pragma lets a caller use just the mutation without writing an explicit ")#word("discard")#text(".")

#tag(141, "Declare a later procedure", dark: true)
#listing("func odd(n: int): bool", dark: false)
#text("The first line ends without an equals sign or body. It makes the signature available before the implementation below.")

#tag(142, "Visit unlike fields", dark: true)
#listing("fieldPairs(r)", dark: false)
#text("The compiler expands a traversal over fields. Each expansion can have a different type for ")#word("value")#text("; no heterogeneous sequence is needed.")


#foot(277)

#mast("Read syntax  /  23", "Build text and URLs", 278)
#tag(143, "Append to one string", dark: true)
#listing("newStringOfCap(32)", dark: false)
#text("Reserve initial space while keeping the length zero. Appending beyond the reservation can still grow the string.")

#tag(144, "Keep a final empty line", dark: true)
#listing("data.splitLines()", dark: false)
#text("In this value context the call returns a sequence. A CRLF pair is one separator and the final newline leaves an empty suffix.")

#tag(145, "Remove only a real suffix", dark: true)
#listing("var name = \"data.log.log\"", dark: false)
#text("The destination must be writable. This API changes its argument instead of returning an independently transformed string.")

#tag(146, "Encode a query value", dark: true)
#listing("\"tea & cake\"", dark: false)
#text("The ampersand belongs to one value. Concatenating it directly into a query could give it the meaning of a field separator.")

#tag(147, "Read repeated query keys", dark: true)
#listing("decodeQuery(query)", dark: false)
#text("Visit decoded name and value pairs. Both occurrences of the same key reach the loop; a single-value table assignment would overwrite one.")

#tag(148, "Separate URL components", dark: true)
#listing("parseUri(base & \"/a?q=7#row\")", dark: false)
#text("Parse a string into components without performing a network request. The path starts at the slash following the authority.")


#foot(278)

#mast("Read syntax  /  24", "Manage a directory of files", 279)
#tag(149, "Normalize a relative path", dark: true)
#listing("normalizedPath(raw)", dark: false)
#text("Simplify path components lexically. In this example the old directory and the following parent traversal cancel each other.")

#tag(150, "List matching files in order", dark: true)
#listing("for k, path in walkDir(dir):", dark: false)
#text("The iterator supplies the kind and the path for each immediate entry. Check the kind before treating an entry as a regular file.")

#tag(151, "Traverse nested directories", dark: true)
#listing("createDir(root / \"sub\")", dark: false)
#text("Create the parent before writing a child file. All names live under this call's fresh temporary root.")

#tag(152, "Copy a file before changing it", dark: true)
#listing("copyFile(src, dst)", dark: false)
#text("Create a separate file at the destination. The source still exists after a successful copy.")

#tag(153, "Append instead of replacing", dark: true)
#listing("open(path, fmAppend)", dark: false)
#text("Open a writer that appends at the end. The existing A remains part of the file.")

#tag(154, "Measure stored bytes", dark: true)
#listing("getFileSize(path)", dark: false)
#text("Read the logical file length in bytes. No file contents need to be loaded to answer that question.")


#foot(279)

#mast("Read syntax  /  25", "Combine operations in a program", 280)
#tag(155, "Tally normalized tags", dark: true)
#listing("counts.inc word.toLowerAscii", dark: false)
#text("Normalize before counting so keys differing only in ASCII case share a bucket. The iterator splits runs of spaces and tabs.")

#tag(156, "Sum a sliding window", dark: true)
#listing("if q.len == width: total -= q.popFirst()", dark: false)
#text("Evict the oldest item before appending a replacement. Removing 3 drops the first full sum from 9 to 6.")

#tag(157, "Import rows with line numbers", dark: true)
#listing("accepted.add parseInt(raw.strip)", dark: false)
#text("Prepare and validate a value before adding it. An exception during conversion prevents the append from running.")

#tag(158, "Rank a grouped report", dark: true)
#listing("totals.mgetOrPut(name, 0) += qty", dark: false)
#text("Update the existing slot or initialize a missing total to zero. The two b entries contribute to the same total.")

#tag(159, "Validate all changes before writing", dark: true)
#listing("var draft = stock", dark: false)
#text("Stage changes in a sequence of integer values. The first subtraction modifies the draft only. The second request exceeds the available amount.")

#tag(160, "Separate parsing from presentation", dark: true)
#listing("proc units*(raw: string): Option[int] =", dark: false)
#text("The public operation owns trimming, conversion and the domain rule. Representation errors and negative values both produce absence.")


#foot(280)

#mast("Read syntax  /  26", "Write a command-line tool", 281)
#tag(161, "Accept exactly one argument", dark: true)
#listing("paramCount() != 1", dark: false)
#text("Count the arguments supplied to the program. The executable itself is not counted. The guard rejects both missing and surplus names.")

#tag(162, "Read a numeric option", dark: true)
#listing("initOptParser()", dark: false)
#text("With no argument list this parser consumes the program's real options. The token ")#word("--limit:4")#text(" supplies a long option with key limit and value 4 as text.")

#tag(163, "Distinguish a blank line from EOF", dark: true)
#listing("stdin.readLine(line)", dark: false)
#text("Ask for one record from the input stream. The boolean tells you whether a record was delivered; the variable receives its text without the line ending.")

#tag(164, "Stream numbered lines", dark: true)
#listing("for line in stdin.lines:", dark: false)
#text("Consume one line at a time. The loop does not need to store earlier lines and accepts the final unterminated line.")

#tag(165, "Keep diagnostics off the data stream", dark: true)
#listing("echo n", dark: false)
#text("Only accepted numbers go to standard output. The next program in a pipeline can parse these lines without recognizing diagnostic text.")

#tag(166, "Stop without an extra read", dark: true)
#listing("left > 0 and stdin.readLine(line)", dark: false)
#text("Check the remaining budget first. Reversing the operands would ask for one more line after the limit was reached, which can block on an open pipe.")


#foot(281)

#mast("Read syntax  /  27", "Validate records from a pipe", 282)
#tag(167, "Split settings at one delimiter", dark: true)
#listing("line.find('=')", dark: false)
#text("Find the first separator once. A negative position means the row has no delimiter. A position of zero means a delimiter exists but there is no key before it.")

#tag(168, "Require a fixed CSV width", dark: true)
#listing("newFileStream(stdin)", dark: false)
#text("Adapt the open standard input file to the stream API used by the CSV parser. The parser owns this stream for the rest of the report. Closing it also closes that input.")

#tag(169, "Enforce a JSON Lines schema", dark: true)
#listing("let doc = parseJson(line)", dark: false)
#text("Decode one complete JSON value per input line. A syntax error takes the handler. Valid JSON still has to satisfy the expected shape.")

#tag(170, "Deduplicate after normalization", dark: true)
#listing("let key = name.toLowerAscii", dark: false)
#text("Compute a lookup spelling separately from the text to print. The comparison ignores ASCII case and surrounding whitespace, while the first display spelling survives.")

#tag(171, "Keep the most recent records", dark: true)
#listing("if recent.len == capacity:", dark: false)
#text("Make room before appending. With a positive capacity the equality test ensures the queue is nonempty before removal.")

#tag(172, "Commit a complete order batch", dark: true)
#listing("if n < 0 or n > left: return 1", dark: false)
#text("Check each request against the running balance. An accepted debit never takes the remaining count below zero. No growing list of requests is required.")


#foot(282)

#mast("A–Z   /   lookup", "$ – batch validation", 283)
#rail(((283, true),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(22, "$", dark: false)
#tag(15, "..<", dark: false)
#tag(81, "=>", dark: false)
#tag(70, "=destroy", dark: false)
#tag(33, "@", dark: false)
#tag(132, "[]", dark: false)
#tag(132, "[]=", dark: false)
#tag(30, "^", dark: false)
#tag(122, "abs", dark: false)
#tag(97, "accessor", dark: false)
#tag(43, "accumulator", dark: false)
#tag(29, "add", dark: false)
#tag(74, "addLast", dark: false)
#tag(72, "adjacent values", dark: false)
#tag(66, "aliasing", dark: false)
#tag(114, "all", dark: false)
#tag(46, "allIt", dark: false)
#tag(15, "and", dark: false)
#tag(80, "anonymous proc", dark: false)
#tag(46, "anyIt", dark: false)
#tag(161, "argument count", dark: false)
#tag(24, "array", dark: false)
#tag(86, "array length", dark: false)
#tag(20, "array slice", dark: false)
#tag(96, "as", dark: false)
#tag(100, "assertions", dark: false)
#tag(113, "async", dark: false)
#tag(115, "async exceptions", dark: false)
#tag(114, "asyncdispatch", dark: false)
#tag(117, "Atomic", dark: false)
#tag(113, "await", dark: false)
#tag(131, "backticks", dark: false)
#tag(30, "backwards index", dark: false)
#tag(82, "base pragma", dark: false)
#tag(157, "batch import", dark: false)
#tag(172, "batch validation", dark: false)

#foot(283)

#mast("A–Z   /   lookup", "binarySearch – comparator", 284)
#rail(((283, false),(284, true),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(45, "binarySearch", dark: false)
#tag(123, "bit mask", dark: false)
#tag(70, "block", dark: false)
#tag(91, "block argument", dark: false)
#tag(138, "block expression", dark: false)
#tag(94, "booldefine", dark: false)
#tag(67, "borrow", dark: false)
#tag(26, "borrow pragma", dark: false)
#tag(166, "bounded input", dark: false)
#tag(171, "bounded queue", dark: false)
#tag(14, "break", dark: false)
#tag(75, "break label", dark: false)
#tag(154, "byte count", dark: false)
#tag(123, "byte order", dark: false)
#tag(77, "callback", dark: false)
#tag(170, "canonical key", dark: false)
#tag(120, "capacity", dark: false)
#tag(78, "capture", dark: false)
#tag(79, "capture", dark: false)
#tag(79, "capture scope", dark: false)
#tag(13, "case", dark: false)
#tag(170, "case folding", dark: false)
#tag(27, "case object", dark: false)
#tag(61, "CatchableError", dark: false)
#tag(121, "ceil", dark: false)
#tag(102, "changeFileExt", dark: false)
#tag(51, "char", dark: false)
#tag(124, "circular index", dark: false)
#tag(133, "clamp", dark: false)
#tag(103, "close", dark: false)
#tag(78, "closure", dark: false)
#tag(73, "closure iterator", dark: false)
#tag(44, "cmp", dark: false)
#tag(125, "collect", dark: false)
#tag(101, "commandLineParams", dark: false)
#tag(44, "comparator", dark: false)

#foot(284)

#mast("A–Z   /   lookup", "compile-time selection – deserialization", 285)
#rail(((283, false),(284, false),(285, true),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(88, "compile-time selection", dark: false)
#tag(92, "compiles", dark: false)
#tag(125, "comprehension", dark: false)
#tag(34, "concatenation", dark: false)
#tag(87, "concept", dark: false)
#tag(11, "const", dark: false)
#tag(89, "const evaluation", dark: false)
#tag(84, "constraint", dark: false)
#tag(23, "construction", dark: false)
#tag(54, "consumed length", dark: false)
#tag(39, "containsOrIncl", dark: false)
#tag(14, "continue", dark: false)
#tag(16, "conversion", dark: false)
#tag(152, "copyFile", dark: false)
#tag(37, "CountTable", dark: false)
#tag(151, "createDir", dark: false)
#tag(103, "createTempFile", dark: false)
#tag(116, "createThread", dark: false)
#tag(144, "CRLF", dark: false)
#tag(168, "CSV columns", dark: false)
#tag(57, "CsvParser", dark: false)
#tag(54, "cursor", dark: false)
#tag(136, "custom key", dark: false)
#tag(92, "declared", dark: false)
#tag(147, "decodeQuery", dark: false)
#tag(129, "deduplicate", dark: false)
#tag(85, "default", dark: false)
#tag(139, "default construction", dark: false)
#tag(17, "default parameters", dark: false)
#tag(63, "defer", dark: false)
#tag(94, "defined", dark: false)
#tag(31, "del", dark: false)
#tag(31, "delete", dark: false)
#tag(74, "Deque", dark: false)
#tag(156, "deque", dark: false)
#tag(107, "deserialization", dark: false)

#foot(285)

#mast("A–Z   /   lookup", "destructors – facade", 286)
#rail(((283, false),(284, false),(285, false),(286, true),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(70, "destructors", dark: false)
#tag(18, "destructuring", dark: false)
#tag(72, "differences", dark: false)
#tag(150, "directory order", dark: false)
#tag(19, "discard", dark: false)
#tag(140, "discard", dark: false)
#tag(140, "discardable", dark: false)
#tag(27, "discriminant", dark: false)
#tag(26, "distinct", dark: false)
#tag(16, "div", dark: false)
#tag(80, "do notation", dark: false)
#tag(89, "doAssert", dark: false)
#tag(100, "doAssert", dark: false)
#tag(99, "doc comment", dark: false)
#tag(99, "doctest", dark: false)
#tag(90, "double evaluation", dark: false)
#tag(129, "duplicates", dark: false)
#tag(111, "Duration", dark: false)
#tag(64, "effects", dark: false)
#tag(12, "elif", dark: false)
#tag(43, "empty input", dark: false)
#tag(146, "encodeQuery", dark: false)
#tag(145, "endsWith", dark: false)
#tag(24, "enum", dark: false)
#tag(56, "enum strings", dark: false)
#tag(135, "enumerate positions", dark: false)
#tag(78, "environment", dark: false)
#tag(163, "EOF", dark: false)
#tag(136, "equality", dark: false)
#tag(62, "except", dark: false)
#tag(62, "exception handlers", dark: false)
#tag(25, "excl", dark: false)
#tag(162, "exit code", dark: false)
#tag(98, "export", dark: false)
#tag(95, "export marker", dark: false)
#tag(98, "facade", dark: false)

#foot(286)

#mast("A–Z   /   lookup", "failed future – generics", 287)
#rail(((283, false),(284, false),(285, false),(286, false),(287, true),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(115, "failed future", dark: false)
#tag(56, "fallback", dark: false)
#tag(117, "fetchAdd", dark: false)
#tag(68, "field access", dark: false)
#tag(139, "field initializer", dark: false)
#tag(142, "field reflection", dark: false)
#tag(142, "fieldPairs", dark: false)
#tag(23, "fields", dark: false)
#tag(106, "File", dark: false)
#tag(154, "file size", dark: false)
#tag(163, "File.readLine", dark: false)
#tag(152, "fileExists", dark: false)
#tag(42, "filterIt", dark: false)
#tag(63, "finally", dark: false)
#tag(48, "find", dark: false)
#tag(73, "finished", dark: false)
#tag(170, "first spelling", dark: false)
#tag(122, "float", dark: false)
#tag(121, "float conversion", dark: false)
#tag(121, "floor", dark: false)
#tag(124, "floorMod", dark: false)
#tag(153, "fmAppend", dark: false)
#tag(106, "fmRead", dark: false)
#tag(50, "fmt", dark: false)
#tag(153, "fmWrite", dark: false)
#tag(43, "foldl", dark: false)
#tag(14, "for", dark: false)
#tag(110, "format", dark: false)
#tag(141, "forward declaration", dark: false)
#tag(148, "fragment", dark: false)
#tag(37, "frequency", dark: false)
#tag(96, "from import", dark: false)
#tag(110, "fromUnix", dark: false)
#tag(21, "func", dark: false)
#tag(113, "Future", dark: false)
#tag(83, "generics", dark: false)

#foot(287)

#mast("A–Z   /   lookup", "get – inline iterator", 288)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, true),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(60, "get", dark: false)
#tag(154, "getFileSize", dark: false)
#tag(58, "getInt", dark: false)
#tag(112, "getMonoTime", dark: false)
#tag(101, "getopt", dark: false)
#tag(35, "getOrDefault", dark: false)
#tag(109, "getSectionValue", dark: false)
#tag(158, "grouped totals", dark: false)
#tag(36, "grouping", dark: false)
#tag(15, "half-open ranges", dark: false)
#tag(134, "half-open span", dark: false)
#tag(136, "hash", dark: false)
#tag(39, "HashSet", dark: false)
#tag(35, "hasKey", dark: false)
#tag(76, "HeapQueue", dark: false)
#tag(142, "heterogeneous fields", dark: false)
#tag(28, "high", dark: false)
#tag(120, "high(int)", dark: false)
#tag(155, "histogram", dark: false)
#tag(148, "hostname", dark: false)
#tag(90, "hygiene", dark: false)
#tag(137, "identifiers", dark: false)
#tag(12, "if expression", dark: false)
#tag(140, "ignored result", dark: false)
#tag(134, "implicit iterator", dark: false)
#tag(95, "import", dark: false)
#tag(128, "in-place reorder", dark: false)
#tag(32, "in-place update", dark: false)
#tag(11, "inc", dark: false)
#tag(25, "incl", dark: false)
#tag(132, "index operator", dark: false)
#tag(83, "inference", dark: false)
#tag(82, "inheritance", dark: false)
#tag(111, "initDuration", dark: false)
#tag(36, "initTable", dark: false)
#tag(71, "inline iterator", dark: false)

#foot(288)

#mast("A–Z   /   lookup", "input boundary – lines", 289)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, true),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(160, "input boundary", dark: false)
#tag(166, "input limit", dark: false)
#tag(111, "inSeconds", dark: false)
#tag(119, "int64", dark: false)
#tag(16, "integer division", dark: false)
#tag(50, "interpolation", dark: false)
#tag(106, "IOError", dark: false)
#tag(87, "is", dark: false)
#tag(95, "isMainModule", dark: false)
#tag(60, "isSome", dark: false)
#tag(41, "it", dark: false)
#tag(134, "items", dark: false)
#tag(71, "iterator", dark: false)
#tag(169, "JInt", dark: false)
#tag(22, "join", dark: false)
#tag(149, "joinPath", dark: false)
#tag(116, "joinThread", dark: false)
#tag(169, "JSON Lines", dark: false)
#tag(108, "JSON path", dark: false)
#tag(58, "JsonNode", dark: false)
#tag(169, "JsonParsingError", dark: false)
#tag(107, "jsonTo", dark: false)
#tag(42, "keepItIf", dark: false)
#tag(40, "key removal", dark: false)
#tag(167, "key validation", dark: false)
#tag(38, "keys", dark: false)
#tag(81, "lambda", dark: false)
#tag(69, "last use", dark: false)
#tag(34, "len", dark: false)
#tag(68, "lent", dark: false)
#tag(11, "let", dark: false)
#tag(157, "line diagnostics", dark: false)
#tag(144, "line endings", dark: false)
#tag(105, "line iterator", dark: false)
#tag(164, "line numbers", dark: false)
#tag(105, "lines", dark: false)

#foot(289)

#mast("A–Z   /   lookup", "literal suffix – newSeqWith", 290)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, true),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(119, "literal suffix", dark: false)
#tag(145, "literal suffix", dark: false)
#tag(109, "loadConfig", dark: false)
#tag(118, "Lock", dark: false)
#tag(162, "long option", dark: false)
#tag(28, "low", dark: false)
#tag(45, "lowerBound", dark: false)
#tag(67, "lvalue", dark: false)
#tag(93, "macro", dark: false)
#tag(81, "map", dark: false)
#tag(41, "mapIt", dark: false)
#tag(47, "maxsplit", dark: false)
#tag(25, "membership", dark: false)
#tag(82, "method", dark: false)
#tag(36, "mgetOrPut", dark: false)
#tag(32, "mitems", dark: false)
#tag(16, "mod", dark: false)
#tag(97, "module boundary", dark: false)
#tag(160, "module design", dark: false)
#tag(98, "module import", dark: false)
#tag(112, "MonoTime", dark: false)
#tag(69, "move", dark: false)
#tag(152, "moveFile", dark: false)
#tag(32, "mpairs", dark: false)
#tag(141, "mutual recursion", dark: false)
#tag(17, "named arguments", dark: false)
#tag(75, "named block", dark: false)
#tag(28, "narrowing", dark: false)
#tag(75, "nested loops", dark: false)
#tag(66, "nested references", dark: false)
#tag(127, "nested sequence", dark: false)
#tag(61, "newException", dark: false)
#tag(168, "newFileStream", dark: false)
#tag(29, "newSeq", dark: false)
#tag(29, "newSeqOfCap", dark: false)
#tag(127, "newSeqWith", dark: false)

#foot(290)

#mast("A–Z   /   lookup", "newStringOfCap – parseopt", 291)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, true),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(143, "newStringOfCap", dark: false)
#tag(104, "newStringStream", dark: false)
#tag(65, "nil", dark: false)
#tag(93, "NimNode", dark: false)
#tag(93, "nnkInfix", dark: false)
#tag(59, "none", dark: false)
#tag(155, "normalization", dark: false)
#tag(149, "normalizedPath", dark: false)
#tag(21, "noSideEffect", dark: false)
#tag(23, "object", dark: false)
#tag(139, "object defaults", dark: false)
#tag(13, "of", dark: false)
#tag(106, "open", dark: false)
#tag(20, "openArray", dark: false)
#tag(131, "operator $", dark: false)
#tag(59, "Option", dark: false)
#tag(162, "option value", dark: false)
#tag(60, "Option.map", dark: false)
#tag(160, "optional result", dark: false)
#tag(65, "ORC", dark: false)
#tag(24, "ord", dark: false)
#tag(38, "OrderedTable", dark: false)
#tag(120, "overflow guard", dark: false)
#tag(21, "overloads", dark: false)
#tag(50, "padding", dark: false)
#tag(14, "pairs", dark: false)
#tag(135, "pairs iterator", dark: false)
#tag(126, "parallel arrays", dark: false)
#tag(161, "paramCount", dark: false)
#tag(161, "paramStr", dark: false)
#tag(149, "parentDir", dark: false)
#tag(157, "parse failure", dark: false)
#tag(56, "parseEnum", dark: false)
#tag(53, "parseInt", dark: false)
#tag(58, "parseJson", dark: false)
#tag(101, "parseopt", dark: false)

#foot(291)

#mast("A–Z   /   lookup", "parseUri – replace", 292)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, true),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(148, "parseUri", dark: false)
#tag(165, "partial output", dark: false)
#tag(102, "paths", dark: false)
#tag(55, "pattern end", dark: false)
#tag(150, "pcFile", dark: false)
#tag(146, "percent encoding", dark: false)
#tag(31, "pop", dark: false)
#tag(74, "popFirst", dark: false)
#tag(171, "popFirst", dark: false)
#tag(94, "pragmas", dark: false)
#tag(77, "predicate", dark: false)
#tag(42, "predicates", dark: false)
#tag(97, "private fields", dark: false)
#tag(17, "proc", dark: false)
#tag(77, "proc type", dark: false)
#tag(133, "property setter", dark: false)
#tag(76, "push", dark: false)
#tag(96, "qualified call", dark: false)
#tag(165, "quit", dark: false)
#tag(61, "raise", dark: false)
#tag(64, "raises list", dark: false)
#tag(64, "raises pragma", dark: false)
#tag(28, "range", dark: false)
#tag(13, "ranges", dark: false)
#tag(68, "read-only borrow", dark: false)
#tag(103, "readFile", dark: false)
#tag(104, "readLine", dark: false)
#tag(57, "readRow", dark: false)
#tag(168, "readRow width", dark: false)
#tag(151, "recursion", dark: false)
#tag(65, "ref object", dark: false)
#tag(124, "remainder", dark: false)
#tag(145, "removeSuffix", dark: false)
#tag(127, "repeat", dark: false)
#tag(147, "repeated keys", dark: false)
#tag(49, "replace", dark: false)

#foot(292)

#mast("A–Z   /   lookup", "result – sort", 293)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, true),(294, false),))
#rail(((295, false),(296, false),(297, false),))
#tag(18, "result", dark: false)
#tag(73, "resume", dark: false)
#tag(62, "rethrow", dark: false)
#tag(19, "return", dark: false)
#tag(128, "reverse", dark: false)
#tag(128, "reversed", dark: false)
#tag(48, "rfind", dark: false)
#tag(159, "rollback", dark: false)
#tag(156, "rolling sum", dark: false)
#tag(82, "RootObj", dark: false)
#tag(52, "Rune", dark: false)
#tag(51, "runeLen", dark: false)
#tag(52, "runes", dark: false)
#tag(99, "runnableExamples", dark: false)
#tag(55, "scanf", dark: false)
#tag(114, "scheduling", dark: false)
#tag(63, "scope exit", dark: false)
#tag(29, "seq", dark: false)
#tag(33, "sequence assignment", dark: false)
#tag(108, "serialization", dark: false)
#tag(25, "set", dark: false)
#tag(34, "setLen", dark: false)
#tag(133, "setter syntax", dark: false)
#tag(167, "settings", dark: false)
#tag(138, "shadowing", dark: false)
#tag(66, "shallow copy", dark: false)
#tag(123, "shl", dark: false)
#tag(12, "short circuit", dark: false)
#tag(166, "short circuit", dark: false)
#tag(46, "short-circuiting", dark: false)
#tag(123, "shr", dark: false)
#tag(69, "sink", dark: false)
#tag(30, "slices", dark: false)
#tag(59, "some", dark: false)
#tag(84, "SomeNumber", dark: false)
#tag(44, "sort", dark: false)

#foot(293)

#mast("A–Z   /   lookup", "sort key – std/strscans", 294)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, true),))
#rail(((295, false),(296, false),(297, false),))
#tag(130, "sort key", dark: false)
#tag(130, "sorted", dark: false)
#tag(129, "sorted input", dark: false)
#tag(158, "sorted keys", dark: false)
#tag(130, "sortedByIt", dark: false)
#tag(47, "split", dark: false)
#tag(167, "split position", dark: false)
#tag(102, "splitFile", dark: false)
#tag(144, "splitLines", dark: false)
#tag(158, "stable report", dark: false)
#tag(172, "staged output", dark: false)
#tag(159, "staged update", dark: false)
#tag(49, "startsWith", dark: false)
#tag(89, "static block", dark: false)
#tag(86, "static[int]", dark: false)
#tag(44, "std/algorithm", dark: false)
#tag(117, "std/atomics", dark: false)
#tag(74, "std/deques", dark: false)
#tag(136, "std/hashes", dark: false)
#tag(76, "std/heapqueue", dark: false)
#tag(58, "std/json", dark: false)
#tag(107, "std/jsonutils", dark: false)
#tag(118, "std/locks", dark: false)
#tag(93, "std/macros", dark: false)
#tag(121, "std/math", dark: false)
#tag(112, "std/monotimes", dark: false)
#tag(59, "std/options", dark: false)
#tag(102, "std/os", dark: false)
#tag(109, "std/parsecfg", dark: false)
#tag(57, "std/parsecsv", dark: false)
#tag(54, "std/parseutils", dark: false)
#tag(41, "std/sequtils", dark: false)
#tag(39, "std/sets", dark: false)
#tag(104, "std/streams", dark: false)
#tag(50, "std/strformat", dark: false)
#tag(55, "std/strscans", dark: false)

#foot(294)

#mast("A–Z   /   lookup", "std/strutils – type class", 295)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, true),(296, false),(297, false),))
#tag(47, "std/strutils", dark: false)
#tag(79, "std/sugar", dark: false)
#tag(125, "std/sugar", dark: false)
#tag(35, "std/tables", dark: false)
#tag(110, "std/times", dark: false)
#tag(146, "std/uri", dark: false)
#tag(165, "stderr", dark: false)
#tag(163, "stdin", dark: false)
#tag(164, "stdin.lines", dark: false)
#tag(164, "stdout", dark: false)
#tag(172, "stream transaction", dark: false)
#tag(51, "string", dark: false)
#tag(143, "string builder", dark: false)
#tag(143, "string.add", dark: false)
#tag(131, "stringification", dark: false)
#tag(47, "strip", dark: false)
#tag(87, "structural constraint", dark: false)
#tag(137, "style insensitivity", dark: false)
#tag(48, "substr", dark: false)
#tag(35, "Table", dark: false)
#tag(40, "Table.pop", dark: false)
#tag(171, "tail buffer", dark: false)
#tag(40, "take", dark: false)
#tag(90, "template", dark: false)
#tag(100, "test table", dark: false)
#tag(116, "Thread", dark: false)
#tag(37, "toCountTable", dark: false)
#tag(108, "toJson", dark: false)
#tag(122, "tolerance", dark: false)
#tag(49, "toLowerAscii", dark: false)
#tag(20, "toOpenArray", dark: false)
#tag(52, "toUTF8", dark: false)
#tag(53, "try expression", dark: false)
#tag(18, "tuple", dark: false)
#tag(72, "tuple iterator", dark: false)
#tag(84, "type class", dark: false)

#foot(295)

#mast("A–Z   /   lookup", "type conversions – writeFile", 296)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, true),(297, false),))
#tag(26, "type conversions", dark: false)
#tag(83, "type parameter", dark: false)
#tag(88, "type test", dark: false)
#tag(85, "typedesc", dark: false)
#tag(85, "typeof", dark: false)
#tag(17, "UFCS", dark: false)
#tag(119, "uint8", dark: false)
#tag(137, "underscores", dark: false)
#tag(91, "untyped", dark: false)
#tag(126, "unzip", dark: false)
#tag(45, "upperBound", dark: false)
#tag(147, "URL decoding", dark: false)
#tag(110, "utc", dark: false)
#tag(51, "UTF-8", dark: false)
#tag(52, "validateUtf8", dark: false)
#tag(159, "validation", dark: false)
#tag(33, "value semantics", dark: false)
#tag(53, "ValueError", dark: false)
#tag(38, "values", dark: false)
#tag(11, "var", dark: false)
#tag(19, "var parameter", dark: false)
#tag(67, "var return", dark: false)
#tag(22, "varargs", dark: false)
#tag(27, "variant", dark: false)
#tag(113, "waitFor", dark: false)
#tag(150, "walkDir", dark: false)
#tag(151, "walkDirRec", dark: false)
#tag(88, "when", dark: false)
#tag(92, "when compiles", dark: false)
#tag(15, "while", dark: false)
#tag(156, "window", dark: false)
#tag(118, "withLock", dark: false)
#tag(155, "word count", dark: false)
#tag(119, "wrapping", dark: false)
#tag(153, "write", dark: false)
#tag(105, "writeFile", dark: false)

#foot(296)

#mast("A–Z   /   lookup", "writeLine – zip", 297)
#rail(((283, false),(284, false),(285, false),(286, false),(287, false),(288, false),))
#rail(((289, false),(290, false),(291, false),(292, false),(293, false),(294, false),))
#rail(((295, false),(296, false),(297, true),))
#tag(103, "writeLine", dark: false)
#tag(71, "yield", dark: false)
#tag(126, "zip", dark: false)

#foot(297)

#mast("Debug", "Find the counterexample", 298)
#text("Each listing compiles but breaks its contract. Predict which calls fail, then run ")#word("nim c -r miss.nim")#text(" in the matching practice folder. Fix the implementation without changing the checks. A passing run prints nothing.")

#tag(299, "01   Count partially filled crates", dark: false)
#tag(300, "02   Sum only valid readings", dark: false)
#tag(301, "03   Require every permission", dark: false)
#tag(302, "04   Drop just the first match", dark: false)
#tag(303, "05   Keep tags in arrival order", dark: false)
#tag(304, "06   Count a sorted run", dark: false)
#tag(305, "07   Take a setting's value", dark: false)
#tag(306, "08   Accept only whole dimensions", dark: false)
#tag(307, "09   Keep zero and reject bad input", dark: false)
#tag(308, "10   Make a separate counter", dark: false)
#tag(309, "11   Service the oldest request", dark: false)
#tag(310, "12   Remember a running total", dark: false)
#tag(311, "13   Return a generic endpoint", dark: false)
#tag(312, "14   Evaluate a supplied call once", dark: false)
#tag(313, "15   Test both ends of a range", dark: false)
#tag(314, "16   Count blank records too", dark: false)
#tag(315, "17   Enforce a fractional deadline", dark: false)
#tag(316, "18   Preserve request order", dark: false)
#tag(317, "19   Add two byte counts", dark: false)
#tag(318, "20   Refuse unequal column sizes", dark: false)
#tag(319, "21   Format coordinates consistently", dark: false)
#tag(320, "22   Override just the delay", dark: false)
#tag(321, "23   Collect repeated tags", dark: false)
#tag(322, "24   Select a report filename", dark: false)
#tag(323, "25   Keep a failed transfer atomic", dark: false)
#tag(324, "26   Read up to a quota", dark: false)
#tag(325, "27   Publish only a complete batch", dark: false)

#foot(298)

#mast("Debug  /  01", "Count partially filled crates", 299)
#listing("func crates(n: int): int =\n  n div 6", dark: true)
#text("Return the crates needed for n items. Each crate holds six. Assume n is nonnegative, including zero.")

#bar("Which cases fail? · run in order")
#listing("crates(0)", dark: false)
#output("0", label: "Need 1")
#listing("crates(1)", dark: false)
#output("1", label: "Need 2")
#listing("crates(6)", dark: false)
#output("1", label: "Need 3")
#listing("crates(7)", dark: false)
#output("2", label: "Need 4")
#text("Run ")#word("nim c -r practice/01/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(229, "Compare results and see a repair", dark: true)
#tag(202, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(299)

#mast("Debug  /  02", "Sum only valid readings", 300)
#listing("func total(xs: openArray[int]): int =\n  for x in xs:\n    if x >= 0: result += x", dark: true)
#text("Sum the nonnegative entries, stopping at the first minus one. Ignore other negatives. Assume the total fits in an int.")

#bar("Which cases fail? · run in order")
#listing("total([])", dark: false)
#output("0", label: "Need 1")
#listing("total([2, -2, 3])", dark: false)
#output("5", label: "Need 2")
#listing("total([2, -1, 3])", dark: false)
#output("2", label: "Need 3")
#listing("total([-1, 8])", dark: false)
#output("0", label: "Need 4")
#text("Run ")#word("nim c -r practice/02/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(230, "Compare results and see a repair", dark: true)
#tag(203, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(300)

#mast("Debug  /  03", "Require every permission", 301)
#listing("type Right = enum see, change, share\nfunc canEdit(r: set[Right]): bool =\n  {see, change} == r", dark: true)
#text("Editing requires both seeing and changing. Extra rights are allowed. Return whether the request is permitted.")

#bar("Which cases fail? · run in order")
#listing("canEdit({})", dark: false)
#output("false", label: "Need 1")
#listing("canEdit({see})", dark: false)
#output("false", label: "Need 2")
#listing("canEdit({see, change})", dark: false)
#output("true", label: "Need 3")
#listing("canEdit({see, change, share})", dark: false)
#output("true", label: "Need 4")
#text("Run ")#word("nim c -r practice/03/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(231, "Compare results and see a repair", dark: true)
#tag(204, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(301)

#mast("Debug  /  04", "Drop just the first match", 302)
#listing("func drop(xs: seq[int]; n: int): seq[int] =\n  for x in xs:\n    if x != n: result.add x", dark: true)
#text("Return a copy without the first target, preserving order. Leave an absent target alone.")

#bar("Which cases fail? · run in order")
#listing("drop(@[], 1)", dark: false)
#output("newSeq[int]()", label: "Need 1")
#listing("drop(@[2, 1, 2], 2)", dark: false)
#output("@[1, 2]", label: "Need 2")
#listing("drop(@[4, 7, 1], 7)", dark: false)
#output("@[4, 1]", label: "Need 3")
#listing("drop(@[1, 2], 3)", dark: false)
#output("@[1, 2]", label: "Need 4")
#text("Run ")#word("nim c -r practice/04/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(232, "Compare results and see a repair", dark: true)
#tag(205, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(302)

#mast("Debug  /  05", "Keep tags in arrival order", 303)
#listing("import std/sets\nproc unique(xs: seq[string]): seq[string] =\n  for x in xs:\n    if result.len == 0 or result[^1] != x:\n      result.add x", dark: true)
#text("Return each distinct string once in order of first appearance. Case matters. The empty string is a valid tag.")

#bar("Which cases fail? · run in order")
#listing("unique(@[])", dark: false)
#output("newSeq[string]()", label: "Need 1")
#listing("unique(@[\"a\", \"a\"])", dark: false)
#output("@[\"a\"]", label: "Need 2")
#listing("unique(@[\"b\", \"a\", \"b\"])", dark: false)
#output("@[\"b\", \"a\"]", label: "Need 3")
#listing("unique(@[\"\", \"X\", \"x\"])", dark: false)
#output("@[\"\", \"X\", \"x\"]", label: "Need 4")
#text("Run ")#word("nim c -r practice/05/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(233, "Compare results and see a repair", dark: true)
#tag(206, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(303)

#mast("Debug  /  06", "Count a sorted run", 304)
#listing("import std/algorithm\nfunc countKey(xs: openArray[int];\n              k: int): int =\n  int(xs.binarySearch(k) >= 0)", dark: true)
#text("Count occurrences of k in an ascending array, allowing duplicates. Do not traverse the whole run.")

#bar("Which cases fail? · run in order")
#listing("countKey([], 3)", dark: false)
#output("0", label: "Need 1")
#listing("countKey([1, 3], 2)", dark: false)
#output("0", label: "Need 2")
#listing("countKey([2, 3], 3)", dark: false)
#output("1", label: "Need 3")
#listing("countKey([3, 3, 3, 4], 3)", dark: false)
#output("3", label: "Need 4")
#text("Run ")#word("nim c -r practice/06/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(234, "Compare results and see a repair", dark: true)
#tag(207, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(304)

#mast("Debug  /  07", "Take a setting's value", 305)
#listing("import std/strutils\nfunc value(line: string): string =\n  let pair = line.split('=')\n  if pair.len >= 2: result = pair[1].strip", dark: true)
#text("Return everything after the first equals sign with surrounding spaces removed. If the sign is absent, return an empty string.")

#bar("Which cases fail? · run in order")
#listing("value(\"a= b \")", dark: false)
#output("\"b\"", label: "Need 1")
#listing("value(\"a=b=c\")", dark: false)
#output("\"b=c\"", label: "Need 2")
#listing("value(\"x\")", dark: false)
#output("\"\"", label: "Need 3")
#listing("value(\"a=\")", dark: false)
#output("\"\"", label: "Need 4")
#text("Run ")#word("nim c -r practice/07/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(235, "Compare results and see a repair", dark: true)
#tag(208, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(305)

#mast("Debug  /  08", "Accept only whole dimensions", 306)
#listing("import std/strscans\nproc valid(s: string): bool =\n  var a, b: int\n  scanf(s, \"$ix$i\", a, b) and\n    a > 0 and b > 0", dark: true)
#text("Recognize two positive integers separated by a lowercase x. Require the entire input to match. Assume the integers fit.")

#bar("Which cases fail? · run in order")
#listing("valid(\"4x9\")", dark: false)
#output("true", label: "Need 1")
#listing("valid(\"0x2\")", dark: false)
#output("false", label: "Need 2")
#listing("valid(\"4x9px\")", dark: false)
#output("false", label: "Need 3")
#listing("valid(\"4\")", dark: false)
#output("false", label: "Need 4")
#text("Run ")#word("nim c -r practice/08/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(236, "Compare results and see a repair", dark: true)
#tag(209, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(306)

#mast("Debug  /  09", "Keep zero and reject bad input", 307)
#listing("import std/[strutils, options]\nproc amount(s: string): Option[int] =\n  try:\n    let n = parseInt(s)\n    if n > 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: true)
#text("Parse a nonnegative integer with strutils.parseInt. Return an empty option on invalid text or a negative result.")

#bar("Which cases fail? · run in order")
#listing("amount(\"7\")", dark: false)
#output("some(7)", label: "Need 1")
#listing("amount(\"0\")", dark: false)
#output("some(0)", label: "Need 2")
#listing("amount(\"-1\")", dark: false)
#output("none(int)", label: "Need 3")
#listing("amount(\"?\")", dark: false)
#output("none(int)", label: "Need 4")
#text("Run ")#word("nim c -r practice/09/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(237, "Compare results and see a repair", dark: true)
#tag(210, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(307)

#mast("Debug  /  10", "Make a separate counter", 308)
#listing("type Counter = ref object\n  n: int\nproc clone(c: Counter): Counter =\n  c", dark: true)
#text("Given a non-nil counter, return a new one with the same count. Changing it must leave the input alone.")

#bar("Test helper")
#listing("proc afterChange(): int =\n  let a = Counter()\n  let b = clone(a)\n  inc b.n\n  a.n", dark: true)
#bar("Which cases fail? · run in order")
#listing("clone(Counter(n: 3)).n", dark: false)
#output("3", label: "Need 1")
#listing("clone(Counter()).n", dark: false)
#output("0", label: "Need 2")
#listing("clone(Counter(n: -1)).n", dark: false)
#output("-1", label: "Need 3")
#listing("afterChange()", dark: false)
#output("0", label: "Need 4")
#text("Run ")#word("nim c -r practice/10/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(238, "Compare results and see a repair", dark: true)
#tag(211, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(308)

#mast("Debug  /  11", "Service the oldest request", 309)
#listing("import std/deques\nproc serve(xs: seq[int]): seq[int] =\n  var q = xs.toDeque\n  while q.len > 0 and result.len < 2:\n    result.add q.popLast()", dark: true)
#text("Enqueue the given numbers in order and remove up to two requests from the front. Return the removed values in service order.")

#bar("Which cases fail? · run in order")
#listing("serve(@[])", dark: false)
#output("newSeq[int]()", label: "Need 1")
#listing("serve(@[5])", dark: false)
#output("@[5]", label: "Need 2")
#listing("serve(@[5, 7])", dark: false)
#output("@[5, 7]", label: "Need 3")
#listing("serve(@[5, 7, 9])", dark: false)
#output("@[5, 7]", label: "Need 4")
#text("Run ")#word("nim c -r practice/11/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(239, "Compare results and see a repair", dark: true)
#tag(212, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(309)

#mast("Debug  /  12", "Remember a running total", 310)
#listing("proc balance(start: int): proc(n: int): int =\n  result = proc(n: int): int = start + n", dark: true)
#text("Return a callback that adds each argument to its own running balance and returns the updated value. Assume additions fit.")

#bar("Test helper")
#listing("proc twoCalls(): int =\n  let b = balance(1)\n  discard b(2)\n  b(3)", dark: true)
#bar("Which cases fail? · run in order")
#listing("balance(5)(2)", dark: false)
#output("7", label: "Need 1")
#listing("balance(0)(-2)", dark: false)
#output("-2", label: "Need 2")
#listing("balance(8)(0)", dark: false)
#output("8", label: "Need 3")
#listing("twoCalls()", dark: false)
#output("6", label: "Need 4")
#text("Run ")#word("nim c -r practice/12/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(240, "Compare results and see a repair", dark: true)
#tag(213, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(310)

#mast("Debug  /  13", "Return a generic endpoint", 311)
#listing("func lastOr[T](xs: openArray[T];\n               fallback: T): T =\n  if xs.len == 0: fallback else: xs[0]", dark: true)
#text("Return the last item of any nonempty input or a fallback of the same type on empty input.")

#bar("Which cases fail? · run in order")
#listing("lastOr(newSeq[int](), 7)", dark: false)
#output("7", label: "Need 1")
#listing("lastOr([1], 9)", dark: false)
#output("1", label: "Need 2")
#listing("lastOr([3, 5], 8)", dark: false)
#output("5", label: "Need 3")
#listing("lastOr([\"a\", \"b\"], \"?\")", dark: false)
#output("\"b\"", label: "Need 4")
#text("Run ")#word("nim c -r practice/13/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(241, "Compare results and see a repair", dark: true)
#tag(214, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(311)

#mast("Debug  /  14", "Evaluate a supplied call once", 312)
#listing("var calls = 0\nproc tick(): int =\n  inc calls\n  calls\ntemplate doubled(x: int): int =\n  x + x", dark: true)
#text("Implement a template that adds an integer expression to itself but evaluates it only once. Assume the sum fits.")

#bar("Which cases fail? · run in order")
#listing("doubled(0)", dark: false)
#output("0", label: "Need 1")
#listing("doubled(3)", dark: false)
#output("6", label: "Need 2")
#listing("doubled(tick())", dark: false)
#output("2", label: "Need 3")
#listing("calls", dark: false)
#output("1", label: "Need 4")
#text("Run ")#word("nim c -r practice/14/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(242, "Compare results and see a repair", dark: true)
#tag(215, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(312)

#mast("Debug  /  15", "Test both ends of a range", 313)
#listing("func rating*(n: int): int =\n  min(n, 5)", dark: true)
#text("Return a value clamped to the inclusive interval 1 through 5. Export the procedure for use in another module.")

#bar("Which cases fail? · run in order")
#listing("rating(0)", dark: false)
#output("1", label: "Need 1")
#listing("rating(1)", dark: false)
#output("1", label: "Need 2")
#listing("rating(5)", dark: false)
#output("5", label: "Need 3")
#listing("rating(6)", dark: false)
#output("5", label: "Need 4")
#text("Run ")#word("nim c -r practice/15/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(243, "Compare results and see a repair", dark: true)
#tag(216, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(313)

#mast("Debug  /  16", "Count blank records too", 314)
#listing("import std/streams\nproc rows(text: string): int =\n  let s = newStringStream(text)\n  defer: s.close()\n  var line: string\n  while s.readLine(line):\n    if line.len > 0: inc result", dark: true)
#text("Count all lines delivered by a string stream, including empty lines. Do not add a record just because the input ends in a newline.")

#bar("Which cases fail? · run in order")
#listing("rows(\"\")", dark: false)
#output("0", label: "Need 1")
#listing("rows(\"abc\")", dark: false)
#output("1", label: "Need 2")
#listing("rows(\"abc\\n\")", dark: false)
#output("1", label: "Need 3")
#listing("rows(\"a\\n\\nb\")", dark: false)
#output("3", label: "Need 4")
#text("Run ")#word("nim c -r practice/16/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(244, "Compare results and see a repair", dark: true)
#tag(217, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(314)

#mast("Debug  /  17", "Enforce a fractional deadline", 315)
#listing("import std/times\nfunc expired(d: Duration): bool =\n  d.inSeconds >= 1", dark: true)
#text("Return true once an elapsed duration has reached at least 1500 milliseconds, including equality.")

#bar("Which cases fail? · run in order")
#listing("expired(initDuration())", dark: false)
#output("false", label: "Need 1")
#listing("expired(initDuration(milliseconds = 1499))", dark: false)
#output("false", label: "Need 2")
#listing("expired(initDuration(milliseconds = 1500))", dark: false)
#output("true", label: "Need 3")
#listing("expired(initDuration(seconds = 2))", dark: false)
#output("true", label: "Need 4")
#text("Run ")#word("nim c -r practice/17/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(245, "Compare results and see a repair", dark: true)
#tag(218, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(315)

#mast("Debug  /  18", "Preserve request order", 316)
#listing("import std/asyncdispatch\nproc fetch(n: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return n\nproc pair(a, b: int): Future[seq[int]] =\n  let first = fetch(a)\n  let second = fetch(b)\n  all(second, first)", dark: true)
#text("Start two asynchronous calls using the supplied fetch procedure. Return a future of the results in argument order.")

#bar("Which cases fail? · run in order")
#listing("waitFor(pair(1, 1))", dark: false)
#output("@[1, 1]", label: "Need 1")
#listing("waitFor(pair(1, 9))", dark: false)
#output("@[1, 9]", label: "Need 2")
#listing("waitFor(pair(8, 2))", dark: false)
#output("@[8, 2]", label: "Need 3")
#listing("waitFor(pair(0, -1))", dark: false)
#output("@[0, -1]", label: "Need 4")
#text("Run ")#word("nim c -r practice/18/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(246, "Compare results and see a repair", dark: true)
#tag(219, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(316)

#mast("Debug  /  19", "Add two byte counts", 317)
#listing("func combined(a, b: uint8): int =\n  int(a + b)", dark: true)
#text("Return the mathematical sum of two unsigned bytes as an int. The full range from zero to 510 must be representable.")

#bar("Which cases fail? · run in order")
#listing("combined(0, 0)", dark: false)
#output("0", label: "Need 1")
#listing("combined(255, 0)", dark: false)
#output("255", label: "Need 2")
#listing("combined(255, 1)", dark: false)
#output("256", label: "Need 3")
#listing("combined(255, 255)", dark: false)
#output("510", label: "Need 4")
#text("Run ")#word("nim c -r practice/19/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(247, "Compare results and see a repair", dark: true)
#tag(220, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(317)

#mast("Debug  /  20", "Refuse unequal column sizes", 318)
#listing("import std/[options, sequtils]\ntype Rows = seq[(int, int)]\nproc pair(a, b: seq[int]):\n    Option[Rows] =\n  some(zip(a, b))", dark: true)
#text("Pair two sequences by position. Return an empty option if the lengths differ. Two empty columns form a valid empty result.")

#bar("Which cases fail? · run in order")
#listing("pair(@[], @[])", dark: false)
#output("some(newSeq[(int, int)]())", label: "Need 1")
#listing("pair(@[1], @[2])", dark: false)
#output("some(@[(1, 2)])", label: "Need 2")
#listing("pair(@[1], @[])", dark: false)
#output("none(Rows)", label: "Need 3")
#listing("pair(@[1], @[2, 3])", dark: false)
#output("none(Rows)", label: "Need 4")
#text("Run ")#word("nim c -r practice/20/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(248, "Compare results and see a repair", dark: true)
#tag(221, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(318)

#mast("Debug  /  21", "Format coordinates consistently", 319)
#listing("type Point = tuple[x, y: int]\nfunc `$`(p: Point): string =\n  $p.y & \",\" & $p.x", dark: true)
#text("Define a display operator for a point. Put the horizontal coordinate first, then a comma and the vertical coordinate with no spaces.")

#bar("Which cases fail? · run in order")
#listing("$(Point((0, 0)))", dark: false)
#output("\"0,0\"", label: "Need 1")
#listing("$(Point((1, 2)))", dark: false)
#output("\"1,2\"", label: "Need 2")
#listing("$(Point((-3, 3)))", dark: false)
#output("\"-3,3\"", label: "Need 3")
#listing("$(Point((8, 8)))", dark: false)
#output("\"8,8\"", label: "Need 4")
#text("Run ")#word("nim c -r practice/21/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(249, "Compare results and see a repair", dark: true)
#tag(222, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(319)

#mast("Debug  /  22", "Override just the delay", 320)
#listing("type Policy = object\n  attempts: int = 3\n  delay: int = 20\nfunc retry(n: int): Policy =\n  if n <= 0: Policy() else: Policy(delay: n)", dark: true)
#text("Build a retry policy for the supplied delay. Clamp a negative delay to zero. Preserve the attempt count declared on the type.")

#bar("Which cases fail? · run in order")
#listing("retry(5).delay", dark: false)
#output("5", label: "Need 1")
#listing("retry(5).attempts", dark: false)
#output("3", label: "Need 2")
#listing("retry(0).delay", dark: false)
#output("0", label: "Need 3")
#listing("retry(-1).delay", dark: false)
#output("0", label: "Need 4")
#text("Run ")#word("nim c -r practice/22/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(250, "Compare results and see a repair", dark: true)
#tag(223, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(320)

#mast("Debug  /  23", "Collect repeated tags", 321)
#listing("import std/uri\nproc tags(q: string): seq[string] =\n  for key, val in decodeQuery(q):\n    if key == \"tag\": return @[val]", dark: true)
#text("Decode the query and collect every value whose key is tag. Keep the original order and decode query spaces.")

#bar("Which cases fail? · run in order")
#listing("tags(\"page=2\")", dark: false)
#output("newSeq[string]()", label: "Need 1")
#listing("tags(\"tag=a+b\")", dark: false)
#output("@[\"a b\"]", label: "Need 2")
#listing("tags(\"tag=a&tag=b\")", dark: false)
#output("@[\"a\", \"b\"]", label: "Need 3")
#listing("tags(\"a=x&tag=a%26b\")", dark: false)
#output("@[\"a&b\"]", label: "Need 4")
#text("Run ")#word("nim c -r practice/23/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(251, "Compare results and see a repair", dark: true)
#tag(224, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(321)

#mast("Debug  /  24", "Select a report filename", 322)
#listing("import std/[os, strutils]\nfunc csvFile(name: string): bool =\n  name.toLowerAscii.contains(\".csv\")", dark: true)
#text("Accept filenames whose final extension is csv, ignoring ASCII case. A suffix like .csv.bak is not a CSV file.")

#bar("Which cases fail? · run in order")
#listing("csvFile(\"sales.csv\")", dark: false)
#output("true", label: "Need 1")
#listing("csvFile(\"report.CSV\")", dark: false)
#output("true", label: "Need 2")
#listing("csvFile(\"sales.csv.bak\")", dark: false)
#output("false", label: "Need 3")
#listing("csvFile(\"notes\")", dark: false)
#output("false", label: "Need 4")
#text("Run ")#word("nim c -r practice/24/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(252, "Compare results and see a repair", dark: true)
#tag(225, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(322)

#mast("Debug  /  25", "Keep a failed transfer atomic", 323)
#listing("type Bins = tuple[left, right: int]\nfunc transfer(b: Bins; n: int): Bins =\n  if n > b.left: return b\n  (b.left - n, b.right + n)", dark: true)
#text("Move n units between two bins only if n is nonnegative and available. On failure return the unchanged pair. Assume both bins start nonnegative and their sum fits.")

#bar("Which cases fail? · run in order")
#listing("transfer((4, 2), 3)", dark: false)
#output("(1, 5)", label: "Need 1")
#listing("transfer((4, 2), 4)", dark: false)
#output("(0, 6)", label: "Need 2")
#listing("transfer((4, 2), 5)", dark: false)
#output("(4, 2)", label: "Need 3")
#listing("transfer((4, 2), -1)", dark: false)
#output("(4, 2)", label: "Need 4")
#text("Run ")#word("nim c -r practice/25/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(253, "Compare results and see a repair", dark: true)
#tag(226, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(323)

#mast("Debug  /  26", "Read up to a quota", 324)
#listing("import std/streams\nproc take(s: Stream; n: int): int =\n  var line: string\n  while s.readLine(line) and result < n:\n    inc result", dark: true)
#text("Take at most n lines from a stream. Return how many you consumed. A nonpositive quota must leave the stream untouched. The helper checks which line comes next.")

#bar("Test helper")
#listing("proc checkNext(n: int): string =\n  let s = newStringStream(\"a\\nb\\nc\\n\")\n  defer: s.close()\n  let used = take(s, n)\n  var row: string\n  if not s.readLine(row): row = \"end\"\n  $used & \":\" & row", dark: true)
#bar("Which cases fail? · run in order")
#listing("checkNext(0)", dark: false)
#output("\"0:a\"", label: "Need 1")
#listing("checkNext(1)", dark: false)
#output("\"1:b\"", label: "Need 2")
#listing("checkNext(3)", dark: false)
#output("\"3:end\"", label: "Need 3")
#listing("checkNext(5)", dark: false)
#output("\"3:end\"", label: "Need 4")
#text("Run ")#word("nim c -r practice/26/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(254, "Compare results and see a repair", dark: true)
#tag(227, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(324)

#mast("Debug  /  27", "Publish only a complete batch", 325)
#listing("import std/strutils\nproc receipt(rows: seq[string]): string =\n  var left = 10\n  for row in rows:\n    try:\n      let n = parseInt(row)\n      if n < 0 or n > left: return \"rejected\"\n      left -= n\n    except ValueError: break\n  $left", dark: true)
#text("Start with ten units. Read nonnegative decimal requests using parseInt. Return the final balance as text, or the single word rejected if any field is malformed, negative or too large.")

#bar("Which cases fail? · run in order")
#listing("receipt(@[])", dark: false)
#output("\"10\"", label: "Need 1")
#listing("receipt(@[\"4\", \"6\"])", dark: false)
#output("\"0\"", label: "Need 2")
#listing("receipt(@[\"4\", \"?\"])", dark: false)
#output("\"rejected\"", label: "Need 3")
#listing("receipt(@[\"4\", \"7\"])", dark: false)
#output("\"rejected\"", label: "Need 4")
#text("Run ")#word("nim c -r practice/27/miss.nim")#text(" from the kit. Compare the first mismatch with your prediction, then check the remaining cases.")

#tag(255, "Compare results and see a repair", dark: true)
#tag(228, "Write from scratch  ·  hint", dark: false)
#tag(298, "All repairs", dark: false)

#foot(325)
