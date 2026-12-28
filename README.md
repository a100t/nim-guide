# Nim 2.4.2 · Syntax and standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v9.html)** · [PDF](nim-v9.pdf) · [Nim drill files](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v9-examples.zip) · [Typst](nim-v9.typ)

```nim
import std/sequtils

var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert zs == @[2, 3]
doAssert xs == @[1, 2, 3]
```

`filterIt` returns a new sequence. `it` is the current element.

```nim
xs.keepItIf(it > 1)
doAssert xs == @[2, 3]
```

`keepItIf` changes `xs` in place. [Study the five forms](nim-v9.pdf#page=76) · [Fill the gaps](nim-v9.pdf#page=160) · [Predict the results](nim-v9.pdf#page=208)

## Standard library

Each sheet starts with the import. The five expressions share bindings and run in order. Each check appears directly below its expression.

| Sheets | Modules | Forms | Gaps | Results |
| --- | --- | --- | --- | --- |
| 61–66 | `strutils`, `strformat`, `parseutils`, `strscans`, `unicode` | [p. 69](nim-v9.pdf#page=69) | [p. 153](nim-v9.pdf#page=153) | [p. 201](nim-v9.pdf#page=201) |
| 67–72 | `sequtils`, `algorithm`, `sugar` | [p. 75](nim-v9.pdf#page=75) | [p. 159](nim-v9.pdf#page=159) | [p. 207](nim-v9.pdf#page=207) |
| 73–78 | `tables`, `sets`, `deques`, `heapqueue` | [p. 81](nim-v9.pdf#page=81) | [p. 165](nim-v9.pdf#page=165) | [p. 213](nim-v9.pdf#page=213) |
| 79–84 | `options`, `json`, `jsonutils`, `math`, `times`, `os` | [p. 87](nim-v9.pdf#page=87) | [p. 171](nim-v9.pdf#page=171) | [p. 219](nim-v9.pdf#page=219) |

[Look up an import](nim-v9.pdf#page=199) · [Copy or mutate?](nim-v9.pdf#page=183) · [Similar calls](nim-v9.pdf#page=184)

## Train on five forms at a time

Open the downloaded HTML in a browser, or open `index.html` locally.

1. **Forms** — memorize the five spellings and the punctuation that distinguishes them.
2. **Gaps** — supply the missing syntax in each expression or declaration.
3. **Lines** — write the entire target line without leading indentation. The cue lists the other words and literals in order. **Show the frame** reveals the surrounding syntax.
4. **Results** — on sheets 61–84, supply the missing right-hand side of each assertion. Include quotes on strings and the `@` prefix on sequence literals.

The trainer checks the spelling and spacing shown in Forms. In the extracted kit, replace `___` in the file you want to practice. Use `nim check line/s01.nim` to check syntax and types, or `nim c -r result/s68.nim` to run your five assertions. A passing run is silent. Run `nim c -r library.nim` to check all 120 library answers.

| Sheets | Syntax | Forms | Drills |
| --- | --- | --- | --- |
| 01–06 | Bindings, sections, numbers, strings, names | [p. 9](nim-v9.pdf#page=9) | [p. 93](nim-v9.pdf#page=93) |
| 07–12 | Operators, grouping, calls, command syntax | [p. 15](nim-v9.pdf#page=15) | [p. 99](nim-v9.pdf#page=99) |
| 13–18 | Branches, case arms, loop forms, exceptions | [p. 21](nim-v9.pdf#page=21) | [p. 105](nim-v9.pdf#page=105) |
| 19–24 | Tuples, arrays, sequences, slices, sets, conversions | [p. 27](nim-v9.pdf#page=27) | [p. 111](nim-v9.pdf#page=111) |
| 25–30 | Routine signatures, `var`, `lent`, `sink`, `varargs`, iterators | [p. 33](nim-v9.pdf#page=33) | [p. 117](nim-v9.pdf#page=117) |
| 31–36 | Enums, objects, variants, `ref`, methods, pointers | [p. 39](nim-v9.pdf#page=39) | [p. 123](nim-v9.pdf#page=123) |
| 37–42 | Generics, constraints, concepts, `typedesc`, `static` | [p. 45](nim-v9.pdf#page=45) | [p. 129](nim-v9.pdf#page=129) |
| 43–48 | Procedure types, closures, `do`, arrows, operators, setters | [p. 51](nim-v9.pdf#page=51) | [p. 135](nim-v9.pdf#page=135) |
| 49–54 | Templates, name binding, compile-time checks, macros | [p. 57](nim-v9.pdf#page=57) | [p. 141](nim-v9.pdf#page=141) |
| 55–60 | Imports, exports, pragmas, effects, foreign and async declarations | [p. 63](nim-v9.pdf#page=63) | [p. 147](nim-v9.pdf#page=147) |

**[Symbols](nim-v9.pdf#page=177)** · **[A–Z](nim-v9.pdf#page=185)** · [Authoring and verification](CONTEXT.md)

Nim 2.4.2 checked 84 complete modules containing 420 forms, rejected 58 single-substitution variants and executed 120 library assertions. The offline trainer has 420 gap prompts, 420 whole-line prompts and 120 result prompts.

<details><summary>Earlier editions</summary>

[v8](nim-v8.pdf) · [v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)

</details>
