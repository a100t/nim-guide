#let edition = "nim-v4"
#let version = "2.4.2"
#let pages = 232
#let toc = 2
#let compare = 135
#let practice = 157
#let terms = 221
#set document(title: "Write Nim 2.4.2 · nim-v4", date: none)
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
#bar("Learn by task")
#tag(9, "01   Bind values and branch", dark: false)
#tag(15, "02   Design a procedure", dark: false)
#tag(21, "03   Model records and states", dark: false)
#tag(27, "04   Edit a sequence", dark: false)
#tag(33, "05   Look up and group data", dark: false)
#tag(39, "06   Transform and order data", dark: false)
#tag(45, "07   Work with text", dark: false)
#tag(51, "08   Parse external input", dark: false)
#tag(57, "09   Handle missing data and errors", dark: false)
#tag(63, "10   Control sharing and lifetime", dark: false)
#tag(69, "11   Stream and schedule items", dark: false)
#tag(75, "12   Pass behavior to code", dark: false)
#tag(81, "13   Reuse code across types", dark: false)
#tag(87, "14   Run code at compile time", dark: false)
#tag(93, "15   Organize and test modules", dark: false)
#tag(99, "16   Use files and arguments", dark: false)
#tag(105, "17   Exchange data and measure time", dark: false)
#tag(111, "18   Coordinate asynchronous work", dark: false)
#tag(117, "19   Calculate within bounds", dark: false)
#tag(123, "20   Reshape collections", dark: false)
#tag(129, "21   Define operations on a type", dark: false)
#bar("Look up or practice")
#tag(2, "Find a program  ·  126 worked examples", dark: true)
#tag(135, "Compare alternatives  ·  63 decisions", dark: true)
#tag(157, "Write a procedure  ·  21 exercises", dark: true)
#tag(200, "Read a line  ·  syntax by chapter", dark: true)
#tag(221, "Find a name  ·  401 entries", dark: true)
#text("Run ")#word("nim c -r examples/001/main.nim")#text(" inside the extracted ZIP. Each edit has its own complete program. Page numbers and shaded rows are links.")


#foot(1)

#mast("Programs", "Chapter index  /  1", 2)
#rail(((2, true),(3, false),(4, false),(5, false),(6, false),(7, false),(8, false),))
#bar("Bind values and branch")
#tag(9, "001   Keep a starting balance", dark: false)
#tag(10, "002   Choose a value lazily", dark: false)
#tag(11, "003   Classify a status code", dark: false)
#tag(12, "004   Stop at a sentinel", dark: false)
#tag(13, "005   Walk up to a boundary", dark: false)
#tag(14, "006   Split seconds into parts", dark: false)
#bar("Design a procedure")
#tag(15, "007   Name an optional argument", dark: false)
#tag(16, "008   Return two named results", dark: false)
#tag(17, "009   Update only on success", dark: false)
#tag(18, "010   Read arrays and sequences", dark: false)
#tag(19, "011   Pick an overload by type", dark: false)
#tag(20, "012   Accept a list of arguments", dark: false)
#bar("Model records and states")
#tag(21, "013   Copy a value object", dark: false)
#tag(22, "014   Index by a meaningful name", dark: false)
#tag(23, "015   Combine small sets of flags", dark: false)
#tag(24, "016   Keep units distinct", dark: false)
#tag(25, "017   Attach data to each case", dark: false)
#tag(26, "018   Validate a bounded integer", dark: false)

#foot(2)

#mast("Programs", "Chapter index  /  2", 3)
#rail(((2, false),(3, true),(4, false),(5, false),(6, false),(7, false),(8, false),))
#bar("Edit a sequence")
#tag(27, "019   Reserve room or create slots", dark: false)
#tag(28, "020   Cut a middle section", dark: false)
#tag(29, "021   Remove a slot", dark: false)
#tag(30, "022   Write through the loop variable", dark: false)
#tag(31, "023   Copy a sequence of strings", dark: false)
#tag(32, "024   Reuse a working buffer", dark: false)
#bar("Look up and group data")
#tag(33, "025   Separate absence from zero", dark: false)
#tag(34, "026   Append to a bucket", dark: false)
#tag(35, "027   Count repeated words", dark: false)
#tag(36, "028   Preserve insertion order", dark: false)
#tag(37, "029   Keep the first occurrence", dark: false)
#tag(38, "030   Remove and retrieve a key", dark: false)
#bar("Transform and order data")
#tag(39, "031   Project each item", dark: false)
#tag(40, "032   Keep matching elements", dark: false)
#tag(41, "033   Start a running total", dark: false)
#tag(42, "034   Break ties in a ranking", dark: false)
#tag(43, "035   Locate a sorted interval", dark: false)
#tag(44, "036   Ask whether any item fails", dark: false)

#foot(3)

#mast("Programs", "Chapter index  /  3", 4)
#rail(((2, false),(3, false),(4, true),(5, false),(6, false),(7, false),(8, false),))
#bar("Work with text")
#tag(45, "037   Split only once", dark: false)
#tag(46, "038   Locate the final delimiter", dark: false)
#tag(47, "039   Normalize a label", dark: false)
#tag(48, "040   Format a report row", dark: false)
#tag(49, "041   Distinguish bytes and runes", dark: false)
#tag(50, "042   Walk Unicode code points", dark: false)
#bar("Parse external input")
#tag(51, "043   Require a complete integer", dark: false)
#tag(52, "044   Measure a numeric prefix", dark: false)
#tag(53, "045   Match an entire shape", dark: false)
#tag(54, "046   Parse a closed vocabulary", dark: false)
#tag(55, "047   Read a quoted row", dark: false)
#tag(56, "048   Inspect a JSON value", dark: false)
#bar("Handle missing data and errors")
#tag(57, "049   Return a possible index", dark: false)
#tag(58, "050   Transform only a present value", dark: false)
#tag(59, "051   Raise a domain error", dark: false)
#tag(60, "052   Add context and rethrow", dark: false)
#tag(61, "053   Clean up on early exit", dark: false)
#tag(62, "054   Check a procedure's error contract", dark: false)

#foot(4)

#mast("Programs", "Chapter index  /  4", 5)
#rail(((2, false),(3, false),(4, false),(5, true),(6, false),(7, false),(8, false),))
#bar("Control sharing and lifetime")
#tag(63, "055   Share an object by identity", dark: false)
#tag(64, "056   Find sharing inside a copy", dark: false)
#tag(65, "057   Return a writable slot", dark: false)
#tag(66, "058   Expose a read-only field", dark: false)
#tag(67, "059   Hand a buffer to a sink", dark: false)
#tag(68, "060   Observe scope destruction", dark: false)
#bar("Stream and schedule items")
#tag(69, "061   Yield values on demand", dark: false)
#tag(70, "062   Yield positions with values", dark: false)
#tag(71, "063   Resume a saved iterator", dark: false)
#tag(72, "064   Drain a queue in order", dark: false)
#tag(73, "065   Stop a nested search", dark: false)
#tag(74, "066   Pull the smallest priority", dark: false)
#bar("Pass behavior to code")
#tag(75, "067   Accept a predicate", dark: false)
#tag(76, "068   Keep state between calls", dark: false)
#tag(77, "069   Freeze each loop value", dark: false)
#tag(78, "070   Pass a trailing code block", dark: false)
#tag(79, "071   Write a short transformation", dark: false)
#tag(80, "072   Dispatch on runtime type", dark: false)

#foot(5)

#mast("Programs", "Chapter index  /  5", 6)
#rail(((2, false),(3, false),(4, false),(5, false),(6, true),(7, false),(8, false),))
#bar("Reuse code across types")
#tag(81, "073   Tie inputs to one type", dark: false)
#tag(82, "074   Restrict a numeric operation", dark: false)
#tag(83, "075   Pass a type as an argument", dark: false)
#tag(84, "076   Make a size part of the type", dark: false)
#tag(85, "077   Require an operation", dark: false)
#tag(86, "078   Specialize a branch", dark: false)
#bar("Run code at compile time")
#tag(87, "079   Precompute a lookup", dark: false)
#tag(88, "080   Evaluate an expression once", dark: false)
#tag(89, "081   Wrap a block of statements", dark: false)
#tag(90, "082   Probe an expression", dark: false)
#tag(91, "083   Inspect a syntax tree", dark: false)
#tag(92, "084   Select a build setting", dark: false)
#bar("Organize and test modules")
#tag(93, "085   Export a small API", dark: false)
#tag(94, "086   Control visible names", dark: false)
#tag(95, "087   Hide writable fields", dark: false)
#tag(96, "088   Re-export a dependency", dark: false)
#tag(97, "089   Check runnable documentation", dark: false)
#tag(98, "090   Test boundary cases", dark: false)

#foot(6)

#mast("Programs", "Chapter index  /  6", 7)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, true),(8, false),))
#bar("Use files and arguments")
#tag(99, "091   Read a command line", dark: false)
#tag(100, "092   Separate a filename", dark: false)
#tag(101, "093   Round-trip a temporary file", dark: false)
#tag(102, "094   Read lines from a stream", dark: false)
#tag(103, "095   Process a file one line at a time", dark: false)
#tag(104, "096   Handle a failed open", dark: false)
#bar("Exchange data and measure time")
#tag(105, "097   Decode a typed record", dark: false)
#tag(106, "098   Encode nested values", dark: false)
#tag(107, "099   Read a configuration key", dark: false)
#tag(108, "100   Represent an instant in UTC", dark: false)
#tag(109, "101   Subtract two instants", dark: false)
#tag(110, "102   Check an elapsed budget", dark: false)
#bar("Coordinate asynchronous work")
#tag(111, "103   Wait at the outer boundary", dark: false)
#tag(112, "104   Collect two pending results", dark: false)
#tag(113, "105   Observe an asynchronous failure", dark: false)
#tag(114, "106   Wait for a worker thread", dark: false)
#tag(115, "107   Count across threads", dark: false)
#tag(116, "108   Protect a pair of updates", dark: false)

#foot(7)

#mast("Programs", "Chapter index  /  7", 8)
#rail(((2, false),(3, false),(4, false),(5, false),(6, false),(7, false),(8, true),))
#bar("Calculate within bounds")
#tag(117, "109   Widen before adding", dark: false)
#tag(118, "110   Check a length before adding", dark: false)
#tag(119, "111   Round a negative measurement", dark: false)
#tag(120, "112   Compare approximate readings", dark: false)
#tag(121, "113   Unpack two bytes explicitly", dark: false)
#tag(122, "114   Wrap a cursor backwards", dark: false)
#bar("Reshape collections")
#tag(123, "115   Construct while filtering", dark: false)
#tag(124, "116   Pair parallel columns", dark: false)
#tag(125, "117   Initialize independent cells", dark: false)
#tag(126, "118   Reverse a copy or the source", dark: false)
#tag(127, "119   Remove runs of repeated values", dark: false)
#tag(128, "120   Sort by a derived key", dark: false)
#bar("Define operations on a type")
#tag(129, "121   Give a value a display spelling", dark: false)
#tag(130, "122   Expose indexed reads and writes", dark: false)
#tag(131, "123   Validate a property update", dark: false)
#tag(132, "124   Iterate over a custom range", dark: false)
#tag(133, "125   Support indexed traversal", dark: false)
#tag(134, "126   Define identity for a lookup", dark: false)

#foot(8)

#mast("001   /   Bind values and branch", "Keep a starting balance", 9)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(63, "Also  ·  Share an object by identity", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, true),(10, false),(11, false),(12, false),(13, false),(14, false),))

#foot(9)

#mast("002   /   Bind values and branch", "Choose a value lazily", 10)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(51, "Also  ·  Require a complete integer", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, false),(10, true),(11, false),(12, false),(13, false),(14, false),))

#foot(10)

#mast("003   /   Bind values and branch", "Classify a status code", 11)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(25, "Also  ·  Attach data to each case", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, false),(10, false),(11, true),(12, false),(13, false),(14, false),))

#foot(11)

#mast("004   /   Bind values and branch", "Stop at a sentinel", 12)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(69, "Also  ·  Yield values on demand", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, false),(10, false),(11, false),(12, true),(13, false),(14, false),))

#foot(12)

#mast("005   /   Bind values and branch", "Walk up to a boundary", 13)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(28, "Also  ·  Cut a middle section", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, false),(10, false),(11, false),(12, false),(13, true),(14, false),))

#foot(13)

#mast("006   /   Bind values and branch", "Split seconds into parts", 14)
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
#tag(136, "Choose  ·  Can the value change?", dark: true)
#tag(158, "Write  ·  Count partially filled crates", dark: false)
#tag(16, "Also  ·  Return two named results", dark: false)
#tag(200, "Syntax  ·  Bind values and branch", dark: false)
#rail(((9, false),(10, false),(11, false),(12, false),(13, false),(14, true),))

#foot(14)

#mast("007   /   Design a procedure", "Name an optional argument", 15)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(19, "Also  ·  Pick an overload by type", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, true),(16, false),(17, false),(18, false),(19, false),(20, false),))

#foot(15)

#mast("008   /   Design a procedure", "Return two named results", 16)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(22, "Also  ·  Index by a meaningful name", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, false),(16, true),(17, false),(18, false),(19, false),(20, false),))

#foot(16)

#mast("009   /   Design a procedure", "Update only on success", 17)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(65, "Also  ·  Return a writable slot", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, false),(16, false),(17, true),(18, false),(19, false),(20, false),))

#foot(17)

#mast("010   /   Design a procedure", "Read arrays and sequences", 18)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(66, "Also  ·  Expose a read-only field", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, false),(16, false),(17, false),(18, true),(19, false),(20, false),))

#foot(18)

#mast("011   /   Design a procedure", "Pick an overload by type", 19)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(80, "Also  ·  Dispatch on runtime type", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, false),(16, false),(17, false),(18, false),(19, true),(20, false),))

#foot(19)

#mast("012   /   Design a procedure", "Accept a list of arguments", 20)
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
#tag(137, "Choose  ·  How should data leave a call?", dark: true)
#tag(159, "Write  ·  Sum only valid readings", dark: false)
#tag(48, "Also  ·  Format a report row", dark: false)
#tag(201, "Syntax  ·  Design a procedure", dark: false)
#rail(((15, false),(16, false),(17, false),(18, false),(19, false),(20, true),))

#foot(20)

#mast("013   /   Model records and states", "Copy a value object", 21)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(64, "Also  ·  Find sharing inside a copy", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, true),(22, false),(23, false),(24, false),(25, false),(26, false),))

#foot(21)

#mast("014   /   Model records and states", "Index by a meaningful name", 22)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(23, "Also  ·  Combine small sets of flags", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, false),(22, true),(23, false),(24, false),(25, false),(26, false),))

#foot(22)

#mast("015   /   Model records and states", "Combine small sets of flags", 23)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(37, "Also  ·  Keep the first occurrence", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, false),(22, false),(23, true),(24, false),(25, false),(26, false),))

#foot(23)

#mast("016   /   Model records and states", "Keep units distinct", 24)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(81, "Also  ·  Tie inputs to one type", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, false),(22, false),(23, false),(24, true),(25, false),(26, false),))

#foot(24)

#mast("017   /   Model records and states", "Attach data to each case", 25)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(57, "Also  ·  Return a possible index", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, false),(22, false),(23, false),(24, false),(25, true),(26, false),))

#foot(25)

#mast("018   /   Model records and states", "Validate a bounded integer", 26)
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
#tag(138, "Choose  ·  One state or several?", dark: true)
#tag(160, "Write  ·  Require every permission", dark: false)
#tag(51, "Also  ·  Require a complete integer", dark: false)
#tag(202, "Syntax  ·  Model records and states", dark: false)
#rail(((21, false),(22, false),(23, false),(24, false),(25, false),(26, true),))

#foot(26)

#mast("019   /   Edit a sequence", "Reserve room or create slots", 27)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(32, "Also  ·  Reuse a working buffer", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, true),(28, false),(29, false),(30, false),(31, false),(32, false),))

#foot(27)

#mast("020   /   Edit a sequence", "Cut a middle section", 28)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(18, "Also  ·  Read arrays and sequences", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, false),(28, true),(29, false),(30, false),(31, false),(32, false),))

#foot(28)

#mast("021   /   Edit a sequence", "Remove a slot", 29)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(72, "Also  ·  Drain a queue in order", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, false),(28, false),(29, true),(30, false),(31, false),(32, false),))

#foot(29)

#mast("022   /   Edit a sequence", "Write through the loop variable", 30)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(40, "Also  ·  Keep matching elements", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, false),(28, false),(29, false),(30, true),(31, false),(32, false),))

#foot(30)

#mast("023   /   Edit a sequence", "Copy a sequence of strings", 31)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(64, "Also  ·  Find sharing inside a copy", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, false),(28, false),(29, false),(30, false),(31, true),(32, false),))

#foot(31)

