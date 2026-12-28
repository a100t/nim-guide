# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v12.html)** · [367-page PDF](nim-v12.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v12-examples.zip) · [Typst](nim-v12.typ)

**v12** · Adds 60 forms for literals, ordinal types, assignment, operator declarations, generic dispatch and resumable iterators.

Open the downloaded HTML or `index.html` locally. Choose a mode beside any sheet. **Next** keeps that mode. Correct answers light up the numbered markers. **Reset sheet** clears answers and closes reveals. No JavaScript or network connection is required.

[Forms](nim-v12.pdf#page=10) | [Gaps](nim-v12.pdf#page=106) | [Lines](nim-v12.pdf#page=253) | [Imports](nim-v12.pdf#page=227) | [Results](nim-v12.pdf#page=229) | [Repairs](nim-v12.pdf#page=349) | [Symbols](nim-v12.pdf#page=202) | [A–Z](nim-v12.pdf#page=211)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v12.pdf#page=77) · [Predict their results](nim-v12.pdf#page=236)

## Pick a sheet

| Sheets | Topic | Forms | Gaps | Lines | Results |
| --- | --- | --- | --- | --- | --- |
| 01–06 | Declarations & literals | [p. 10](nim-v12.pdf#page=10) | [p. 106](nim-v12.pdf#page=106) | [p. 253](nim-v12.pdf#page=253) | — |
| 07–12 | Expressions & calls | [p. 16](nim-v12.pdf#page=16) | [p. 112](nim-v12.pdf#page=112) | [p. 259](nim-v12.pdf#page=259) | — |
| 13–18 | Control flow | [p. 22](nim-v12.pdf#page=22) | [p. 118](nim-v12.pdf#page=118) | [p. 265](nim-v12.pdf#page=265) | — |
| 19–24 | Built-in types | [p. 28](nim-v12.pdf#page=28) | [p. 124](nim-v12.pdf#page=124) | [p. 271](nim-v12.pdf#page=271) | — |
| 25–30 | Routine syntax | [p. 34](nim-v12.pdf#page=34) | [p. 130](nim-v12.pdf#page=130) | [p. 277](nim-v12.pdf#page=277) | — |
| 31–36 | Objects & indirection | [p. 40](nim-v12.pdf#page=40) | [p. 136](nim-v12.pdf#page=136) | [p. 283](nim-v12.pdf#page=283) | — |
| 37–42 | Generic syntax | [p. 46](nim-v12.pdf#page=46) | [p. 142](nim-v12.pdf#page=142) | [p. 289](nim-v12.pdf#page=289) | — |
| 43–48 | Callables & operators | [p. 52](nim-v12.pdf#page=52) | [p. 148](nim-v12.pdf#page=148) | [p. 295](nim-v12.pdf#page=295) | — |
| 49–54 | Templates & macros | [p. 58](nim-v12.pdf#page=58) | [p. 154](nim-v12.pdf#page=154) | [p. 301](nim-v12.pdf#page=301) | — |
| 55–60 | Imports & pragmas | [p. 64](nim-v12.pdf#page=64) | [p. 160](nim-v12.pdf#page=160) | [p. 307](nim-v12.pdf#page=307) | — |
| 61–66 | Text & conversion | [p. 70](nim-v12.pdf#page=70) | [p. 166](nim-v12.pdf#page=166) | [p. 313](nim-v12.pdf#page=313) | [p. 229](nim-v12.pdf#page=229) |
| 67–72 | Sequences & ordering | [p. 76](nim-v12.pdf#page=76) | [p. 172](nim-v12.pdf#page=172) | [p. 319](nim-v12.pdf#page=319) | [p. 235](nim-v12.pdf#page=235) |
| 73–78 | Tables, sets & queues | [p. 82](nim-v12.pdf#page=82) | [p. 178](nim-v12.pdf#page=178) | [p. 325](nim-v12.pdf#page=325) | [p. 241](nim-v12.pdf#page=241) |
| 79–84 | Options, JSON & utilities | [p. 88](nim-v12.pdf#page=88) | [p. 184](nim-v12.pdf#page=184) | [p. 331](nim-v12.pdf#page=331) | [p. 247](nim-v12.pdf#page=247) |
| 85–90 | Literal & expression details | [p. 94](nim-v12.pdf#page=94) | [p. 190](nim-v12.pdf#page=190) | [p. 337](nim-v12.pdf#page=337) | — |
| 91–96 | Type-directed syntax | [p. 100](nim-v12.pdf#page=100) | [p. 196](nim-v12.pdf#page=196) | [p. 343](nim-v12.pdf#page=343) | — |

## Practice

- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

96 sheets · 480 forms · 70 checked rejections · 120 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v12](nim-v12.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v12.html) · [ZIP](nim-v12-examples.zip) · Adds 60 forms for literals, ordinal types, assignment, operator declarations, generic dispatch and resumable iterators.
- [v11](nim-v11.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11.html) · [ZIP](nim-v11-examples.zip) · Repair rejected lines. Type a correction, then compare it with the compiler-checked form and its rule.
- [v10](nim-v10.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v10.html) · [ZIP](nim-v10-examples.zip) · Start a drill before seeing the answer. Includes 84 whole-line PDF sheets, direct practice links and per-mode feedback.

Earlier: [v9](nim-v9.pdf) · [v8](nim-v8.pdf) · [v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)
