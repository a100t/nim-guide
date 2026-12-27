# Nim 2.4.2 · Syntax

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v8.html)** · [PDF](nim-v8.pdf) · [Nim drill files](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v8-examples.zip) · [Typst](nim-v8.typ)

```nim
func f(x, y: int): int = x + y
let d = f(y = 2, x = 1)
```

`:` declares parameter types and the return type. `=` introduces the body and supplies named arguments.

```nim
type Point = object
  x, y: int
var p = Point(x: 1, y: 2)
```

Constructor fields use `:`. [Compare the same symbols in different positions.](nim-v8.pdf#page=127)

## Train on five forms at a time

Open the downloaded HTML in a browser, or open `index.html` locally. Each sheet has three modes:

1. **Forms** — memorize the five spellings and the punctuation that distinguishes them.
2. **Gaps** — supply the missing syntax in each expression or declaration.
3. **Lines** — write the entire target line from memory. Omit leading indentation. **Show the frame** gives you a cue without revealing the missing tokens.

The trainer checks exact spelling and spacing. In the extracted kit, replace `___` in `gap/s01.nim` or `line/s01.nim` and run `nim check line/s01.nim` for the latter. Compare other valid spellings with `answer/s01.nim`.

| Sheets | Syntax | Forms | Drills |
| --- | --- | --- | --- |
| 01–06 | Bindings, sections, numbers, strings, names | [p. 7](nim-v8.pdf#page=7) | [p. 67](nim-v8.pdf#page=67) |
| 07–12 | Operators, grouping, calls, command syntax | [p. 13](nim-v8.pdf#page=13) | [p. 73](nim-v8.pdf#page=73) |
| 13–18 | Branches, case arms, loop forms, exceptions | [p. 19](nim-v8.pdf#page=19) | [p. 79](nim-v8.pdf#page=79) |
| 19–24 | Tuples, arrays, sequences, slices, sets, conversions | [p. 25](nim-v8.pdf#page=25) | [p. 85](nim-v8.pdf#page=85) |
| 25–30 | Routine signatures, `var`, `lent`, `sink`, `varargs`, iterators | [p. 31](nim-v8.pdf#page=31) | [p. 91](nim-v8.pdf#page=91) |
| 31–36 | Enums, objects, variants, `ref`, methods, pointers | [p. 37](nim-v8.pdf#page=37) | [p. 97](nim-v8.pdf#page=97) |
| 37–42 | Generics, constraints, concepts, `typedesc`, `static` | [p. 43](nim-v8.pdf#page=43) | [p. 103](nim-v8.pdf#page=103) |
| 43–48 | Procedure types, closures, `do`, arrows, operators, setters | [p. 49](nim-v8.pdf#page=49) | [p. 109](nim-v8.pdf#page=109) |
| 49–54 | Templates, name binding, compile-time checks, macros | [p. 55](nim-v8.pdf#page=55) | [p. 115](nim-v8.pdf#page=115) |
| 55–60 | Imports, exports, pragmas, effects, foreign and async declarations | [p. 61](nim-v8.pdf#page=61) | [p. 121](nim-v8.pdf#page=121) |

**[Symbols](nim-v8.pdf#page=127)** · **[A–Z](nim-v8.pdf#page=133)** · [Authoring and verification](CONTEXT.md)

Nim 2.4.2 checked 60 complete modules containing 300 forms and rejected 45 single-substitution variants. The offline trainer has 300 gap prompts and 300 whole-line prompts.

<details><summary>Earlier editions</summary>

[v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)

</details>