#mast("024   /   Edit a sequence", "Reuse a working buffer", 32)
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
#tag(139, "Choose  ·  Do slots already exist?", dark: true)
#tag(161, "Write  ·  Drop just the first match", dark: false)
#tag(27, "Also  ·  Reserve room or create slots", dark: false)
#tag(203, "Syntax  ·  Edit a sequence", dark: false)
#rail(((27, false),(28, false),(29, false),(30, false),(31, false),(32, true),))

#foot(32)

#mast("025   /   Look up and group data", "Separate absence from zero", 33)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(57, "Also  ·  Return a possible index", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, true),(34, false),(35, false),(36, false),(37, false),(38, false),))

#foot(33)

#mast("026   /   Look up and group data", "Append to a bucket", 34)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(65, "Also  ·  Return a writable slot", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, false),(34, true),(35, false),(36, false),(37, false),(38, false),))

#foot(34)

#mast("027   /   Look up and group data", "Count repeated words", 35)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(41, "Also  ·  Start a running total", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, false),(34, false),(35, true),(36, false),(37, false),(38, false),))

#foot(35)

#mast("028   /   Look up and group data", "Preserve insertion order", 36)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(42, "Also  ·  Break ties in a ranking", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, false),(34, false),(35, false),(36, true),(37, false),(38, false),))

#foot(36)

#mast("029   /   Look up and group data", "Keep the first occurrence", 37)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(23, "Also  ·  Combine small sets of flags", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, false),(34, false),(35, false),(36, false),(37, true),(38, false),))

#foot(37)

#mast("030   /   Look up and group data", "Remove and retrieve a key", 38)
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
#tag(140, "Choose  ·  What does a missing key mean?", dark: true)
#tag(162, "Write  ·  Keep tags in arrival order", dark: false)
#tag(29, "Also  ·  Remove a slot", dark: false)
#tag(204, "Syntax  ·  Look up and group data", dark: false)
#rail(((33, false),(34, false),(35, false),(36, false),(37, false),(38, true),))

#foot(38)

#mast("031   /   Transform and order data", "Project each item", 39)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(79, "Also  ·  Write a short transformation", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, true),(40, false),(41, false),(42, false),(43, false),(44, false),))

#foot(39)

#mast("032   /   Transform and order data", "Keep matching elements", 40)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(30, "Also  ·  Write through the loop variable", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, false),(40, true),(41, false),(42, false),(43, false),(44, false),))

#foot(40)

#mast("033   /   Transform and order data", "Start a running total", 41)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(69, "Also  ·  Yield values on demand", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, false),(40, false),(41, true),(42, false),(43, false),(44, false),))

#foot(41)

#mast("034   /   Transform and order data", "Break ties in a ranking", 42)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(74, "Also  ·  Pull the smallest priority", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, false),(40, false),(41, false),(42, true),(43, false),(44, false),))

#foot(42)

#mast("035   /   Transform and order data", "Locate a sorted interval", 43)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(28, "Also  ·  Cut a middle section", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, false),(40, false),(41, false),(42, false),(43, true),(44, false),))

#foot(43)

#mast("036   /   Transform and order data", "Ask whether any item fails", 44)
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
#tag(141, "Choose  ·  How many outputs per input?", dark: true)
#tag(163, "Write  ·  Count a sorted run", dark: false)
#tag(12, "Also  ·  Stop at a sentinel", dark: false)
#tag(205, "Syntax  ·  Transform and order data", dark: false)
#rail(((39, false),(40, false),(41, false),(42, false),(43, false),(44, true),))

#foot(44)

#mast("037   /   Work with text", "Split only once", 45)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(55, "Also  ·  Read a quoted row", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, true),(46, false),(47, false),(48, false),(49, false),(50, false),))

#foot(45)

#mast("038   /   Work with text", "Locate the final delimiter", 46)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(100, "Also  ·  Separate a filename", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, false),(46, true),(47, false),(48, false),(49, false),(50, false),))

#foot(46)

#mast("039   /   Work with text", "Normalize a label", 47)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(50, "Also  ·  Walk Unicode code points", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, false),(46, false),(47, true),(48, false),(49, false),(50, false),))

#foot(47)

#mast("040   /   Work with text", "Format a report row", 48)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(20, "Also  ·  Accept a list of arguments", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, false),(46, false),(47, false),(48, true),(49, false),(50, false),))

#foot(48)

#mast("041   /   Work with text", "Distinguish bytes and runes", 49)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(50, "Also  ·  Walk Unicode code points", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, false),(46, false),(47, false),(48, false),(49, true),(50, false),))

#foot(49)

#mast("042   /   Work with text", "Walk Unicode code points", 50)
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
#tag(142, "Choose  ·  Which delimiter matters?", dark: true)
#tag(164, "Write  ·  Take a setting's value", dark: false)
#tag(49, "Also  ·  Distinguish bytes and runes", dark: false)
#tag(206, "Syntax  ·  Work with text", dark: false)
#rail(((45, false),(46, false),(47, false),(48, false),(49, false),(50, true),))

#foot(50)

#mast("043   /   Parse external input", "Require a complete integer", 51)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(52, "Also  ·  Measure a numeric prefix", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, true),(52, false),(53, false),(54, false),(55, false),(56, false),))

#foot(51)

#mast("044   /   Parse external input", "Measure a numeric prefix", 52)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(53, "Also  ·  Match an entire shape", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, false),(52, true),(53, false),(54, false),(55, false),(56, false),))

#foot(52)

#mast("045   /   Parse external input", "Match an entire shape", 53)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(45, "Also  ·  Split only once", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, false),(52, false),(53, true),(54, false),(55, false),(56, false),))

#foot(53)

#mast("046   /   Parse external input", "Parse a closed vocabulary", 54)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(22, "Also  ·  Index by a meaningful name", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, false),(52, false),(53, false),(54, true),(55, false),(56, false),))

#foot(54)

#mast("047   /   Parse external input", "Read a quoted row", 55)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(102, "Also  ·  Read lines from a stream", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, false),(52, false),(53, false),(54, false),(55, true),(56, false),))

#foot(55)

#mast("048   /   Parse external input", "Inspect a JSON value", 56)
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
#tag(143, "Choose  ·  Must the integer consume the field?", dark: true)
#tag(165, "Write  ·  Accept only whole dimensions", dark: false)
#tag(105, "Also  ·  Decode a typed record", dark: false)
#tag(207, "Syntax  ·  Parse external input", dark: false)
#rail(((51, false),(52, false),(53, false),(54, false),(55, false),(56, true),))

#foot(56)

#mast("049   /   Handle missing data and errors", "Return a possible index", 57)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(33, "Also  ·  Separate absence from zero", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, true),(58, false),(59, false),(60, false),(61, false),(62, false),))

#foot(57)

#mast("050   /   Handle missing data and errors", "Transform only a present value", 58)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(39, "Also  ·  Project each item", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, false),(58, true),(59, false),(60, false),(61, false),(62, false),))

#foot(58)

#mast("051   /   Handle missing data and errors", "Raise a domain error", 59)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(62, "Also  ·  Check a procedure's error contract", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, false),(58, false),(59, true),(60, false),(61, false),(62, false),))

#foot(59)

#mast("052   /   Handle missing data and errors", "Add context and rethrow", 60)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(61, "Also  ·  Clean up on early exit", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, false),(58, false),(59, false),(60, true),(61, false),(62, false),))

#foot(60)

#mast("053   /   Handle missing data and errors", "Clean up on early exit", 61)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(101, "Also  ·  Round-trip a temporary file", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, false),(58, false),(59, false),(60, false),(61, true),(62, false),))

#foot(61)

#mast("054   /   Handle missing data and errors", "Check a procedure's error contract", 62)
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
#tag(144, "Choose  ·  Does the caller need a reason?", dark: true)
#tag(166, "Write  ·  Keep zero and reject bad input", dark: false)
#tag(19, "Also  ·  Pick an overload by type", dark: false)
#tag(208, "Syntax  ·  Handle missing data and errors", dark: false)
#rail(((57, false),(58, false),(59, false),(60, false),(61, false),(62, true),))

#foot(62)

#mast("055   /   Control sharing and lifetime", "Share an object by identity", 63)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(21, "Also  ·  Copy a value object", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, true),(64, false),(65, false),(66, false),(67, false),(68, false),))

#foot(63)

#mast("056   /   Control sharing and lifetime", "Find sharing inside a copy", 64)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(31, "Also  ·  Copy a sequence of strings", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, false),(64, true),(65, false),(66, false),(67, false),(68, false),))

#foot(64)

#mast("057   /   Control sharing and lifetime", "Return a writable slot", 65)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(34, "Also  ·  Append to a bucket", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, false),(64, false),(65, true),(66, false),(67, false),(68, false),))

#foot(65)

#mast("058   /   Control sharing and lifetime", "Expose a read-only field", 66)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(65, "Also  ·  Return a writable slot", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, false),(64, false),(65, false),(66, true),(67, false),(68, false),))

#foot(66)

#mast("059   /   Control sharing and lifetime", "Hand a buffer to a sink", 67)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(68, "Also  ·  Observe scope destruction", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, false),(64, false),(65, false),(66, false),(67, true),(68, false),))

#foot(67)

#mast("060   /   Control sharing and lifetime", "Observe scope destruction", 68)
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
#tag(145, "Choose  ·  Do copies share identity?", dark: true)
#tag(167, "Write  ·  Make a separate counter", dark: false)
#tag(61, "Also  ·  Clean up on early exit", dark: false)
#tag(209, "Syntax  ·  Control sharing and lifetime", dark: false)
#rail(((63, false),(64, false),(65, false),(66, false),(67, false),(68, true),))

#foot(68)

#mast("061   /   Stream and schedule items", "Yield values on demand", 69)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(41, "Also  ·  Start a running total", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, true),(70, false),(71, false),(72, false),(73, false),(74, false),))

#foot(69)

#mast("062   /   Stream and schedule items", "Yield positions with values", 70)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(12, "Also  ·  Stop at a sentinel", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, false),(70, true),(71, false),(72, false),(73, false),(74, false),))

#foot(70)

#mast("063   /   Stream and schedule items", "Resume a saved iterator", 71)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(76, "Also  ·  Keep state between calls", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, false),(70, false),(71, true),(72, false),(73, false),(74, false),))

#foot(71)

#mast("064   /   Stream and schedule items", "Drain a queue in order", 72)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(29, "Also  ·  Remove a slot", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, false),(70, false),(71, false),(72, true),(73, false),(74, false),))

#foot(72)

#mast("065   /   Stream and schedule items", "Stop a nested search", 73)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(57, "Also  ·  Return a possible index", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, false),(70, false),(71, false),(72, false),(73, true),(74, false),))

#foot(73)

#mast("066   /   Stream and schedule items", "Pull the smallest priority", 74)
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
#tag(146, "Choose  ·  Who controls the next step?", dark: true)
#tag(168, "Write  ·  Service the oldest request", dark: false)
#tag(42, "Also  ·  Break ties in a ranking", dark: false)
#tag(210, "Syntax  ·  Stream and schedule items", dark: false)
#rail(((69, false),(70, false),(71, false),(72, false),(73, false),(74, true),))

#foot(74)

#mast("067   /   Pass behavior to code", "Accept a predicate", 75)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(44, "Also  ·  Ask whether any item fails", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, true),(76, false),(77, false),(78, false),(79, false),(80, false),))

#foot(75)

#mast("068   /   Pass behavior to code", "Keep state between calls", 76)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(71, "Also  ·  Resume a saved iterator", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, false),(76, true),(77, false),(78, false),(79, false),(80, false),))

#foot(76)

#mast("069   /   Pass behavior to code", "Freeze each loop value", 77)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(76, "Also  ·  Keep state between calls", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, false),(76, false),(77, true),(78, false),(79, false),(80, false),))

#foot(77)

#mast("070   /   Pass behavior to code", "Pass a trailing code block", 78)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(89, "Also  ·  Wrap a block of statements", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, false),(76, false),(77, false),(78, true),(79, false),(80, false),))

#foot(78)

#mast("071   /   Pass behavior to code", "Write a short transformation", 79)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(39, "Also  ·  Project each item", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, false),(76, false),(77, false),(78, false),(79, true),(80, false),))

#foot(79)

#mast("072   /   Pass behavior to code", "Dispatch on runtime type", 80)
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
#tag(147, "Choose  ·  What must callbacks remember?", dark: true)
#tag(169, "Write  ·  Remember a running total", dark: false)
#tag(25, "Also  ·  Attach data to each case", dark: false)
#tag(211, "Syntax  ·  Pass behavior to code", dark: false)
#rail(((75, false),(76, false),(77, false),(78, false),(79, false),(80, true),))

#foot(80)

#mast("073   /   Reuse code across types", "Tie inputs to one type", 81)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(24, "Also  ·  Keep units distinct", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, true),(82, false),(83, false),(84, false),(85, false),(86, false),))

#foot(81)

#mast("074   /   Reuse code across types", "Restrict a numeric operation", 82)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(85, "Also  ·  Require an operation", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, false),(82, true),(83, false),(84, false),(85, false),(86, false),))

#foot(82)

#mast("075   /   Reuse code across types", "Pass a type as an argument", 83)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(27, "Also  ·  Reserve room or create slots", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, false),(82, false),(83, true),(84, false),(85, false),(86, false),))

#foot(83)

#mast("076   /   Reuse code across types", "Make a size part of the type", 84)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(87, "Also  ·  Precompute a lookup", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, false),(82, false),(83, false),(84, true),(85, false),(86, false),))

#foot(84)

#mast("077   /   Reuse code across types", "Require an operation", 85)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(82, "Also  ·  Restrict a numeric operation", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, false),(82, false),(83, false),(84, false),(85, true),(86, false),))

#foot(85)

#mast("078   /   Reuse code across types", "Specialize a branch", 86)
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
#tag(148, "Choose  ·  What connects the inputs?", dark: true)
#tag(170, "Write  ·  Return a generic endpoint", dark: false)
#tag(90, "Also  ·  Probe an expression", dark: false)
#tag(212, "Syntax  ·  Reuse code across types", dark: false)
#rail(((81, false),(82, false),(83, false),(84, false),(85, false),(86, true),))

#foot(86)

#mast("079   /   Run code at compile time", "Precompute a lookup", 87)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(84, "Also  ·  Make a size part of the type", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, true),(88, false),(89, false),(90, false),(91, false),(92, false),))

#foot(87)

#mast("080   /   Run code at compile time", "Evaluate an expression once", 88)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(91, "Also  ·  Inspect a syntax tree", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, false),(88, true),(89, false),(90, false),(91, false),(92, false),))

#foot(88)

#mast("081   /   Run code at compile time", "Wrap a block of statements", 89)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(78, "Also  ·  Pass a trailing code block", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, false),(88, false),(89, true),(90, false),(91, false),(92, false),))

#foot(89)

#mast("082   /   Run code at compile time", "Probe an expression", 90)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(86, "Also  ·  Specialize a branch", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, false),(88, false),(89, false),(90, true),(91, false),(92, false),))

#foot(90)

#mast("083   /   Run code at compile time", "Inspect a syntax tree", 91)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(88, "Also  ·  Evaluate an expression once", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, false),(88, false),(89, false),(90, false),(91, true),(92, false),))

#foot(91)

#mast("084   /   Run code at compile time", "Select a build setting", 92)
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
#tag(149, "Choose  ·  What should the compiler produce?", dark: true)
#tag(171, "Write  ·  Evaluate a supplied call once", dark: false)
#tag(93, "Also  ·  Export a small API", dark: false)
#tag(213, "Syntax  ·  Run code at compile time", dark: false)
#rail(((87, false),(88, false),(89, false),(90, false),(91, false),(92, true),))

#foot(92)

#mast("085   /   Organize and test modules", "Export a small API", 93)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(94, "Also  ·  Control visible names", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, true),(94, false),(95, false),(96, false),(97, false),(98, false),))

#foot(93)

#mast("086   /   Organize and test modules", "Control visible names", 94)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(51, "Also  ·  Require a complete integer", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, false),(94, true),(95, false),(96, false),(97, false),(98, false),))

#foot(94)

#mast("087   /   Organize and test modules", "Hide writable fields", 95)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(17, "Also  ·  Update only on success", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, false),(94, false),(95, true),(96, false),(97, false),(98, false),))

#foot(95)

#mast("088   /   Organize and test modules", "Re-export a dependency", 96)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(93, "Also  ·  Export a small API", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, false),(94, false),(95, false),(96, true),(97, false),(98, false),))

#foot(96)

#mast("089   /   Organize and test modules", "Check runnable documentation", 97)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(98, "Also  ·  Test boundary cases", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, false),(94, false),(95, false),(96, false),(97, true),(98, false),))

#foot(97)

