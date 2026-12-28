# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11.html)** · [324-page PDF](nim-v11.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11-examples.zip) · [Typst](nim-v11.typ)

**v11** · Repair rejected lines. Type a correction, then compare it with the compiler-checked form and its rule.

Open the downloaded HTML or `index.html` locally. Choose a mode beside any sheet. **Next** keeps that mode. Correct answers light up the numbered markers. **Reset sheet** clears answers and closes reveals. No JavaScript or network connection is required.

[Forms](nim-v11.pdf#page=9) | [Gaps](nim-v11.pdf#page=93) | [Lines](nim-v11.pdf#page=225) | [Imports](nim-v11.pdf#page=199) | [Results](nim-v11.pdf#page=201) | [Repairs](nim-v11.pdf#page=309) | [Symbols](nim-v11.pdf#page=177) | [A–Z](nim-v11.pdf#page=185)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v11.pdf#page=76) · [Predict their results](nim-v11.pdf#page=208)

## Pick a sheet

| Sheets | Topic | Forms | Gaps | Lines | Results |
| --- | --- | --- | --- | --- | --- |
| 01–06 | Declarations & literals | [p. 9](nim-v11.pdf#page=9) | [p. 93](nim-v11.pdf#page=93) | [p. 225](nim-v11.pdf#page=225) | — |
| 07–12 | Expressions & calls | [p. 15](nim-v11.pdf#page=15) | [p. 99](nim-v11.pdf#page=99) | [p. 231](nim-v11.pdf#page=231) | — |
| 13–18 | Control flow | [p. 21](nim-v11.pdf#page=21) | [p. 105](nim-v11.pdf#page=105) | [p. 237](nim-v11.pdf#page=237) | — |
| 19–24 | Built-in types | [p. 27](nim-v11.pdf#page=27) | [p. 111](nim-v11.pdf#page=111) | [p. 243](nim-v11.pdf#page=243) | — |
| 25–30 | Routine syntax | [p. 33](nim-v11.pdf#page=33) | [p. 117](nim-v11.pdf#page=117) | [p. 249](nim-v11.pdf#page=249) | — |
| 31–36 | Objects & indirection | [p. 39](nim-v11.pdf#page=39) | [p. 123](nim-v11.pdf#page=123) | [p. 255](nim-v11.pdf#page=255) | — |
| 37–42 | Generic syntax | [p. 45](nim-v11.pdf#page=45) | [p. 129](nim-v11.pdf#page=129) | [p. 261](nim-v11.pdf#page=261) | — |
| 43–48 | Callables & operators | [p. 51](nim-v11.pdf#page=51) | [p. 135](nim-v11.pdf#page=135) | [p. 267](nim-v11.pdf#page=267) | — |
| 49–54 | Templates & macros | [p. 57](nim-v11.pdf#page=57) | [p. 141](nim-v11.pdf#page=141) | [p. 273](nim-v11.pdf#page=273) | — |
| 55–60 | Imports & pragmas | [p. 63](nim-v11.pdf#page=63) | [p. 147](nim-v11.pdf#page=147) | [p. 279](nim-v11.pdf#page=279) | — |
| 61–66 | Text & conversion | [p. 69](nim-v11.pdf#page=69) | [p. 153](nim-v11.pdf#page=153) | [p. 285](nim-v11.pdf#page=285) | [p. 201](nim-v11.pdf#page=201) |
| 67–72 | Sequences & ordering | [p. 75](nim-v11.pdf#page=75) | [p. 159](nim-v11.pdf#page=159) | [p. 291](nim-v11.pdf#page=291) | [p. 207](nim-v11.pdf#page=207) |
| 73–78 | Tables, sets & queues | [p. 81](nim-v11.pdf#page=81) | [p. 165](nim-v11.pdf#page=165) | [p. 297](nim-v11.pdf#page=297) | [p. 213](nim-v11.pdf#page=213) |
| 79–84 | Options, JSON & utilities | [p. 87](nim-v11.pdf#page=87) | [p. 171](nim-v11.pdf#page=171) | [p. 303](nim-v11.pdf#page=303) | [p. 219](nim-v11.pdf#page=219) |

## Practice

- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

84 sheets · 420 forms · 58 checked rejections · 120 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v11](nim-v11.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11.html) · [ZIP](nim-v11-examples.zip) · Repair rejected lines. Type a correction, then compare it with the compiler-checked form and its rule.
- [v10](nim-v10.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v10.html) · [ZIP](nim-v10-examples.zip) · Start a drill before seeing the answer. Includes 84 whole-line PDF sheets, direct practice links and per-mode feedback.

Earlier: [v9](nim-v9.pdf) · [v8](nim-v8.pdf) · [v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)