#mast("090   /   Organize and test modules", "Test boundary cases", 98)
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
#tag(150, "Choose  ·  What belongs to the public API?", dark: true)
#tag(172, "Write  ·  Test both ends of a range", dark: false)
#tag(87, "Also  ·  Precompute a lookup", dark: false)
#tag(214, "Syntax  ·  Organize and test modules", dark: false)
#rail(((93, false),(94, false),(95, false),(96, false),(97, false),(98, true),))

#foot(98)

#mast("091   /   Use files and arguments", "Read a command line", 99)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(54, "Also  ·  Parse a closed vocabulary", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, true),(100, false),(101, false),(102, false),(103, false),(104, false),))

#foot(99)

#mast("092   /   Use files and arguments", "Separate a filename", 100)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(46, "Also  ·  Locate the final delimiter", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, false),(100, true),(101, false),(102, false),(103, false),(104, false),))

#foot(100)

#mast("093   /   Use files and arguments", "Round-trip a temporary file", 101)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(103, "Also  ·  Process a file one line at a time", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, false),(100, false),(101, true),(102, false),(103, false),(104, false),))

#foot(101)

#mast("094   /   Use files and arguments", "Read lines from a stream", 102)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(55, "Also  ·  Read a quoted row", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, false),(100, false),(101, false),(102, true),(103, false),(104, false),))

#foot(102)

#mast("095   /   Use files and arguments", "Process a file one line at a time", 103)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(101, "Also  ·  Round-trip a temporary file", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, false),(100, false),(101, false),(102, false),(103, true),(104, false),))

#foot(103)

#mast("096   /   Use files and arguments", "Handle a failed open", 104)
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
#tag(151, "Choose  ·  Is the input already a path?", dark: true)
#tag(173, "Write  ·  Count blank records too", dark: false)
#tag(61, "Also  ·  Clean up on early exit", dark: false)
#tag(215, "Syntax  ·  Use files and arguments", dark: false)
#rail(((99, false),(100, false),(101, false),(102, false),(103, false),(104, true),))

#foot(104)

#mast("097   /   Exchange data and measure time", "Decode a typed record", 105)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(56, "Also  ·  Inspect a JSON value", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, true),(106, false),(107, false),(108, false),(109, false),(110, false),))

#foot(105)

#mast("098   /   Exchange data and measure time", "Encode nested values", 106)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(105, "Also  ·  Decode a typed record", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, false),(106, true),(107, false),(108, false),(109, false),(110, false),))

#foot(106)

#mast("099   /   Exchange data and measure time", "Read a configuration key", 107)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(54, "Also  ·  Parse a closed vocabulary", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, false),(106, false),(107, true),(108, false),(109, false),(110, false),))

#foot(107)

#mast("100   /   Exchange data and measure time", "Represent an instant in UTC", 108)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(109, "Also  ·  Subtract two instants", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, false),(106, false),(107, false),(108, true),(109, false),(110, false),))

#foot(108)

#mast("101   /   Exchange data and measure time", "Subtract two instants", 109)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(110, "Also  ·  Check an elapsed budget", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, false),(106, false),(107, false),(108, false),(109, true),(110, false),))

#foot(109)

#mast("102   /   Exchange data and measure time", "Check an elapsed budget", 110)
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
#tag(152, "Choose  ·  Which way does the conversion run?", dark: true)
#tag(174, "Write  ·  Enforce a fractional deadline", dark: false)
#tag(108, "Also  ·  Represent an instant in UTC", dark: false)
#tag(216, "Syntax  ·  Exchange data and measure time", dark: false)
#rail(((105, false),(106, false),(107, false),(108, false),(109, false),(110, true),))

#foot(110)

#mast("103   /   Coordinate asynchronous work", "Wait at the outer boundary", 111)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(112, "Also  ·  Collect two pending results", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, true),(112, false),(113, false),(114, false),(115, false),(116, false),))

#foot(111)

#mast("104   /   Coordinate asynchronous work", "Collect two pending results", 112)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(113, "Also  ·  Observe an asynchronous failure", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, false),(112, true),(113, false),(114, false),(115, false),(116, false),))

#foot(112)

#mast("105   /   Coordinate asynchronous work", "Observe an asynchronous failure", 113)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(60, "Also  ·  Add context and rethrow", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, false),(112, false),(113, true),(114, false),(115, false),(116, false),))

#foot(113)

#mast("106   /   Coordinate asynchronous work", "Wait for a worker thread", 114)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(115, "Also  ·  Count across threads", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, false),(112, false),(113, false),(114, true),(115, false),(116, false),))

#foot(114)

#mast("107   /   Coordinate asynchronous work", "Count across threads", 115)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(116, "Also  ·  Protect a pair of updates", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, false),(112, false),(113, false),(114, false),(115, true),(116, false),))

#foot(115)

#mast("108   /   Coordinate asynchronous work", "Protect a pair of updates", 116)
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
#tag(153, "Choose  ·  Where is the waiting?", dark: true)
#tag(175, "Write  ·  Preserve request order", dark: false)
#tag(115, "Also  ·  Count across threads", dark: false)
#tag(217, "Syntax  ·  Coordinate asynchronous work", dark: false)
#rail(((111, false),(112, false),(113, false),(114, false),(115, false),(116, true),))

#foot(116)

#mast("109   /   Calculate within bounds", "Widen before adding", 117)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(118, "Also  ·  Check a length before adding", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, true),(118, false),(119, false),(120, false),(121, false),(122, false),))

#foot(117)

#mast("110   /   Calculate within bounds", "Check a length before adding", 118)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(26, "Also  ·  Validate a bounded integer", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, false),(118, true),(119, false),(120, false),(121, false),(122, false),))

#foot(118)

#mast("111   /   Calculate within bounds", "Round a negative measurement", 119)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(14, "Also  ·  Split seconds into parts", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, false),(118, false),(119, true),(120, false),(121, false),(122, false),))

#foot(119)

#mast("112   /   Calculate within bounds", "Compare approximate readings", 120)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(119, "Also  ·  Round a negative measurement", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, false),(118, false),(119, false),(120, true),(121, false),(122, false),))

#foot(120)

#mast("113   /   Calculate within bounds", "Unpack two bytes explicitly", 121)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(117, "Also  ·  Widen before adding", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, false),(118, false),(119, false),(120, false),(121, true),(122, false),))

#foot(121)

#mast("114   /   Calculate within bounds", "Wrap a cursor backwards", 122)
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
#tag(154, "Choose  ·  Can the intermediate value fit?", dark: true)
#tag(176, "Write  ·  Add two byte counts", dark: false)
#tag(72, "Also  ·  Drain a queue in order", dark: false)
#tag(218, "Syntax  ·  Calculate within bounds", dark: false)
#rail(((117, false),(118, false),(119, false),(120, false),(121, false),(122, true),))

#foot(122)

#mast("115   /   Reshape collections", "Construct while filtering", 123)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(40, "Also  ·  Keep matching elements", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, true),(124, false),(125, false),(126, false),(127, false),(128, false),))

#foot(123)

#mast("116   /   Reshape collections", "Pair parallel columns", 124)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(70, "Also  ·  Yield positions with values", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, false),(124, true),(125, false),(126, false),(127, false),(128, false),))

#foot(124)

#mast("117   /   Reshape collections", "Initialize independent cells", 125)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(64, "Also  ·  Find sharing inside a copy", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, false),(124, false),(125, true),(126, false),(127, false),(128, false),))

#foot(125)

#mast("118   /   Reshape collections", "Reverse a copy or the source", 126)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(31, "Also  ·  Copy a sequence of strings", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, false),(124, false),(125, false),(126, true),(127, false),(128, false),))

#foot(126)

#mast("119   /   Reshape collections", "Remove runs of repeated values", 127)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(37, "Also  ·  Keep the first occurrence", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, false),(124, false),(125, false),(126, false),(127, true),(128, false),))

#foot(127)

#mast("120   /   Reshape collections", "Sort by a derived key", 128)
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
#tag(155, "Choose  ·  How do rows arise?", dark: true)
#tag(177, "Write  ·  Refuse unequal column sizes", dark: false)
#tag(42, "Also  ·  Break ties in a ranking", dark: false)
#tag(219, "Syntax  ·  Reshape collections", dark: false)
#rail(((123, false),(124, false),(125, false),(126, false),(127, false),(128, true),))

#foot(128)

#mast("121   /   Define operations on a type", "Give a value a display spelling", 129)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(48, "Also  ·  Format a report row", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, true),(130, false),(131, false),(132, false),(133, false),(134, false),))

#foot(129)

#mast("122   /   Define operations on a type", "Expose indexed reads and writes", 130)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(65, "Also  ·  Return a writable slot", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, false),(130, true),(131, false),(132, false),(133, false),(134, false),))

#foot(130)

#mast("123   /   Define operations on a type", "Validate a property update", 131)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(95, "Also  ·  Hide writable fields", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, false),(130, false),(131, true),(132, false),(133, false),(134, false),))

#foot(131)

#mast("124   /   Define operations on a type", "Iterate over a custom range", 132)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(69, "Also  ·  Yield values on demand", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, false),(130, false),(131, false),(132, true),(133, false),(134, false),))

#foot(132)

#mast("125   /   Define operations on a type", "Support indexed traversal", 133)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(132, "Also  ·  Iterate over a custom range", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, false),(130, false),(131, false),(132, false),(133, true),(134, false),))

#foot(133)

#mast("126   /   Define operations on a type", "Define identity for a lookup", 134)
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
#tag(156, "Choose  ·  Which write syntax fits?", dark: true)
#tag(178, "Write  ·  Format coordinates consistently", dark: false)
#tag(33, "Also  ·  Separate absence from zero", dark: false)
#tag(220, "Syntax  ·  Define operations on a type", dark: false)
#rail(((129, false),(130, false),(131, false),(132, false),(133, false),(134, true),))

#foot(134)

#mast("Decisions", "Choose an approach", 135)
#text("Pick a task, compare the two approaches and follow either link to a complete program.")

#tag(136, "01   Bind values and branch", dark: false)
#tag(137, "02   Design a procedure", dark: false)
#tag(138, "03   Model records and states", dark: false)
#tag(139, "04   Edit a sequence", dark: false)
#tag(140, "05   Look up and group data", dark: false)
#tag(141, "06   Transform and order data", dark: false)
#tag(142, "07   Work with text", dark: false)
#tag(143, "08   Parse external input", dark: false)
#tag(144, "09   Handle missing data and errors", dark: false)
#tag(145, "10   Control sharing and lifetime", dark: false)
#tag(146, "11   Stream and schedule items", dark: false)
#tag(147, "12   Pass behavior to code", dark: false)
#tag(148, "13   Reuse code across types", dark: false)
#tag(149, "14   Run code at compile time", dark: false)
#tag(150, "15   Organize and test modules", dark: false)
#tag(151, "16   Use files and arguments", dark: false)
#tag(152, "17   Exchange data and measure time", dark: false)
#tag(153, "18   Coordinate asynchronous work", dark: false)
#tag(154, "19   Calculate within bounds", dark: false)
#tag(155, "20   Reshape collections", dark: false)
#tag(156, "21   Define operations on a type", dark: false)

#foot(135)

#mast("Choose  /  01", "Bind values and branch", 136)
#bar("Can the value change?")
#tag(9, "Keep a starting balance", dark: false)
#text("Bind a runtime snapshot with ")#word("let")#text("; use ")#word("var")#text(" to update the slot.")

#tag(87, "Precompute a lookup", dark: false)
#text("Use ")#word("const")#text(" when the compiler must compute the initializer.")

#bar("Which branch should win?")
#tag(10, "Choose a value lazily", dark: false)
#text("Use ")#word("if")#text(" for overlapping predicates where the first match wins.")

#tag(11, "Classify a status code", dark: false)
#text("Use ")#word("case")#text(" for separate alternatives of one selector.")

#bar("Who advances the cursor?")
#tag(12, "Stop at a sentinel", dark: false)
#text("Use ")#word("for")#text(" to visit an existing sequence and stop on a sentinel.")

#tag(13, "Walk up to a boundary", dark: false)
#text("Keep a ")#word("while")#text(" cursor when its final position is itself a result.")

#tag(135, "All decisions", dark: true)

#foot(136)

#mast("Choose  /  02", "Design a procedure", 137)
#bar("How should data leave a call?")
#tag(16, "Return two named results", dark: false)
#text("Return a named tuple for two new values.")

#tag(17, "Update only on success", dark: false)
#text("Take a ")#word("var")#text(" parameter when the caller's existing slot must change.")

#bar("Where do the arguments come from?")
#tag(18, "Read arrays and sequences", dark: false)
#text("Use ")#word("openArray")#text(" to read a buffer the caller already has.")

#tag(20, "Accept a list of arguments", dark: false)
#text("Use ")#word("varargs")#text(" for a list of separate call-site expressions.")

#bar("Does behavior depend on type?")
#tag(19, "Pick an overload by type", dark: false)
#text("Overload when each type needs a different implementation.")

#tag(81, "Tie inputs to one type", dark: false)
#text("Use a generic procedure when one implementation serves several types.")

#tag(135, "All decisions", dark: true)

#foot(137)

#mast("Choose  /  03", "Model records and states", 138)
#bar("One state or several?")
#tag(22, "Index by a meaningful name", dark: false)
#text("Store a single enum value for mutually exclusive states.")

#tag(23, "Combine small sets of flags", dark: false)
#text("Use a ")#word("set")#text(" of enum members for independently selectable rights.")

#bar("Which numbers are interchangeable?")
#tag(24, "Keep units distinct", dark: false)
#text("Choose ")#word("distinct")#text(" for units that must not mix implicitly.")

#tag(26, "Validate a bounded integer", dark: false)
#text("Choose a ")#word("range")#text(" to bound the values of one ordinal domain.")

#bar("Which fields always exist?")
#tag(21, "Copy a value object", dark: false)
#text("A plain object keeps the same fields for every instance.")

#tag(25, "Attach data to each case", dark: false)
#text("A case object associates different payloads with each tag.")

#tag(135, "All decisions", dark: true)

#foot(138)

#mast("Choose  /  04", "Edit a sequence", 139)
#bar("Do slots already exist?")
#tag(27, "Reserve room or create slots", dark: false)
#text("Use ")#word("newSeqOfCap")#text(" to reserve for later appends.")

#tag(32, "Reuse a working buffer", dark: false)
#text("Use ")#word("setLen")#text(" to change the count of addressable elements.")

#bar("Should the source change?")
#tag(30, "Write through the loop variable", dark: false)
#text("Write through ")#word("mitems")#text(" for an in-place update of existing elements.")

#tag(31, "Copy a sequence of strings", dark: false)
#text("Make an independent value copy before changing a draft.")

#bar("Does a window need to survive?")
#tag(18, "Read arrays and sequences", dark: false)
#text("Pass ")#word("toOpenArray")#text(" directly to a consumer for a temporary read.")

#tag(28, "Cut a middle section", dark: false)
#text("Slice a sequence when the selected values must outlive the call.")

#tag(135, "All decisions", dark: true)

#foot(139)

#mast("Choose  /  05", "Look up and group data", 140)
#bar("What does a missing key mean?")
#tag(33, "Separate absence from zero", dark: false)
#text("Check ")#word("hasKey")#text(" when absence and a stored zero must differ.")

#tag(35, "Count repeated words", dark: false)
#text("A ")#word("CountTable")#text(" supplies zero for an unseen item.")

#bar("Does lookup change the table?")
#tag(34, "Append to a bucket", dark: false)
#text("Use ")#word("mgetOrPut")#text(" to obtain or create a writable bucket.")

#tag(38, "Remove and retrieve a key", dark: false)
#text("Use ")#word("pop")#text(" to retrieve an existing value and consume the entry.")

#bar("What determines display order?")
#tag(36, "Preserve insertion order", dark: false)
#text("Iterate an ")#word("OrderedTable")#text(" to retain first insertion order.")

#tag(37, "Keep the first occurrence", dark: false)
#text("Iterate the source and use a hash set only to suppress repeats.")

#tag(135, "All decisions", dark: true)

#foot(140)

#mast("Choose  /  06", "Transform and order data", 141)
#bar("How many outputs per input?")
#tag(39, "Project each item", dark: false)
#text("Use ")#word("mapIt")#text(" for exactly one result per source item.")

#tag(40, "Keep matching elements", dark: false)
#text("Use ")#word("filterIt")#text(" when a rejected item should disappear.")

#bar("Can the traversal end early?")
#tag(41, "Start a running total", dark: false)
#text("Use a seeded ")#word("foldl")#text(" to combine every value into one result.")

#tag(44, "Ask whether any item fails", dark: false)
#text("Use ")#word("anyIt")#text(" or ")#word("allIt")#text(" for a decision that may finish early.")

#bar("Is the data already ordered?")
#tag(42, "Break ties in a ranking", dark: false)
#text("Use a comparator to establish a consistent ranking.")

#tag(43, "Locate a sorted interval", dark: false)
#text("Find duplicate boundaries only after establishing the matching order.")

#tag(135, "All decisions", dark: true)

#foot(141)

#mast("Choose  /  07", "Work with text", 142)
#bar("Which delimiter matters?")
#tag(45, "Split only once", dark: false)
#text("Limit ")#word("split")#text(" to one cut when the value can contain separators.")

#tag(46, "Locate the final delimiter", dark: false)
#text("Use ")#word("rfind")#text(" when the final delimiter introduces the wanted suffix.")

#bar("What does a position count?")
#tag(49, "Distinguish bytes and runes", dark: false)
#text("A string index addresses a byte, suitable for ASCII separators.")

#tag(50, "Walk Unicode code points", dark: false)
#text("Iterate ")#word("runes")#text(" when one step should consume a UTF-8 code point.")

#bar("How fixed is the output shape?")
#tag(20, "Accept a list of arguments", dark: false)
#text("Use ")#word("join")#text(" for any number of uniformly separated pieces.")

#tag(48, "Format a report row", dark: false)
#text("Use ")#word("fmt")#text(" when positions have specific widths or precision.")

#tag(135, "All decisions", dark: true)

#foot(142)

#mast("Choose  /  08", "Parse external input", 143)
#bar("Must the integer consume the field?")
#tag(51, "Require a complete integer", dark: false)
#text("Use ")#word("strutils.parseInt")#text(" for a complete integer.")

#tag(52, "Measure a numeric prefix", dark: false)
#text("Use ")#word("parseutils.parseInt")#text(" for a numeric prefix followed by a unit.")

#bar("Is the grammar fixed?")
#tag(53, "Match an entire shape", dark: false)
#text("Use ")#word("scanf")#text(" with ")#word("$.")#text(" to enforce an exact small pattern.")

#tag(55, "Read a quoted row", dark: false)
#text("Use a CSV parser when quoting can hide separators or line breaks.")

#bar("How stable is the schema?")
#tag(56, "Inspect a JSON value", dark: false)
#text("Inspect a ")#word("JsonNode")#text(" when the shape needs a runtime decision.")

#tag(105, "Decode a typed record", dark: false)
#text("Decode a known structure with ")#word("jsonTo")#text(" and validate its domain.")

#tag(135, "All decisions", dark: true)

#foot(143)

#mast("Choose  /  09", "Handle missing data and errors", 144)
#bar("Does the caller need a reason?")
#tag(57, "Return a possible index", dark: false)
#text("Return an ")#word("Option")#text(" for an ordinary miss.")

#tag(25, "Attach data to each case", dark: false)
#text("Return a case object when each failure needs a payload.")

#bar("Where should recovery happen?")
#tag(60, "Add context and rethrow", dark: false)
#text("Rethrow after adding context when only a caller can decide.")

#tag(62, "Check a procedure's error contract", dark: false)
#text("Handle the exception here to meet an empty ")#word("raises")#text(" list.")

#bar("Does the resource have an owner?")
#tag(61, "Clean up on early exit", dark: false)
#text("Register ")#word("defer")#text(" for a single local scope.")

#tag(68, "Observe scope destruction", dark: false)
#text("Use destruction hooks only with a complete value ownership policy.")

#tag(135, "All decisions", dark: true)

#foot(144)

#mast("Choose  /  10", "Control sharing and lifetime", 145)
#bar("Do copies share identity?")
#tag(21, "Copy a value object", dark: false)
#text("Copy an object with value fields for independent records.")

#tag(63, "Share an object by identity", dark: false)
#text("Copy a ")#word("ref")#text(" when both paths must observe the same object.")

#bar("May a caller assign through the result?")
#tag(65, "Return a writable slot", dark: false)
#text("Return ")#word("var")#text(" to expose a stable writable slot.")

#tag(66, "Expose a read-only field", dark: false)
#text("Return ")#word("lent")#text(" to permit inspection through a read-only path.")

#bar("Is the previous owner still needed?")
#tag(31, "Copy a sequence of strings", dark: false)
#text("Keep an ordinary value copy to preserve the source.")

#tag(67, "Hand a buffer to a sink", dark: false)
#text("Use a ")#word("sink")#text(" parameter for a value the callee intends to retain.")

#tag(135, "All decisions", dark: true)

#foot(145)

#mast("Choose  /  11", "Stream and schedule items", 146)
#bar("Who controls the next step?")
#tag(69, "Yield values on demand", dark: false)
#text("Use an inline iterator for direct ")#word("for")#text(" traversal.")

#tag(71, "Resume a saved iterator", dark: false)
#text("Keep a closure iterator when calls must resume a saved position.")

#bar("Which queued item comes first?")
#tag(72, "Drain a queue in order", dark: false)
#text("Insert at the tail and pop at the head for arrival order.")

#tag(74, "Pull the smallest priority", dark: false)
#text("Use a heap when the next job is the minimum by a priority key.")

#bar("Where should a match stop the search?")
#tag(12, "Stop at a sentinel", dark: false)
#word("break")#text(" leaves the innermost loop.")

#tag(73, "Stop a nested search", dark: false)
#word("break search")#text(" exits a named block including all nested loops.")

#tag(135, "All decisions", dark: true)

#foot(146)

#mast("Choose  /  12", "Pass behavior to code", 147)
#bar("What must callbacks remember?")
#tag(76, "Keep state between calls", dark: false)
#text("Capture a shared counter for a running history.")

#tag(77, "Freeze each loop value", dark: false)
#text("Use ")#word("capture")#text(" to preserve one binding per delayed action.")

#bar("How long is the callback?")
#tag(79, "Write a short transformation", dark: false)
#text("An arrow works well for a short expression with an inferred input.")

#tag(78, "Pass a trailing code block", dark: false)
#text("Use a trailing ")#word("do")#text(" block when an API expects a multi-line action.")

#bar("Who chooses the implementation?")
#tag(75, "Accept a predicate", dark: false)
#text("Pass a predicate when the caller selects a policy.")

#tag(80, "Dispatch on runtime type", dark: false)
#text("Use a ")#word("method")#text(" for selection by the runtime object type.")

#tag(135, "All decisions", dark: true)

#foot(147)

#mast("Choose  /  13", "Reuse code across types", 148)
#bar("What connects the inputs?")
#tag(81, "Tie inputs to one type", dark: false)
#text("Use a shared ")#word("T")#text(" when several positions must agree.")

#tag(82, "Restrict a numeric operation", dark: false)
#text("Add a type class to restrict the family of possible types.")

#bar("Is the argument a type or a value?")
#tag(83, "Pass a type as an argument", dark: false)
#text("Accept ")#word("typedesc")#text(" to select a result element type.")

#tag(84, "Make a size part of the type", dark: false)
#text("Accept a static integer when it determines an array's shape.")

#bar("Is an operation required?")
#tag(85, "Require an operation", dark: false)
#text("A concept rejects a type without the required operation.")

#tag(90, "Probe an expression", dark: false)
#text("Probe with ")#word("compiles")#text(" when a fallback implementation is useful.")

#tag(135, "All decisions", dark: true)

#foot(148)

#mast("Choose  /  14", "Run code at compile time", 149)
#bar("What should the compiler produce?")
#tag(87, "Precompute a lookup", dark: false)
#text("A ")#word("const")#text(" initializer computes a value.")

#tag(91, "Inspect a syntax tree", dark: false)
#text("A macro constructs syntax that replaces its invocation.")

#bar("Should the argument run once?")
#tag(88, "Evaluate an expression once", dark: false)
#text("Bind a template input locally before using it twice.")

#tag(89, "Wrap a block of statements", dark: false)
#text("Accept an ")#word("untyped")#text(" body to control where the block runs.")

#bar("Where does a build choice come from?")
#tag(86, "Specialize a branch", dark: false)
#text("Use ")#word("when")#text(" on a known type for a specialization.")

#tag(92, "Select a build setting", dark: false)
#text("Use ")#word("booldefine")#text(" for a setting chosen by the build command.")

#tag(135, "All decisions", dark: true)

#foot(149)

#mast("Choose  /  15", "Organize and test modules", 150)
#bar("What belongs to the public API?")
#tag(95, "Hide writable fields", dark: false)
#text("Export a getter to keep a field private.")

#tag(96, "Re-export a dependency", dark: false)
#text("Re-export a dependency when clients should use its vocabulary.")

#bar("How many names should be visible?")
#tag(93, "Export a small API", dark: false)
#text("Import the module to access its public interface.")

#tag(94, "Control visible names", dark: false)
#text("Use ")#word("from")#text(" for selected names or a module alias for qualification.")

#bar("Who should run the example?")
#tag(97, "Check runnable documentation", dark: false)
#text("Place a public example in ")#word("runnableExamples")#text(" for documentation.")

#tag(98, "Test boundary cases", dark: false)
#text("Run a boundary table as a separate executable check.")

#tag(135, "All decisions", dark: true)

#foot(150)

#mast("Choose  /  16", "Use files and arguments", 151)
#bar("Is the input already a path?")
#tag(99, "Read a command line", dark: false)
#text("Separate options and positional arguments with ")#word("getopt")#text(".")

#tag(100, "Separate a filename", dark: false)
#text("Split a filename with ")#word("splitFile")#text(" to preserve dots in the stem.")

#bar("How much input belongs in memory?")
#tag(101, "Round-trip a temporary file", dark: false)
#text("Use ")#word("readFile")#text(" when the entire file is bounded and needed at once.")

#tag(103, "Process a file one line at a time", dark: false)
#text("Iterate ")#word("lines")#text(" for a running result over a large file.")

#bar("What should the test depend on?")
#tag(102, "Read lines from a stream", dark: false)
#text("A string stream covers line handling without a filesystem.")

#tag(104, "Handle a failed open", dark: false)
#text("A temporary directory exercises real open failures and cleanup.")

#tag(135, "All decisions", dark: true)

#foot(151)

#mast("Choose  /  17", "Exchange data and measure time", 152)
#bar("Which way does the conversion run?")
#tag(105, "Decode a typed record", dark: false)
#text("Decode an incoming tree into a typed record with ")#word("jsonTo")#text(".")

#tag(106, "Encode nested values", dark: false)
#text("Use ")#word("toJson")#text(" to build a tree and ")#word("$")#text(" to produce text.")

#bar("Which clock answers the question?")
#tag(108, "Represent an instant in UTC", dark: false)
#text("Use a UTC instant for an event timestamp.")

#tag(110, "Check an elapsed budget", dark: false)
#text("Use monotonic samples for a local elapsed-time budget.")

#bar("Do fractions affect a decision?")
#tag(109, "Subtract two instants", dark: false)
#text("Compare durations before discarding fractional seconds.")

#tag(14, "Split seconds into parts", dark: false)
#text("For a whole number of seconds, use ")#word("div")#text(" and ")#word("mod")#text(" for display.")

#tag(135, "All decisions", dark: true)

#foot(152)

#mast("Choose  /  18", "Coordinate asynchronous work", 153)
#bar("Where is the waiting?")
#tag(111, "Wait at the outer boundary", dark: false)
#text("Use ")#word("await")#text(" at a cooperative suspension point.")

#tag(114, "Wait for a worker thread", dark: false)
#text("Use a worker thread for code that must execute independently.")

#bar("What must finish first?")
#tag(112, "Collect two pending results", dark: false)
#text("Start independent futures before collecting them with ")#word("all")#text(".")

#tag(113, "Observe an asynchronous failure", dark: false)
#text("Observe completion inside a handler when failure changes the next step.")

#bar("How much state must change together?")
#tag(115, "Count across threads", dark: false)
#text("Use ")#word("fetchAdd")#text(" for one atomic counter.")

#tag(116, "Protect a pair of updates", dark: false)
#text("Use the same lock around all accesses to a related pair.")

#tag(135, "All decisions", dark: true)

#foot(153)

#mast("Choose  /  19", "Calculate within bounds", 154)
#bar("Can the intermediate value fit?")
#tag(117, "Widen before adding", dark: false)
#text("Widen before an arithmetic operation on two narrow inputs.")

#tag(118, "Check a length before adding", dark: false)
#text("Compare against remaining capacity when even a sum of machine integers might overflow.")

#bar("Which direction is down?")
#tag(119, "Round a negative measurement", dark: false)
#text("Use ")#word("floor")#text(" for a grid boundary at or below a floating coordinate.")

#tag(122, "Wrap a cursor backwards", dark: false)
#text("Use ")#word("floorMod")#text(" for a circular position with a positive integer period.")

#bar("Are values exact?")
#tag(120, "Compare approximate readings", dark: false)
#text("Choose a scale-appropriate tolerance for measured values.")

#tag(121, "Unpack two bytes explicitly", dark: false)
#text("Preserve exact bits and state the byte order for a packed integer.")

#tag(135, "All decisions", dark: true)

#foot(154)

#mast("Choose  /  20", "Reshape collections", 155)
#bar("How do rows arise?")
#tag(123, "Construct while filtering", dark: false)
#text("Use ")#word("collect")#text(" to filter and construct each output in one traversal.")

#tag(124, "Pair parallel columns", dark: false)
#text("Use ")#word("zip")#text(" for parallel columns, checking their lengths when required.")

#bar("Which copies should be independent?")
#tag(125, "Initialize independent cells", dark: false)
#text("Use ")#word("newSeqWith")#text(" to run a constructor separately for each slot.")

#tag(126, "Reverse a copy or the source", dark: false)
#text("Use ")#word("reversed")#text(" for a new ordering without changing the source.")

#bar("Are equal elements already grouped?")
#tag(127, "Remove runs of repeated values", dark: false)
#text("Use the sorted fast path of ")#word("deduplicate")#text(" only for sorted input.")

#tag(128, "Sort by a derived key", dark: false)
#text("Use ")#word("sortedByIt")#text(" to establish an explicit key order on a copy.")

#tag(135, "All decisions", dark: true)

#foot(155)

#mast("Choose  /  21", "Define operations on a type", 156)
#bar("Which write syntax fits?")
#tag(130, "Expose indexed reads and writes", dark: false)
#text("Define ")#word("[]=")#text(" for coordinates in an indexed collection.")

#tag(131, "Validate a property update", dark: false)
#text("Define a setter for a named property with a simple update policy.")

#bar("What will the loop consume?")
#tag(132, "Iterate over a custom range", dark: false)
#text("Define ")#word("items")#text(" to emit one element per iteration.")

#tag(133, "Support indexed traversal", dark: false)
#text("Define ")#word("pairs")#text(" to associate a meaningful position with each value.")

#bar("What defines a record?")
#tag(129, "Give a value a display spelling", dark: false)
#text("Use ")#word("$")#text(" to choose a useful display representation.")

#tag(134, "Define identity for a lookup", dark: false)
#text("Define equality and hashing together when identity omits a displayed field.")

#tag(135, "All decisions", dark: true)

#foot(156)

#mast("Practice", "Write the code", 157)
#text("Open ")#word("practice/01/work.nim")#text(" in the extracted example kit. Replace the error pragma with the missing body and run ")#word("nim c -r work.nim")#text(" from that folder. A passing run is silent. A failed check prints its case number.")

#tag(158, "01   Count partially filled crates", dark: false)
#tag(159, "02   Sum only valid readings", dark: false)
#tag(160, "03   Require every permission", dark: false)
#tag(161, "04   Drop just the first match", dark: false)
#tag(162, "05   Keep tags in arrival order", dark: false)
#tag(163, "06   Count a sorted run", dark: false)
#tag(164, "07   Take a setting's value", dark: false)
#tag(165, "08   Accept only whole dimensions", dark: false)
#tag(166, "09   Keep zero and reject bad input", dark: false)
#tag(167, "10   Make a separate counter", dark: false)
#tag(168, "11   Service the oldest request", dark: false)
#tag(169, "12   Remember a running total", dark: false)
#tag(170, "13   Return a generic endpoint", dark: false)
#tag(171, "14   Evaluate a supplied call once", dark: false)
#tag(172, "15   Test both ends of a range", dark: false)
#tag(173, "16   Count blank records too", dark: false)
#tag(174, "17   Enforce a fractional deadline", dark: false)
#tag(175, "18   Preserve request order", dark: false)
#tag(176, "19   Add two byte counts", dark: false)
#tag(177, "20   Refuse unequal column sizes", dark: false)
#tag(178, "21   Format coordinates consistently", dark: false)
#tag(179, "Compare solutions and near misses", dark: true)

#foot(157)

#mast("Write  /  01", "Count partially filled crates", 158)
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
#tag(10, "Review  ·  Choose a value lazily", dark: false)
#tag(179, "Show solution and near miss", dark: true)

#foot(158)

#mast("Write  /  02", "Sum only valid readings", 159)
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
#tag(18, "Review  ·  Read arrays and sequences", dark: false)
#tag(180, "Show solution and near miss", dark: true)

#foot(159)

#mast("Write  /  03", "Require every permission", 160)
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
#tag(23, "Review  ·  Combine small sets of flags", dark: false)
#tag(181, "Show solution and near miss", dark: true)

#foot(160)

#mast("Write  /  04", "Drop just the first match", 161)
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
#tag(29, "Review  ·  Remove a slot", dark: false)
#tag(182, "Show solution and near miss", dark: true)

#foot(161)

#mast("Write  /  05", "Keep tags in arrival order", 162)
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
#tag(37, "Review  ·  Keep the first occurrence", dark: false)
#tag(183, "Show solution and near miss", dark: true)

#foot(162)

#mast("Write  /  06", "Count a sorted run", 163)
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
#tag(43, "Review  ·  Locate a sorted interval", dark: false)
#tag(184, "Show solution and near miss", dark: true)

#foot(163)

#mast("Write  /  07", "Take a setting's value", 164)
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
#tag(45, "Review  ·  Split only once", dark: false)
#tag(185, "Show solution and near miss", dark: true)

#foot(164)

#mast("Write  /  08", "Accept only whole dimensions", 165)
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
#tag(53, "Review  ·  Match an entire shape", dark: false)
#tag(186, "Show solution and near miss", dark: true)

#foot(165)

#mast("Write  /  09", "Keep zero and reject bad input", 166)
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
#tag(57, "Review  ·  Return a possible index", dark: false)
#tag(187, "Show solution and near miss", dark: true)

#foot(166)

#mast("Write  /  10", "Make a separate counter", 167)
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
#tag(64, "Review  ·  Find sharing inside a copy", dark: false)
#tag(188, "Show solution and near miss", dark: true)

#foot(167)

#mast("Write  /  11", "Service the oldest request", 168)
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
#tag(72, "Review  ·  Drain a queue in order", dark: false)
#tag(189, "Show solution and near miss", dark: true)

#foot(168)

#mast("Write  /  12", "Remember a running total", 169)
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
#tag(76, "Review  ·  Keep state between calls", dark: false)
#tag(190, "Show solution and near miss", dark: true)

#foot(169)

#mast("Write  /  13", "Return a generic endpoint", 170)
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
#tag(81, "Review  ·  Tie inputs to one type", dark: false)
#tag(191, "Show solution and near miss", dark: true)

#foot(170)

#mast("Write  /  14", "Evaluate a supplied call once", 171)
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
#tag(88, "Review  ·  Evaluate an expression once", dark: false)
#tag(192, "Show solution and near miss", dark: true)

#foot(171)

#mast("Write  /  15", "Test both ends of a range", 172)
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
#tag(98, "Review  ·  Test boundary cases", dark: false)
#tag(193, "Show solution and near miss", dark: true)

#foot(172)

#mast("Write  /  16", "Count blank records too", 173)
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
#tag(102, "Review  ·  Read lines from a stream", dark: false)
#tag(194, "Show solution and near miss", dark: true)

#foot(173)

#mast("Write  /  17", "Enforce a fractional deadline", 174)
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
#tag(109, "Review  ·  Subtract two instants", dark: false)
#tag(195, "Show solution and near miss", dark: true)

#foot(174)

#mast("Write  /  18", "Preserve request order", 175)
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
#tag(112, "Review  ·  Collect two pending results", dark: false)
#tag(196, "Show solution and near miss", dark: true)

#foot(175)

#mast("Write  /  19", "Add two byte counts", 176)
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
#tag(117, "Review  ·  Widen before adding", dark: false)
#tag(197, "Show solution and near miss", dark: true)

#foot(176)

#mast("Write  /  20", "Refuse unequal column sizes", 177)
#listing("import std/[options, sequtils]\ntype Rows = seq[(int, int)]\nproc pair(a, b: seq[int]): Option[Rows] =\n  # Write the body here", dark: true)
#text("Pair two sequences by position. Return an empty option if the lengths differ. Two empty columns form a valid empty result.")

#listing("pair(@[], @[])", dark: false)
#output("some(newSeq[(int, int)]())", label: "Case 1")
#listing("pair(@[1], @[2])", dark: false)
#output("some(@[(1, 2)])", label: "Case 2")
#listing("pair(@[1], @[])", dark: false)
#output("none(Rows)", label: "Case 3")
#listing("pair(@[1], @[2, 3])", dark: false)
#output("none(Rows)", label: "Case 4")
#tag(124, "Review  ·  Pair parallel columns", dark: false)
#tag(198, "Show solution and near miss", dark: true)

#foot(177)

#mast("Write  /  21", "Format coordinates consistently", 178)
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
#tag(129, "Review  ·  Give a value a display spelling", dark: false)
#tag(199, "Show solution and near miss", dark: true)

#foot(178)

#mast("Answer  /  01", "Count partially filled crates", 179)
#listing("func crates(n: int): int =\n  if n == 0: 0 else: 1 + (n - 1) div 6", dark: true)
#text("Reserve one crate for the first item, then count the complete groups of six among the remaining items. The zero case needs no reservation.")

#bar("Near miss · replace the body")
#listing("  n div 6", dark: true)
#text("Counting only full crates loses every partial crate. Exact multiples hide the mistake.")

#listing("crates(1)", dark: false)
#output("1", label: "Case 2 needs")
#listing("crates(7)", dark: false)
#output("2", label: "Case 4 needs")
#tag(158, "Back to the problem", dark: false)
#tag(159, "Next problem", dark: false)

#foot(179)

#mast("Answer  /  02", "Sum only valid readings", 180)
#listing("func total(xs: openArray[int]): int =\n  for x in xs:\n    if x == -1: break\n    if x >= 0: result += x", dark: true)
#text("Handle the sentinel before applying the general filter. The implicit integer result starts at zero.")

#bar("Near miss · replace the body")
#listing("  for x in xs:\n    if x >= 0: result += x", dark: true)
#text("Treating minus one as just another invalid reading allows later entries into the sum.")

#listing("total([2, -1, 3])", dark: false)
#output("2", label: "Case 3 needs")
#listing("total([-1, 8])", dark: false)
#output("0", label: "Case 4 needs")
#tag(159, "Back to the problem", dark: false)
#tag(160, "Next problem", dark: false)

#foot(180)

#mast("Answer  /  03", "Require every permission", 181)
#listing("type Right = enum see, change, share\nfunc canEdit(r: set[Right]): bool =\n  {see, change} <= r", dark: true)
#text("The required set must be a subset of the supplied rights. Order is irrelevant.")

#bar("Near miss · replace the body")
#listing("  {see, change} == r", dark: true)
#text("Equality rejects a caller who has all required rights plus one more.")

#listing("canEdit({see, change, share})", dark: false)
#output("true", label: "Case 4 needs")
#tag(160, "Back to the problem", dark: false)
#tag(161, "Next problem", dark: false)

#foot(181)

#mast("Answer  /  04", "Drop just the first match", 182)
#listing("func drop(xs: seq[int]; n: int): seq[int] =\n  result = xs\n  let i = result.find(n)\n  if i >= 0: result.delete(i)", dark: true)
#text("Search once in the copied value. Guard the miss sentinel before deleting a single slot.")

#bar("Near miss · replace the body")
#listing("  for x in xs:\n    if x != n: result.add x", dark: true)
#text("A filter has no memory of the first removal and drops every match.")

#listing("drop(@[2, 1, 2], 2)", dark: false)
#output("@[1, 2]", label: "Case 2 needs")
#tag(161, "Back to the problem", dark: false)
#tag(162, "Next problem", dark: false)

#foot(182)

#mast("Answer  /  05", "Keep tags in arrival order", 183)
#listing("import std/sets\nproc unique(xs: seq[string]): seq[string] =\n  var seen = initHashSet[string]()\n  for x in xs:\n    if not seen.containsOrIncl(x):\n      result.add x", dark: true)
#text("Record the entire history in the set. The result sequence follows input order because the loop visits the source.")

#bar("Near miss · replace the body")
#listing("  for x in xs:\n    if result.len == 0 or result[^1] != x:\n      result.add x", dark: true)
#text("Comparing against the previous output catches adjacent repeats but loses the history of earlier tags.")

#listing("unique(@[\"b\", \"a\", \"b\"])", dark: false)
#output("@[\"b\", \"a\"]", label: "Case 3 needs")
#tag(162, "Back to the problem", dark: false)
#tag(163, "Next problem", dark: false)

#foot(183)

#mast("Answer  /  06", "Count a sorted run", 184)
#listing("import std/algorithm\nfunc countKey(xs: openArray[int];\n              k: int): int =\n  xs.upperBound(k) - xs.lowerBound(k)", dark: true)
#text("Subtract the first valid insertion position from the position after all equal keys. No indexing is needed.")

#bar("Near miss · replace the body")
#listing("  int(xs.binarySearch(k) >= 0)", dark: true)
#text("Converting a successful search to one bit answers presence, not multiplicity.")

#listing("countKey([3, 3, 3, 4], 3)", dark: false)
#output("3", label: "Case 4 needs")
#tag(163, "Back to the problem", dark: false)
#tag(164, "Next problem", dark: false)

#foot(184)

#mast("Answer  /  07", "Take a setting's value", 185)
#listing("import std/strutils\nfunc value(line: string): string =\n  let pair = line.split('=', maxsplit = 1)\n  if pair.len == 2: result = pair[1].strip", dark: true)
#text("Limit the number of cuts to one. A missing second field leaves the default string result empty.")

#bar("Near miss · replace the body")
#listing("  let pair = line.split('=')\n  if pair.len >= 2: result = pair[1].strip", dark: true)
#text("Unrestricted splitting produces three fields for the second call, but the code keeps only the middle field.")

#listing("value(\"a=b=c\")", dark: false)
#output("\"b=c\"", label: "Case 2 needs")
#tag(164, "Back to the problem", dark: false)
#tag(165, "Next problem", dark: false)

#foot(185)

#mast("Answer  /  08", "Accept only whole dimensions", 186)
#listing("import std/strscans\nproc valid(s: string): bool =\n  var a, b: int\n  scanf(s, \"$ix$i$.\", a, b) and\n    a > 0 and b > 0", dark: true)
#text("Check complete consumption in the pattern. Only a successful match permits both comparisons to run.")

#bar("Near miss · replace the body")
#listing("  var a, b: int\n  scanf(s, \"$ix$i\", a, b) and\n    a > 0 and b > 0", dark: true)
#text("Without the end marker, a valid prefix masks an unsupported suffix.")

#listing("valid(\"4x9px\")", dark: false)
#output("false", label: "Case 3 needs")
#tag(165, "Back to the problem", dark: false)
#tag(166, "Next problem", dark: false)

#foot(186)

#mast("Answer  /  09", "Keep zero and reject bad input", 187)
#listing("import std/[strutils, options]\nproc amount(s: string): Option[int] =\n  try:\n    let n = parseInt(s)\n    if n >= 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: true)
#text("The exception handler and the negative branch converge on absence. Zero takes the successful return path.")

#bar("Near miss · replace the body")
#listing("  try:\n    let n = parseInt(s)\n    if n > 0: return some(n)\n  except ValueError: discard\n  none(int)", dark: true)
#text("A strict positive check discards a legitimate zero along with invalid values.")

#listing("amount(\"0\")", dark: false)
#output("some(0)", label: "Case 2 needs")
#tag(166, "Back to the problem", dark: false)
#tag(167, "Next problem", dark: false)

#foot(187)

#mast("Answer  /  10", "Make a separate counter", 188)
#listing("type Counter = ref object\n  n: int\nproc clone(c: Counter): Counter =\n  Counter(n: c.n)", dark: true)
#text("Construct a fresh object and initialize the integer from the source. The mutation probe distinguishes independent identity from matching contents.")

#bar("Near miss · replace the body")
#listing("  c", dark: true)
#text("Returning the reference passes all three initial value tests. The final write exposes that both names reach the same object.")

#listing("afterChange()", dark: false)
#output("0", label: "Case 4 needs")
#tag(167, "Back to the problem", dark: false)
#tag(168, "Next problem", dark: false)

#foot(188)

#mast("Answer  /  11", "Service the oldest request", 189)
#listing("import std/deques\nproc serve(xs: seq[int]): seq[int] =\n  var q = xs.toDeque\n  while q.len > 0 and result.len < 2:\n    result.add q.popFirst()", dark: true)
#text("Check both available input and remaining service capacity. Removing at the head implements arrival order.")

#bar("Near miss · replace the body")
#listing("  var q = xs.toDeque\n  while q.len > 0 and result.len < 2:\n    result.add q.popLast()", dark: true)
#text("Removing at the tail makes the newest request run first. An empty or single-item queue cannot expose the difference.")

#listing("serve(@[5, 7])", dark: false)
#output("@[5, 7]", label: "Case 3 needs")
#listing("serve(@[5, 7, 9])", dark: false)
#output("@[5, 7]", label: "Case 4 needs")
#tag(168, "Back to the problem", dark: false)
#tag(169, "Next problem", dark: false)

#foot(189)

#mast("Answer  /  12", "Remember a running total", 190)
#listing("proc balance(start: int): proc(n: int): int =\n  var total = start\n  result = proc(n: int): int =\n    total += n\n    total", dark: true)
#text("Allocate one variable per factory call and capture it in the returned procedure. Both calls in the final check reach that same variable.")

#bar("Near miss · replace the body")
#listing("  result = proc(n: int): int = start + n", dark: true)
#text("Using the starting balance for every call ignores previous transactions. A single call cannot expose the missing state.")

#listing("twoCalls()", dark: false)
#output("6", label: "Case 4 needs")
#tag(169, "Back to the problem", dark: false)
#tag(170, "Next problem", dark: false)

#foot(190)

#mast("Answer  /  13", "Return a generic endpoint", 191)
#listing("func lastOr[T](xs: openArray[T];\n               fallback: T): T =\n  if xs.len == 0: fallback else: xs[^1]", dark: true)
#text("Share one type across the input elements, fallback and result. Index from the end only on the nonempty path.")

#bar("Near miss · replace the body")
#listing("  if xs.len == 0: fallback else: xs[0]", dark: true)
#text("Returning slot zero works on a singleton but changes the endpoint for longer inputs of either type.")

#listing("lastOr([3, 5], 8)", dark: false)
#output("5", label: "Case 3 needs")
#listing("lastOr([\"a\", \"b\"], \"?\")", dark: false)
#output("\"b\"", label: "Case 4 needs")
#tag(170, "Back to the problem", dark: false)
#tag(171, "Next problem", dark: false)

#foot(191)

#mast("Answer  /  14", "Evaluate a supplied call once", 192)
#listing("var calls = 0\nproc tick(): int =\n  inc calls\n  calls\ntemplate doubled(x: int): int =\n  block:\n    let v = x\n    v + v", dark: true)
#text("Store the expansion in a hygienic local. The last two checks run in order and measure both the value and the number of calls.")

#bar("Near miss · replace the body")
#listing("  x + x", dark: true)
#text("Substituting twice invokes the counter twice. Literals alone would make this version look correct.")

#listing("doubled(tick())", dark: false)
#output("2", label: "Case 3 needs")
#listing("calls", dark: false)
#output("1", label: "Case 4 needs")
#tag(171, "Back to the problem", dark: false)
#tag(172, "Next problem", dark: false)

#foot(192)

#mast("Answer  /  15", "Test both ends of a range", 193)
#listing("func rating*(n: int): int =\n  clamp(n, 1, 5)", dark: true)
#text("Clamping enforces both bounds. Check a point just outside each end as well as both inclusive endpoints.")

#bar("Near miss · replace the body")
#listing("  min(n, 5)", dark: true)
#text("An upper cap satisfies three of these tests but still permits values below one.")

#listing("rating(0)", dark: false)
#output("1", label: "Case 1 needs")
#tag(172, "Back to the problem", dark: false)
#tag(173, "Next problem", dark: false)

#foot(193)

#mast("Answer  /  16", "Count blank records too", 194)
#listing("import std/streams\nproc rows(text: string): int =\n  let s = newStringStream(text)\n  defer: s.close()\n  var line: string\n  while s.readLine(line): inc result", dark: true)
#text("Use the success flag of the read operation. It distinguishes an empty record from exhaustion.")

#bar("Near miss · replace the body")
#listing("  let s = newStringStream(text)\n  defer: s.close()\n  var line: string\n  while s.readLine(line):\n    if line.len > 0: inc result", dark: true)
#text("Checking the content instead discards the middle record in the final input.")

#listing("rows(\"a\\n\\nb\")", dark: false)
#output("3", label: "Case 4 needs")
#tag(173, "Back to the problem", dark: false)
#tag(174, "Next problem", dark: false)

#foot(194)

#mast("Answer  /  17", "Enforce a fractional deadline", 195)
#listing("import std/times\nfunc expired(d: Duration): bool =\n  d >= initDuration(milliseconds = 1500)", dark: true)
#text("Compare durations in their native representation so the fractional second remains part of the boundary.")

#bar("Near miss · replace the body")
#listing("  d.inSeconds >= 1", dark: true)
#text("Rounding the threshold down to one second makes the timer expire too early.")

#listing("expired(initDuration(milliseconds = 1499))", dark: false)
#output("false", label: "Case 2 needs")
#tag(174, "Back to the problem", dark: false)
#tag(175, "Next problem", dark: false)

#foot(195)

#mast("Answer  /  18", "Preserve request order", 196)
#listing("import std/asyncdispatch\nproc fetch(n: int): Future[int] {.async.} =\n  await sleepAsync(1)\n  return n\nproc pair(a, b: int): Future[seq[int]] =\n  let first = fetch(a)\n  let second = fetch(b)\n  all(first, second)", dark: true)
#text("The procedure can return the combined future directly. Only the test harness waits synchronously.")

#bar("Near miss · replace the body")
#listing("  let first = fetch(a)\n  let second = fetch(b)\n  all(second, first)", dark: true)
#text("Starting in the intended order is insufficient if the futures are then passed to ")#word("all")#text(" in reverse order. Equal values hide this bug.")

#listing("waitFor(pair(1, 9))", dark: false)
#output("@[1, 9]", label: "Case 2 needs")
#listing("waitFor(pair(8, 2))", dark: false)
#output("@[8, 2]", label: "Case 3 needs")
#listing("waitFor(pair(0, -1))", dark: false)
#output("@[0, -1]", label: "Case 4 needs")
#tag(175, "Back to the problem", dark: false)
#tag(176, "Next problem", dark: false)

#foot(196)

#mast("Answer  /  19", "Add two byte counts", 197)
#listing("func combined(a, b: uint8): int =\n  int(a) + int(b)", dark: true)
#text("The operands are integers by the time addition runs. Even the largest pair fits this wider type.")

#bar("Near miss · replace the body")
#listing("  int(a + b)", dark: true)
#text("A cast after byte addition observes only the wrapped value. Testing 255 and 256 as adjacent totals catches this error.")

#listing("combined(255, 1)", dark: false)
#output("256", label: "Case 3 needs")
#listing("combined(255, 255)", dark: false)
#output("510", label: "Case 4 needs")
#tag(176, "Back to the problem", dark: false)
#tag(177, "Next problem", dark: false)

#foot(197)

#mast("Answer  /  20", "Refuse unequal column sizes", 198)
#listing("import std/[options, sequtils]\ntype Rows = seq[(int, int)]\nproc pair(a, b: seq[int]): Option[Rows] =\n  if a.len != b.len: return none(Rows)\n  some(zip(a, b))", dark: true)
#text("Validate the two lengths before zipping. Neither side is allowed to lose data, even if a common prefix could be formed.")

#bar("Near miss · replace the body")
#listing("  some(zip(a, b))", dark: true)
#text("Wrapping every result in ")#word("some")#text(" silently treats truncated data as complete. The two asymmetric tests expose both directions.")

#listing("pair(@[1], @[])", dark: false)
#output("none(Rows)", label: "Case 3 needs")
#listing("pair(@[1], @[2, 3])", dark: false)
#output("none(Rows)", label: "Case 4 needs")
#tag(177, "Back to the problem", dark: false)
#tag(178, "Next problem", dark: false)

#foot(198)

#mast("Answer  /  21", "Format coordinates consistently", 199)
#listing("type Point = tuple[x, y: int]\nfunc `$`(p: Point): string =\n  $p.x & \",\" & $p.y", dark: true)
#text("Use the named fields rather than numeric positions and format each integer with its built-in operator. The sign is part of each field's spelling.")

#bar("Near miss · replace the body")
#listing("  $p.y & \",\" & $p.x", dark: true)
#text("The diagonal points cannot expose a coordinate swap. Use an asymmetric point and an input with a sign to distinguish the orders.")

#listing("$(Point((1, 2)))", dark: false)
#output("\"1,2\"", label: "Case 2 needs")
#listing("$(Point((-3, 3)))", dark: false)
#output("\"-3,3\"", label: "Case 3 needs")
#tag(178, "Back to the problem", dark: false)
#tag(157, "All problems", dark: false)

#foot(199)

#mast("Read syntax  /  01", "Bind values and branch", 200)
#tag(9, "Keep a starting balance", dark: true)
#listing("let opening = stock", dark: false)
#text("This binds the current integer, 18. Later writes to ")#word("stock")#text(" cannot change that snapshot.")

#tag(10, "Choose a value lazily", dark: true)
#listing("let batches =", dark: false)
#text("The indented ")#word("if")#text(" supplies one value per iteration. Both branches return integers; a value-producing ")#word("if")#text(" needs a fallback.")

#tag(11, "Classify a status code", dark: true)
#listing("of 200..299: \"store\"", dark: false)
#text("Both endpoints belong to this interval. Each label covers distinct values and the selected branch ends without a ")#word("break")#text(".")

#tag(12, "Stop at a sentinel", dark: true)
#listing("for i, x in readings:", dark: false)
#text("The two names request index and item via ")#word("pairs")#text(". This array starts at index zero. ")#word("for x in readings")#text(" would use ")#word("items")#text(" instead.")

#tag(13, "Walk up to a boundary", dark: true)
#listing("i < line.len and line[i] != ':'", dark: false)
#word("and")#text(" checks the left operand first. At the end it skips the index operation, which would otherwise be out of bounds.")

#tag(14, "Split seconds into parts", dark: true)
#listing("seconds div 60", dark: false)
#text("Integer division discards the fractional part toward zero. Use ")#word("/")#text(" for a floating-point quotient.")


#foot(200)

#mast("Read syntax  /  02", "Design a procedure", 201)
#tag(15, "Name an optional argument", dark: true)
#listing("unit = \"pc\"", dark: false)
#text("The default gives ")#word("unit")#text(" a string type. Naming this parameter at the call lets us skip ")#word("n")#text(" without repeating its default.")

#tag(16, "Return two named results", dark: true)
#listing("tuple[", dark: false)
#text("The return type names two integer fields. A caller keeping the tuple as ")#word("let span = splitTime(93)")#text(" can read ")#word("span.secs")#text(" directly.")

#tag(17, "Update only on success", dark: true)
#listing("left: var int", dark: false)
#word("left")#text(" names the caller's writable storage. A literal or a ")#word("let")#text(" binding cannot supply this parameter.")

#tag(18, "Read arrays and sequences", dark: true)
#listing("xs: openArray[int]", dark: false)
#text("This parameter accepts arrays and sequences of integers. Inside the function the first element has index zero regardless of the original bounds.")

#tag(19, "Pick an overload by type", dark: true)
#listing("func tag(id: int): string =", dark: false)
#word("func")#text(" is shorthand for a procedure with the ")#word("noSideEffect")#text(" restriction. It can still build a result using mutable local variables.")

#tag(20, "Accept a list of arguments", dark: true)
#listing("varargs[string, `$`]", dark: false)
#text("Extra arguments are gathered for the call. The second parameter names the conversion to apply to arguments such as the integer 14. Backticks let an operator act as a name.")


#foot(201)

#mast("Read syntax  /  03", "Model records and states", 202)
#tag(21, "Copy a value object", dark: true)
#listing("Ticket(title: \"Map\")", dark: false)
#text("The constructor names the field being set. With no explicit initializer for ")#word("votes")#text(", its integer default is zero.")

#tag(22, "Index by a meaningful name", dark: true)
#listing("array[Size, int]", dark: false)
#text("The index type fixes the array's bounds. A dense three-member enum supplies exactly three positions in declaration order.")

#tag(23, "Combine small sets of flags", dark: true)
#listing("mine.incl edit", dark: false)
#text("A built-in set records each member once. Adding an existing member has no further effect. ")#word("excl")#text(" clears that membership.")

#tag(24, "Keep units distinct", dark: true)
#listing("distinct int", dark: false)
#text("The representation comes from ")#word("int")#text(" but an ordinary integer is not automatically an amount of money. A type alias alone would preserve interchangeability.")

#tag(25, "Attach data to each case", dark: true)
#listing("case kind: Kind", dark: false)
#text("The discriminator selects the available fields. A successful zero and a failed lookup have different shapes.")

#tag(26, "Validate a bounded integer", dark: true)
#listing("range[0..100]", dark: false)
#text("The endpoints 0 and 100 both belong to the type. Use ")#word("low")#text(" and ")#word("high")#text(" to query the bounds instead of repeating them in the guard.")


#foot(202)

#mast("Read syntax  /  04", "Edit a sequence", 203)
#tag(27, "Reserve room or create slots", dark: true)
#listing("newSeqOfCap[int](4)", dark: false)
#text("Ask for storage for four integers without adding any. An indexed assignment to slot zero would be premature.")

#tag(28, "Cut a middle section", dark: true)
#listing("row[1 .. ^2]", dark: false)
#text("Start at index 1. Count two positions back from the end for the inclusive upper bound. ")#word("^1")#text(" is the last element.")

#tag(29, "Remove a slot", dark: true)
#listing("jobs.delete(1)", dark: false)
#text("Remove the element at index 1. Later values move left to preserve their order. Removing near the front of a long sequence can be expensive.")

#tag(30, "Write through the loop variable", dark: true)
#listing("scores.mitems", dark: false)
#text("Each iteration supplies a writable element of ")#word("scores")#text(". Plain ")#word("items")#text(" provides no such write access.")

#tag(31, "Copy a sequence of strings", dark: true)
#listing("var draft = names", dark: false)
#text("A sequence assignment has value semantics in Nim 2.4. The original is used again below, so its observable contents must survive.")

#tag(32, "Reuse a working buffer", dark: true)
#listing("row.setLen(1)", dark: false)
#text("Keep the first element. Truncation removes the suffix from the logical sequence. Do not use an old index into that suffix.")


#foot(203)

#mast("Read syntax  /  05", "Look up and group data", 204)
#tag(33, "Separate absence from zero", dark: true)
#listing("{\"tea\": 0}.toTable", dark: false)
#text("The colon pairs a key with a value. ")#word("toTable")#text(" builds a hash table from these pairs.")

#tag(34, "Append to a bucket", dark: true)
#listing("initTable[char, seq[int]]()", dark: false)
#text("Declare the key and value types even though no entries exist yet. A key will own a growable sequence of numbers.")

#tag(35, "Count repeated words", dark: true)
#listing("toCountTable", dark: false)
#text("Each occurrence contributes one count. The initial counts are 2 for a and 1 for b.")

#tag(36, "Preserve insertion order", dark: true)
#listing("prices[\"tea\"] = 5", dark: false)
#text("Assignment to an existing key replaces its value without moving it to the end.")

#tag(37, "Keep the first occurrence", dark: true)
#listing("seen.containsOrIncl(tag)", dark: false)
#text("This returns whether the tag was already present. If absent, the same operation inserts it.")

#tag(38, "Remove and retrieve a key", dark: true)
#listing("var job: string", dark: false)
#text("Allocate a writable destination for the value. Read it in the success branch where the lookup has populated it.")


#foot(204)

#mast("Read syntax  /  06", "Transform and order data", 205)
#tag(39, "Project each item", dark: true)
#listing("words.mapIt(it.len)", dark: false)
#text("The template supplies ")#word("it")#text(" as the current string. The expression produces one integer for each input, in order.")

#tag(40, "Keep matching elements", dark: true)
#listing("scores.filterIt(it >= 5)", dark: false)
#text("Collect a separate sequence in the same order. Both occurrences of the boundary value survive.")

#tag(41, "Start a running total", dark: true)
#listing("foldl(a - b, 20)", dark: false)
#text("Start the accumulator ")#word("a")#text(" at 20. Each next cost becomes ")#word("b")#text(". Evaluate from the left: ")#word("((20 - 4) - 7) - 2")#text(".")

#tag(42, "Break ties in a ranking", dark: true)
#listing("cmp(b.pts, a.pts)", dark: false)
#text("Reverse the operands to put high scores first. ")#word("cmp")#text(" returns a comparison sign without subtracting scores and risking overflow.")

#tag(43, "Locate a sorted interval", dark: true)
#listing("xs.lowerBound(key)", dark: false)
#text("Find the first position whose value is at least the key. An insertion position can equal the length; check before indexing.")

#tag(44, "Ask whether any item fails", dark: true)
#listing("sizes.anyIt(it == 0)", dark: false)
#text("Stop as soon as a zero is found. No sequence of intermediate booleans is needed.")


#foot(205)

#mast("Read syntax  /  07", "Work with text", 206)
#tag(45, "Split only once", dark: true)
#listing("maxsplit = 1", dark: false)
#text("Limit the number of cuts, not the number of fields. The second equals sign belongs to the value.")

#tag(46, "Locate the final delimiter", dark: true)
#listing("key.rfind('.')", dark: false)
#text("Return the byte index of the last matching character. A negative result denotes a miss, not a usable index.")

#tag(47, "Normalize a label", dark: true)
#listing("raw.toLowerAscii", dark: false)
#text("Only ASCII letters change case. The call returns a string; ")#word("raw")#text(" retains its original spelling.")

#tag(48, "Format a report row", dark: true)
#listing("{id:04}", dark: false)
#text("Inside a format string the expression precedes the colon. A zero pad and a width of four give two leading zeroes here.")

#tag(49, "Distinguish bytes and runes", dark: true)
#listing("word.runeLen", dark: false)
#text("Count Unicode code points in this UTF-8 text. The final precomposed letter occupies one code point but two bytes.")

#tag(50, "Walk Unicode code points", dark: true)
#listing("validateUtf8(text) == -1", dark: false)
#text("Success is the sentinel minus one. A nonnegative result identifies a problem position for this library check.")


#foot(206)

#mast("Read syntax  /  08", "Parse external input", 207)
#tag(51, "Require a complete integer", dark: true)
#listing("parseInt(field.strip)", dark: false)
#text("Trim the field before asking ")#word("strutils")#text(" to consume it as an integer. The addition happens before conversion back to text.")

#tag(52, "Measure a numeric prefix", dark: true)
#listing("parseInt(field, n)", dark: false)
#text("The ")#word("parseutils")#text(" overload writes through ")#word("n")#text(" and returns how many bytes it consumed. An unrecognized prefix consumes zero.")

#tag(53, "Match an entire shape", dark: true)
#listing("\"$ix$i$.\"", dark: false)
#text("Each ")#word("$i")#text(" consumes an integer, the x is literal and ")#word("$.")#text(" asks for the end of the input. The trailing unit violates the last requirement.")

#tag(54, "Parse a closed vocabulary", dark: true)
#listing("parseEnum[Mode]", dark: false)
#text("The type argument identifies the target enumeration. Parsing turns external text into a value you can use in an exhaustive ")#word("case")#text(".")

#tag(55, "Read a quoted row", dark: true)
#listing("p.open(newStringStream(data), \"demo\")", dark: false)
#text("Supply an in-memory input and a source name for diagnostics. Register cleanup after opening the parser.")

#tag(56, "Inspect a JSON value", dark: true)
#listing("doc{\"qty\"}", dark: false)
#text("The brace accessor returns ")#word("nil")#text(" for a missing path. An explicit JSON null instead has a node with kind ")#word("JNull")#text(".")


#foot(207)

#mast("Read syntax  /  09", "Handle missing data and errors", 208)
#tag(57, "Return a possible index", dark: true)
#listing("return some(i)", dark: false)
#text("A successful search wraps the index. The first slot, zero, remains a perfectly ordinary hit.")

#tag(58, "Transform only a present value", dark: true)
#listing("delay.map(display)", dark: false)
#text("Apply the function to the contained integer only when present. The return type is now ")#word("Option[string]")#text(".")

#tag(59, "Raise a domain error", dark: true)
#listing("object of CatchableError", dark: false)
#text("Give a recoverable failure its own type so a caller can catch this condition without also swallowing unrelated exceptions.")

#tag(60, "Add context and rethrow", dark: true)
#listing("except ValueError:", dark: false)
#text("The inner handler knows the column. It can report that context while leaving the decision about the row to its caller.")

#tag(61, "Clean up on early exit", dark: true)
#listing("defer: echo \"leave\"", dark: false)
#text("Schedule this action when execution reaches the declaration. It runs when the enclosing scope exits, including on an ordinary return.")

#tag(62, "Check a procedure's error contract", dark: true)
#listing("{.raises: [].}", dark: false)
#text("The compiler checks that no tracked exception escapes. Defects are outside this catchable-error contract.")


#foot(208)

#mast("Read syntax  /  10", "Control sharing and lifetime", 209)
#tag(63, "Share an object by identity", dark: true)
#listing("ref object", dark: false)
#text("The constructor produces a managed reference to an object. A default ")#word("Counter")#text(" variable would instead contain ")#word("nil")#text(" until initialized.")

#tag(64, "Find sharing inside a copy", dark: true)
#listing("var saved = notes", dark: false)
#text("The two sequences have independent slots. Each slot initially holds a reference to the same note.")

#tag(65, "Return a writable slot", dark: true)
#listing("): var int", dark: false)
#text("A ")#word("var")#text(" result permits assignment through the call. Here the returned location belongs to the first parameter, which the caller owns.")

#tag(66, "Expose a read-only field", dark: true)
#listing("lent string", dark: false)
#text("The accessor offers read-only access to storage tied to the input. It need not create a new owned string for an immediate read.")

#tag(67, "Hand a buffer to a sink", dark: true)
#listing("s: sink string", dark: false)
#text("The callee can take ownership of a value. Passing an ordinary binding with later uses requires preserving its value, potentially by copying.")

#tag(68, "Observe scope destruction", dark: true)
#listing("proc `=destroy`(m: Mark) =", dark: false)
#text("Define a destruction hook before using the type. The parameter borrows the value being destroyed. This marker contains only an integer.")


#foot(209)

#mast("Read syntax  /  11", "Stream and schedule items", 210)
#tag(69, "Yield values on demand", dark: true)
#listing("yield n", dark: false)
#text("Supply one value to the loop body. If the loop continues, execution proceeds with the multiplication below the yield.")

#tag(70, "Yield positions with values", dark: true)
#listing("1 ..< xs.len", dark: false)
#text("Begin at the second element so ")#word("i - 1")#text(" is always valid. With fewer than two values the loop has no iterations.")

#tag(71, "Resume a saved iterator", dark: true)
#listing("var next = tickets", dark: false)
#text("Keep a stateful iterator instance. Calling that instance advances it to the next yield instead of starting a new traversal.")

#tag(72, "Drain a queue in order", dark: true)
#listing("todo.addLast \"dry\"", dark: false)
#text("Insert at the tail. The first request stays at the front.")

#tag(73, "Stop a nested search", dark: true)
#listing("block search:", dark: false)
#text("A named scope gives both loops a single destination just after the fallback message.")

#tag(74, "Pull the smallest priority", dark: true)
#listing("initHeapQueue[(int, string)]()", dark: false)
#text("The ordering key is a tuple. Compare the integer first, then compare names for equal priorities.")


#foot(210)

#mast("Read syntax  /  12", "Pass behavior to code", 211)
#tag(75, "Accept a predicate", dark: true)
#listing("keep: proc(x: int): bool", dark: false)
#text("The parameter describes a callable with one integer input and a boolean output. The loop owns the traversal policy.")

#tag(76, "Keep state between calls", dark: true)
#listing("result = proc(): int =", dark: false)
#text("Return a procedure value. Its environment holds the captured variable ")#word("n")#text(" beyond the execution of ")#word("counter")#text(".")

#tag(77, "Freeze each loop value", dark: true)
#listing("capture n:", dark: false)
#text("Create a fresh binding for the current value. Each nested procedure closes over its own integer.")

#tag(78, "Pass a trailing code block", dark: true)
#listing("action: proc(i: int)", dark: false)
#text("The action accepts an integer and returns no value. This procedure chooses how many times to invoke it.")

#tag(79, "Write a short transformation", dark: true)
#listing("x => x + tax", dark: false)
#word("std/sugar")#text(" expands the arrow into a procedure. The input sequence supplies the missing parameter type here.")

#tag(80, "Dispatch on runtime type", dark: true)
#listing("{.base.}", dark: false)
#text("Mark the base implementation of a dynamically dispatched method. The derived implementation specializes the receiver.")


#foot(211)

#mast("Read syntax  /  13", "Reuse code across types", 212)
#tag(81, "Tie inputs to one type", dark: true)
#listing("choose[T]", dark: false)
#text("Introduce a type parameter scoped to the definition. The two calls instantiate the same algorithm for different types.")

#tag(82, "Restrict a numeric operation", dark: true)
#listing("T: SomeNumber", dark: false)
#text("Constrain the type parameter to the built-in numeric family. The integer and floating-point calls each keep their own type.")

#tag(83, "Pass a type as an argument", dark: true)
#listing("kind: typedesc[T]", dark: false)
#text("The argument is a type, not an instance. Passing ")#word("bool")#text(" tells the compiler which element type to substitute for ")#word("T")#text(".")

#tag(84, "Make a size part of the type", dark: true)
#listing("N: static[int]", dark: false)
#text("Specialize using an integer known at compile time. ")#word("N")#text(" is a value parameter that can appear inside the result type.")

#tag(85, "Require an operation", dark: true)
#listing("concept x", dark: false)
#text("Describe operations that must type-check for a candidate. The concept body is checked during compilation, not run on an element.")

#tag(86, "Specialize a branch", dark: true)
#listing("when T is string:", dark: false)
#text("Test the type while instantiating the routine. Only the selected branch has to type-check for that concrete type.")


#foot(212)

#mast("Read syntax  /  14", "Run code at compile time", 213)
#tag(87, "Precompute a lookup", dark: true)
#listing("const area = square(side)", dark: false)
#text("The compiler evaluates this ordinary function for a constant initializer. The same function can also run with runtime inputs.")

#tag(88, "Evaluate an expression once", dark: true)
#listing("template twice(x: int): int =", dark: false)
#text("A template expands syntax at the call site. A type annotation checks the input but does not make it a previously evaluated procedure argument.")

#tag(89, "Wrap a block of statements", dark: true)
#listing("body: untyped", dark: false)
#text("Accept syntax before ordinary type checking of the argument. The statements are checked in the expanded program.")

#tag(90, "Probe an expression", dark: true)
#listing("when compiles(x.len):", dark: false)
#text("Ask whether the expression type-checks in this context. A failed probe picks the alternative without producing an ordinary compilation error.")

#tag(91, "Inspect a syntax tree", dark: true)
#listing("x.expectKind(nnkInfix)", dark: false)
#text("Require an infix expression at expansion time. Check the shape before relying on the positions of child nodes.")

#tag(92, "Select a build setting", dark: true)
#listing("{.booldefine.}", dark: false)
#text("Supply a boolean constant whose default can be overridden with ")#word("-d:verbose=true")#text(" when compiling.")


#foot(213)

#mast("Read syntax  /  15", "Organize and test modules", 214)
#tag(93, "Export a small API", dark: true)
#listing("tag*", dark: false)
#text("The star exports the procedure from ")#word("labels.nim")#text(". A local helper without a star remains private to the module.")

#tag(94, "Control visible names", dark: true)
#listing("from std/strutils import strip", dark: false)
#text("Bring only ")#word("strip")#text(" into unqualified use from this import. The module also has an integer parser with a different interface.")

#tag(95, "Hide writable fields", dark: true)
#listing("type Meter* = object", dark: false)
#text("Export the type, leaving ")#word("ticks")#text(" private. Code in another module can still declare a default meter with zero ticks.")

#tag(96, "Re-export a dependency", dark: true)
#listing("export options", dark: false)
#text("Make the imported module's public names available to users of ")#word("measurements")#text(". Here that includes the procedures for inspecting options.")

#tag(97, "Check runnable documentation", dark: true)
#listing("## Return twice the input.", dark: false)
#text("Double hash marks documentation attached to the exported declaration. The example is close to the contract it illustrates.")

#tag(98, "Test boundary cases", dark: true)
#listing("for (input, expected) in", dark: false)
#text("The parentheses destructure each tuple value. A two-name loop without those parentheses would instead request index and item.")


#foot(214)

#mast("Read syntax  /  16", "Use files and arguments", 215)
#tag(99, "Read a command line", dark: true)
#listing("initOptParser", dark: false)
#text("Supply an explicit argument sequence for a repeatable run. Use ")#word("initOptParser()")#text(" to read the running program's command line instead.")

#tag(100, "Separate a filename", dark: true)
#listing("\"logs\" / \"app.03.txt\"", dark: false)
#text("This overload joins path components using the platform's conventions. It does not check for a file on disk.")

#tag(101, "Round-trip a temporary file", dark: true)
#listing("createTempFile(\"row\", \".txt\")", dark: false)
#text("Create a fresh file and receive an open handle plus its actual path. A fixed demonstration filename could overwrite existing data.")

#tag(102, "Read lines from a stream", dark: true)
#listing("while s.readLine(line):", dark: false)
#text("The boolean reports whether a line was read. An empty line is still a successful read and must not be mistaken for end of input.")

#tag(103, "Process a file one line at a time", dark: true)
#listing("writeFile(path, data)", dark: false)
#text("Write the fixture into the temporary path, replacing its contents. This convenience operation is inappropriate for an existing file you must preserve.")

#tag(104, "Handle a failed open", dark: true)
#listing("f.open(dir / name, fmRead)", dark: false)
#text("This overload takes a writable file handle and reports success as a boolean. A false result does not distinguish absence from other open failures.")


#foot(215)

#mast("Read syntax  /  17", "Exchange data and measure time", 216)
#tag(105, "Decode a typed record", dark: true)
#listing("%*", dark: false)
#text("Construct a JSON tree with a nested literal syntax. Unlike parsing a string, this starts with Nim expressions and already typed values.")

#tag(106, "Encode nested values", dark: true)
#listing("batch.toJson", dark: false)
#text("Walk the record and build a JSON tree. Its sequence becomes an array. This step returns a node, not serialized bytes.")

#tag(107, "Read a configuration key", dark: true)
#listing("loadConfig(newStringStream(text))", dark: false)
#text("Read section and key syntax from an in-memory source. The same lookup works on a configuration loaded from a path.")

#tag(108, "Represent an instant in UTC", dark: true)
#listing("fromUnix(3600)", dark: false)
#text("Interpret the integer as seconds since the Unix epoch. No local time zone is required to identify the instant.")

#tag(109, "Subtract two instants", dark: true)
#listing("initDuration(", dark: false)
#text("Construct a fixed interval from named units. Adding it to an instant produces another instant.")

#tag(110, "Check an elapsed budget", dark: true)
#listing("getMonoTime()", dark: false)
#text("Capture a point on a monotonic clock. Its origin is not a calendar date, so compare differences from the same clock.")


#foot(216)

#mast("Read syntax  /  18", "Coordinate asynchronous work", 217)
#tag(111, "Wait at the outer boundary", dark: true)
#listing("Future[int]", dark: false)
#text("The call returns a future representing an eventual integer. The async transformation turns a returned integer into completion of that future.")

#tag(112, "Collect two pending results", dark: true)
#listing("let b = fetch(9)", dark: false)
#text("Start the second operation before waiting for the first. Both can be pending at the same time on one dispatcher.")

#tag(113, "Observe an asynchronous failure", dark: true)
#listing("raise newException(ValueError, \"empty\")", dark: false)
#text("Failure after suspension completes the future with an exception instead of an integer.")

#tag(114, "Wait for a worker thread", dark: true)
#listing("Thread[int]", dark: false)
#text("The type argument describes the worker's input, not a return type. This thread procedure receives an integer by value.")

#tag(115, "Count across threads", dark: true)
#listing("count.fetchAdd(1)", dark: false)
#text("Read and increment as one atomic operation. The discarded return value is the previous count. A separate load and store could lose updates.")

#tag(116, "Protect a pair of updates", dark: true)
#listing("withLock gate:", dark: false)
#text("Take the same lock for both writes and release it on leaving the protected block. A concurrent reader of the pair must follow the same protocol.")


#foot(217)

#mast("Read syntax  /  19", "Calculate within bounds", 218)
#tag(117, "Widen before adding", dark: true)
#listing("250'u8", dark: false)
#text("The suffix fixes an unsigned eight-bit type. It represents values from 0 through 255, so 250 fits but the mathematical sum does not.")

#tag(118, "Check a length before adding", dark: true)
#listing("used <= limit", dark: false)
#text("Earlier tests have already established that ")#word("used")#text(" is nonnegative. Only if the limit is at least that large will subtraction run.")

#tag(119, "Round a negative measurement", dark: true)
#listing("int(position)", dark: false)
#text("For this finite in-range value, integer conversion discards the fractional part toward zero.")

#tag(120, "Compare approximate readings", dark: true)
#listing("0.1 + 0.2", dark: false)
#text("These decimal fractions do not have exact finite binary representations. On this target their rounded sum differs slightly from the representation of 0.3.")

#tag(121, "Unpack two bytes explicitly", dark: true)
#listing("uint16(packet[0])", dark: false)
#text("Widen before shifting. The high byte needs eight more positions than its original type provides.")

#tag(122, "Wrap a cursor backwards", dark: true)
#listing("step mod size", dark: false)
#text("A negative dividend can leave a negative remainder. It cannot be used directly as a zero-based array position.")


#foot(218)

#mast("Read syntax  /  20", "Reshape collections", 219)
#tag(123, "Construct while filtering", dark: true)
#listing("let credits = collect:", dark: false)
#text("The macro constructs a collection from the values emitted by the indented body. The bare result expression here selects a sequence.")

#tag(124, "Pair parallel columns", dark: true)
#listing("zip(tags, counts)", dark: false)
#text("The result is a sequence of pairs. It stops at the shorter input, so the final tag has no corresponding row.")

#tag(125, "Initialize independent cells", dark: true)
#listing("newSeqWith(3, Cell())", dark: false)
#text("The initialization expression runs for each element. Three constructor calls produce three independent objects.")

#tag(126, "Reverse a copy or the source", dark: true)
#listing("order.reversed", dark: false)
#text("Return a new sequence in reverse order. The original still starts with 1 before the next statement.")

#tag(127, "Remove runs of repeated values", dark: true)
#listing("isSorted = true", dark: false)
#text("Promise that equal items are already grouped by sorting. The algorithm can compare adjacent values instead of looking through the previous output.")

#tag(128, "Sort by a derived key", dark: true)
#listing("names.sortedByIt(it.len)", dark: false)
#text("Return a sequence ordered by length. The stable sort preserves input order for pear and kiwi, which have equal keys.")


#foot(219)

#mast("Read syntax  /  21", "Define operations on a type", 220)
#tag(129, "Give a value a display spelling", dark: true)
#listing("func `$`(v: Version): string =", dark: false)
#text("Backticks let the dollar operator appear in the declaration's name slot. Its result type is the text representation of a version.")

#tag(130, "Expose indexed reads and writes", dark: true)
#listing("func `[]`(g: Grid; y, x: Axis): int =", dark: false)
#text("A two-index read maps a row and column into one flat slot. A two-by-two grid has a stride of two.")

#tag(131, "Validate a property update", dark: true)
#listing("`percent=`", dark: false)
#text("The trailing equals sign belongs to the setter's name. Reading ")#word("percent")#text(" calls the separate getter.")

#tag(132, "Iterate over a custom range", dark: true)
#listing("iterator items(s: Span): int =", dark: false)
#text("Define the single-value traversal for a span. The range excludes its end, so adjacent windows can share a boundary without repeating it.")

#tag(133, "Support indexed traversal", dark: true)
#listing("iterator pairs(p: Page): (int, string) =", dark: false)
#text("A two-name loop over a page asks for a ")#word("pairs")#text(" iterator. This one supplies a global position as the first component.")

#tag(134, "Define identity for a lookup", dark: true)
#listing("a.id == b.id", dark: false)
#text("This application defines identity by id alone. Different display names do not make two keys distinct.")


#foot(220)

#mast("A–Z   /   lookup", "$ – block", 221)
#rail(((221, true),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(20, "$", dark: false)
#tag(13, "..<", dark: false)
#tag(79, "=>", dark: false)
#tag(68, "=destroy", dark: false)
#tag(31, "@", dark: false)
#tag(130, "[]", dark: false)
#tag(130, "[]=", dark: false)
#tag(28, "^", dark: false)
#tag(120, "abs", dark: false)
#tag(95, "accessor", dark: false)
#tag(41, "accumulator", dark: false)
#tag(27, "add", dark: false)
#tag(72, "addLast", dark: false)
#tag(70, "adjacent values", dark: false)
#tag(64, "aliasing", dark: false)
#tag(112, "all", dark: false)
#tag(44, "allIt", dark: false)
#tag(13, "and", dark: false)
#tag(78, "anonymous proc", dark: false)
#tag(44, "anyIt", dark: false)
#tag(22, "array", dark: false)
#tag(84, "array length", dark: false)
#tag(18, "array slice", dark: false)
#tag(94, "as", dark: false)
#tag(98, "assertions", dark: false)
#tag(111, "async", dark: false)
#tag(113, "async exceptions", dark: false)
#tag(112, "asyncdispatch", dark: false)
#tag(115, "Atomic", dark: false)
#tag(111, "await", dark: false)
#tag(129, "backticks", dark: false)
#tag(28, "backwards index", dark: false)
#tag(80, "base pragma", dark: false)
#tag(43, "binarySearch", dark: false)
#tag(121, "bit mask", dark: false)
#tag(68, "block", dark: false)

#foot(221)

#mast("A–Z   /   lookup", "block argument – construction", 222)
#rail(((221, false),(222, true),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(89, "block argument", dark: false)
#tag(92, "booldefine", dark: false)
#tag(65, "borrow", dark: false)
#tag(24, "borrow pragma", dark: false)
#tag(12, "break", dark: false)
#tag(73, "break label", dark: false)
#tag(121, "byte order", dark: false)
#tag(75, "callback", dark: false)
#tag(118, "capacity", dark: false)
#tag(76, "capture", dark: false)
#tag(77, "capture", dark: false)
#tag(77, "capture scope", dark: false)
#tag(11, "case", dark: false)
#tag(25, "case object", dark: false)
#tag(59, "CatchableError", dark: false)
#tag(119, "ceil", dark: false)
#tag(100, "changeFileExt", dark: false)
#tag(49, "char", dark: false)
#tag(122, "circular index", dark: false)
#tag(131, "clamp", dark: false)
#tag(101, "close", dark: false)
#tag(76, "closure", dark: false)
#tag(71, "closure iterator", dark: false)
#tag(42, "cmp", dark: false)
#tag(123, "collect", dark: false)
#tag(99, "commandLineParams", dark: false)
#tag(42, "comparator", dark: false)
#tag(86, "compile-time selection", dark: false)
#tag(90, "compiles", dark: false)
#tag(123, "comprehension", dark: false)
#tag(32, "concatenation", dark: false)
#tag(85, "concept", dark: false)
#tag(9, "const", dark: false)
#tag(87, "const evaluation", dark: false)
#tag(82, "constraint", dark: false)
#tag(21, "construction", dark: false)

#foot(222)

#mast("A–Z   /   lookup", "consumed length – effects", 223)
#rail(((221, false),(222, false),(223, true),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(52, "consumed length", dark: false)
#tag(37, "containsOrIncl", dark: false)
#tag(12, "continue", dark: false)
#tag(14, "conversion", dark: false)
#tag(35, "CountTable", dark: false)
#tag(101, "createTempFile", dark: false)
#tag(114, "createThread", dark: false)
#tag(55, "CsvParser", dark: false)
#tag(52, "cursor", dark: false)
#tag(134, "custom key", dark: false)
#tag(90, "declared", dark: false)
#tag(127, "deduplicate", dark: false)
#tag(83, "default", dark: false)
#tag(15, "default parameters", dark: false)
#tag(61, "defer", dark: false)
#tag(92, "defined", dark: false)
#tag(29, "del", dark: false)
#tag(29, "delete", dark: false)
#tag(72, "Deque", dark: false)
#tag(105, "deserialization", dark: false)
#tag(68, "destructors", dark: false)
#tag(16, "destructuring", dark: false)
#tag(70, "differences", dark: false)
#tag(17, "discard", dark: false)
#tag(25, "discriminant", dark: false)
#tag(24, "distinct", dark: false)
#tag(14, "div", dark: false)
#tag(78, "do notation", dark: false)
#tag(87, "doAssert", dark: false)
#tag(98, "doAssert", dark: false)
#tag(97, "doc comment", dark: false)
#tag(97, "doctest", dark: false)
#tag(88, "double evaluation", dark: false)
#tag(127, "duplicates", dark: false)
#tag(109, "Duration", dark: false)
#tag(62, "effects", dark: false)

#foot(223)

#mast("A–Z   /   lookup", "elif – func", 224)
#rail(((221, false),(222, false),(223, false),(224, true),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(10, "elif", dark: false)
#tag(41, "empty input", dark: false)
#tag(22, "enum", dark: false)
#tag(54, "enum strings", dark: false)
#tag(133, "enumerate positions", dark: false)
#tag(76, "environment", dark: false)
#tag(134, "equality", dark: false)
#tag(60, "except", dark: false)
#tag(60, "exception handlers", dark: false)
#tag(23, "excl", dark: false)
#tag(96, "export", dark: false)
#tag(93, "export marker", dark: false)
#tag(96, "facade", dark: false)
#tag(113, "failed future", dark: false)
#tag(54, "fallback", dark: false)
#tag(115, "fetchAdd", dark: false)
#tag(66, "field access", dark: false)
#tag(21, "fields", dark: false)
#tag(104, "File", dark: false)
#tag(40, "filterIt", dark: false)
#tag(61, "finally", dark: false)
#tag(46, "find", dark: false)
#tag(71, "finished", dark: false)
#tag(120, "float", dark: false)
#tag(119, "float conversion", dark: false)
#tag(119, "floor", dark: false)
#tag(122, "floorMod", dark: false)
#tag(104, "fmRead", dark: false)
#tag(48, "fmt", dark: false)
#tag(41, "foldl", dark: false)
#tag(12, "for", dark: false)
#tag(108, "format", dark: false)
#tag(35, "frequency", dark: false)
#tag(94, "from import", dark: false)
#tag(108, "fromUnix", dark: false)
#tag(19, "func", dark: false)

#foot(224)

#mast("A–Z   /   lookup", "Future – IOError", 225)
#rail(((221, false),(222, false),(223, false),(224, false),(225, true),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(111, "Future", dark: false)
#tag(81, "generics", dark: false)
#tag(58, "get", dark: false)
#tag(56, "getInt", dark: false)
#tag(110, "getMonoTime", dark: false)
#tag(99, "getopt", dark: false)
#tag(33, "getOrDefault", dark: false)
#tag(107, "getSectionValue", dark: false)
#tag(34, "grouping", dark: false)
#tag(13, "half-open ranges", dark: false)
#tag(132, "half-open span", dark: false)
#tag(134, "hash", dark: false)
#tag(37, "HashSet", dark: false)
#tag(33, "hasKey", dark: false)
#tag(74, "HeapQueue", dark: false)
#tag(26, "high", dark: false)
#tag(118, "high(int)", dark: false)
#tag(88, "hygiene", dark: false)
#tag(10, "if expression", dark: false)
#tag(132, "implicit iterator", dark: false)
#tag(93, "import", dark: false)
#tag(126, "in-place reorder", dark: false)
#tag(30, "in-place update", dark: false)
#tag(9, "inc", dark: false)
#tag(23, "incl", dark: false)
#tag(130, "index operator", dark: false)
#tag(81, "inference", dark: false)
#tag(80, "inheritance", dark: false)
#tag(109, "initDuration", dark: false)
#tag(34, "initTable", dark: false)
#tag(69, "inline iterator", dark: false)
#tag(109, "inSeconds", dark: false)
#tag(117, "int64", dark: false)
#tag(14, "integer division", dark: false)
#tag(48, "interpolation", dark: false)
#tag(104, "IOError", dark: false)

#foot(225)

#mast("A–Z   /   lookup", "is – mod", 226)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, true),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(85, "is", dark: false)
#tag(93, "isMainModule", dark: false)
#tag(58, "isSome", dark: false)
#tag(39, "it", dark: false)
#tag(132, "items", dark: false)
#tag(69, "iterator", dark: false)
#tag(20, "join", dark: false)
#tag(114, "joinThread", dark: false)
#tag(106, "JSON path", dark: false)
#tag(56, "JsonNode", dark: false)
#tag(105, "jsonTo", dark: false)
#tag(40, "keepItIf", dark: false)
#tag(38, "key removal", dark: false)
#tag(36, "keys", dark: false)
#tag(79, "lambda", dark: false)
#tag(67, "last use", dark: false)
#tag(32, "len", dark: false)
#tag(66, "lent", dark: false)
#tag(9, "let", dark: false)
#tag(103, "line iterator", dark: false)
#tag(103, "lines", dark: false)
#tag(117, "literal suffix", dark: false)
#tag(107, "loadConfig", dark: false)
#tag(116, "Lock", dark: false)
#tag(26, "low", dark: false)
#tag(43, "lowerBound", dark: false)
#tag(65, "lvalue", dark: false)
#tag(91, "macro", dark: false)
#tag(79, "map", dark: false)
#tag(39, "mapIt", dark: false)
#tag(45, "maxsplit", dark: false)
#tag(23, "membership", dark: false)
#tag(80, "method", dark: false)
#tag(34, "mgetOrPut", dark: false)
#tag(30, "mitems", dark: false)
#tag(14, "mod", dark: false)

#foot(226)

#mast("A–Z   /   lookup", "module boundary – pairs iterator", 227)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, true),(228, false),(229, false),(230, false),(231, false),(232, false),))
#tag(95, "module boundary", dark: false)
#tag(96, "module import", dark: false)
#tag(110, "MonoTime", dark: false)
#tag(67, "move", dark: false)
#tag(30, "mpairs", dark: false)
#tag(15, "named arguments", dark: false)
#tag(73, "named block", dark: false)
#tag(26, "narrowing", dark: false)
#tag(73, "nested loops", dark: false)
#tag(64, "nested references", dark: false)
#tag(125, "nested sequence", dark: false)
#tag(59, "newException", dark: false)
#tag(27, "newSeq", dark: false)
#tag(27, "newSeqOfCap", dark: false)
#tag(125, "newSeqWith", dark: false)
#tag(102, "newStringStream", dark: false)
#tag(63, "nil", dark: false)
#tag(91, "NimNode", dark: false)
#tag(91, "nnkInfix", dark: false)
#tag(57, "none", dark: false)
#tag(19, "noSideEffect", dark: false)
#tag(21, "object", dark: false)
#tag(11, "of", dark: false)
#tag(104, "open", dark: false)
#tag(18, "openArray", dark: false)
#tag(129, "operator $", dark: false)
#tag(57, "Option", dark: false)
#tag(58, "Option.map", dark: false)
#tag(63, "ORC", dark: false)
#tag(22, "ord", dark: false)
#tag(36, "OrderedTable", dark: false)
#tag(118, "overflow guard", dark: false)
#tag(19, "overloads", dark: false)
#tag(48, "padding", dark: false)
#tag(12, "pairs", dark: false)
#tag(133, "pairs iterator", dark: false)

#foot(227)

#mast("A–Z   /   lookup", "parallel arrays – reverse", 228)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, true),(229, false),(230, false),(231, false),(232, false),))
#tag(124, "parallel arrays", dark: false)
#tag(54, "parseEnum", dark: false)
#tag(51, "parseInt", dark: false)
#tag(56, "parseJson", dark: false)
#tag(99, "parseopt", dark: false)
#tag(100, "paths", dark: false)
#tag(53, "pattern end", dark: false)
#tag(29, "pop", dark: false)
#tag(72, "popFirst", dark: false)
#tag(92, "pragmas", dark: false)
#tag(75, "predicate", dark: false)
#tag(40, "predicates", dark: false)
#tag(95, "private fields", dark: false)
#tag(15, "proc", dark: false)
#tag(75, "proc type", dark: false)
#tag(131, "property setter", dark: false)
#tag(74, "push", dark: false)
#tag(94, "qualified call", dark: false)
#tag(59, "raise", dark: false)
#tag(62, "raises list", dark: false)
#tag(62, "raises pragma", dark: false)
#tag(26, "range", dark: false)
#tag(11, "ranges", dark: false)
#tag(66, "read-only borrow", dark: false)
#tag(101, "readFile", dark: false)
#tag(102, "readLine", dark: false)
#tag(55, "readRow", dark: false)
#tag(63, "ref object", dark: false)
#tag(122, "remainder", dark: false)
#tag(125, "repeat", dark: false)
#tag(47, "replace", dark: false)
#tag(16, "result", dark: false)
#tag(71, "resume", dark: false)
#tag(60, "rethrow", dark: false)
#tag(17, "return", dark: false)
#tag(126, "reverse", dark: false)

#foot(228)

#mast("A–Z   /   lookup", "reversed – std/algorithm", 229)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, true),(230, false),(231, false),(232, false),))
#tag(126, "reversed", dark: false)
#tag(46, "rfind", dark: false)
#tag(80, "RootObj", dark: false)
#tag(50, "Rune", dark: false)
#tag(49, "runeLen", dark: false)
#tag(50, "runes", dark: false)
#tag(97, "runnableExamples", dark: false)
#tag(53, "scanf", dark: false)
#tag(112, "scheduling", dark: false)
#tag(61, "scope exit", dark: false)
#tag(27, "seq", dark: false)
#tag(31, "sequence assignment", dark: false)
#tag(106, "serialization", dark: false)
#tag(23, "set", dark: false)
#tag(32, "setLen", dark: false)
#tag(131, "setter syntax", dark: false)
#tag(64, "shallow copy", dark: false)
#tag(121, "shl", dark: false)
#tag(10, "short circuit", dark: false)
#tag(44, "short-circuiting", dark: false)
#tag(121, "shr", dark: false)
#tag(67, "sink", dark: false)
#tag(28, "slices", dark: false)
#tag(57, "some", dark: false)
#tag(82, "SomeNumber", dark: false)
#tag(42, "sort", dark: false)
#tag(128, "sort key", dark: false)
#tag(128, "sorted", dark: false)
#tag(127, "sorted input", dark: false)
#tag(128, "sortedByIt", dark: false)
#tag(45, "split", dark: false)
#tag(100, "splitFile", dark: false)
#tag(47, "startsWith", dark: false)
#tag(87, "static block", dark: false)
#tag(84, "static[int]", dark: false)
#tag(42, "std/algorithm", dark: false)

#foot(229)

#mast("A–Z   /   lookup", "std/atomics – Thread", 230)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, true),(231, false),(232, false),))
#tag(115, "std/atomics", dark: false)
#tag(72, "std/deques", dark: false)
#tag(134, "std/hashes", dark: false)
#tag(74, "std/heapqueue", dark: false)
#tag(56, "std/json", dark: false)
#tag(105, "std/jsonutils", dark: false)
#tag(116, "std/locks", dark: false)
#tag(91, "std/macros", dark: false)
#tag(119, "std/math", dark: false)
#tag(110, "std/monotimes", dark: false)
#tag(57, "std/options", dark: false)
#tag(100, "std/os", dark: false)
#tag(107, "std/parsecfg", dark: false)
#tag(55, "std/parsecsv", dark: false)
#tag(52, "std/parseutils", dark: false)
#tag(39, "std/sequtils", dark: false)
#tag(37, "std/sets", dark: false)
#tag(102, "std/streams", dark: false)
#tag(48, "std/strformat", dark: false)
#tag(53, "std/strscans", dark: false)
#tag(45, "std/strutils", dark: false)
#tag(77, "std/sugar", dark: false)
#tag(123, "std/sugar", dark: false)
#tag(33, "std/tables", dark: false)
#tag(108, "std/times", dark: false)
#tag(49, "string", dark: false)
#tag(129, "stringification", dark: false)
#tag(45, "strip", dark: false)
#tag(85, "structural constraint", dark: false)
#tag(46, "substr", dark: false)
#tag(33, "Table", dark: false)
#tag(38, "Table.pop", dark: false)
#tag(38, "take", dark: false)
#tag(88, "template", dark: false)
#tag(98, "test table", dark: false)
#tag(114, "Thread", dark: false)

#foot(230)

#mast("A–Z   /   lookup", "toCountTable – withLock", 231)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, true),(232, false),))
#tag(35, "toCountTable", dark: false)
#tag(106, "toJson", dark: false)
#tag(120, "tolerance", dark: false)
#tag(47, "toLowerAscii", dark: false)
#tag(18, "toOpenArray", dark: false)
#tag(50, "toUTF8", dark: false)
#tag(51, "try expression", dark: false)
#tag(16, "tuple", dark: false)
#tag(70, "tuple iterator", dark: false)
#tag(82, "type class", dark: false)
#tag(24, "type conversions", dark: false)
#tag(81, "type parameter", dark: false)
#tag(86, "type test", dark: false)
#tag(83, "typedesc", dark: false)
#tag(83, "typeof", dark: false)
#tag(15, "UFCS", dark: false)
#tag(117, "uint8", dark: false)
#tag(89, "untyped", dark: false)
#tag(124, "unzip", dark: false)
#tag(43, "upperBound", dark: false)
#tag(108, "utc", dark: false)
#tag(49, "UTF-8", dark: false)
#tag(50, "validateUtf8", dark: false)
#tag(31, "value semantics", dark: false)
#tag(51, "ValueError", dark: false)
#tag(36, "values", dark: false)
#tag(9, "var", dark: false)
#tag(17, "var parameter", dark: false)
#tag(65, "var return", dark: false)
#tag(20, "varargs", dark: false)
#tag(25, "variant", dark: false)
#tag(111, "waitFor", dark: false)
#tag(86, "when", dark: false)
#tag(90, "when compiles", dark: false)
#tag(13, "while", dark: false)
#tag(116, "withLock", dark: false)

#foot(231)

#mast("A–Z   /   lookup", "wrapping – zip", 232)
#rail(((221, false),(222, false),(223, false),(224, false),(225, false),(226, false),))
#rail(((227, false),(228, false),(229, false),(230, false),(231, false),(232, true),))
#tag(117, "wrapping", dark: false)
#tag(103, "writeFile", dark: false)
#tag(101, "writeLine", dark: false)
#tag(69, "yield", dark: false)
#tag(124, "zip", dark: false)

#foot(232)
