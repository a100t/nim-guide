# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v18.html)** · [538-page PDF](nim-v18.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v18-examples.zip) · [Typst](nim-v18.typ)

**v18** · Adds 60 forms for mutation, control flow, implicit iterators, overloads, references and metaprogramming. Each new sheet runs its own assertions.

Open the downloaded HTML or `index.html` locally. Choose a mode beside any sheet. **Next** keeps that mode. Correct answers light up the numbered markers. **Reset sheet** clears answers and closes reveals. No JavaScript or network connection is required.

[Forms](nim-v18.pdf#page=12) | [Gaps](nim-v18.pdf#page=132) | [Lines](nim-v18.pdf#page=320) | [Imports](nim-v18.pdf#page=281) | [Results](nim-v18.pdf#page=284) | [Repairs](nim-v18.pdf#page=440) | [Mixed recall](nim-v18.pdf#page=464) | [Symbols](nim-v18.pdf#page=252) | [A–Z](nim-v18.pdf#page=261)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v18.pdf#page=79) · [Predict their results](nim-v18.pdf#page=291)

## Pick a sheet

| Sheets | Topic | Forms | Gaps | Lines | Results |
| --- | --- | --- | --- | --- | --- |
| 01–06 | Declarations & literals | [p. 12](nim-v18.pdf#page=12) | [p. 132](nim-v18.pdf#page=132) | [p. 320](nim-v18.pdf#page=320) | — |
| 07–12 | Expressions & calls | [p. 18](nim-v18.pdf#page=18) | [p. 138](nim-v18.pdf#page=138) | [p. 326](nim-v18.pdf#page=326) | — |
| 13–18 | Control flow | [p. 24](nim-v18.pdf#page=24) | [p. 144](nim-v18.pdf#page=144) | [p. 332](nim-v18.pdf#page=332) | — |
| 19–24 | Built-in types | [p. 30](nim-v18.pdf#page=30) | [p. 150](nim-v18.pdf#page=150) | [p. 338](nim-v18.pdf#page=338) | — |
| 25–30 | Routine syntax | [p. 36](nim-v18.pdf#page=36) | [p. 156](nim-v18.pdf#page=156) | [p. 344](nim-v18.pdf#page=344) | — |
| 31–36 | Objects & indirection | [p. 42](nim-v18.pdf#page=42) | [p. 162](nim-v18.pdf#page=162) | [p. 350](nim-v18.pdf#page=350) | — |
| 37–42 | Generic syntax | [p. 48](nim-v18.pdf#page=48) | [p. 168](nim-v18.pdf#page=168) | [p. 356](nim-v18.pdf#page=356) | — |
| 43–48 | Callables & operators | [p. 54](nim-v18.pdf#page=54) | [p. 174](nim-v18.pdf#page=174) | [p. 362](nim-v18.pdf#page=362) | — |
| 49–54 | Templates & macros | [p. 60](nim-v18.pdf#page=60) | [p. 180](nim-v18.pdf#page=180) | [p. 368](nim-v18.pdf#page=368) | — |
| 55–60 | Imports & pragmas | [p. 66](nim-v18.pdf#page=66) | [p. 186](nim-v18.pdf#page=186) | [p. 374](nim-v18.pdf#page=374) | — |
| 61–66 | Text & conversion | [p. 72](nim-v18.pdf#page=72) | [p. 192](nim-v18.pdf#page=192) | [p. 380](nim-v18.pdf#page=380) | [p. 284](nim-v18.pdf#page=284) |
| 67–72 | Sequences & ordering | [p. 78](nim-v18.pdf#page=78) | [p. 198](nim-v18.pdf#page=198) | [p. 386](nim-v18.pdf#page=386) | [p. 290](nim-v18.pdf#page=290) |
| 73–78 | Tables, sets & queues | [p. 84](nim-v18.pdf#page=84) | [p. 204](nim-v18.pdf#page=204) | [p. 392](nim-v18.pdf#page=392) | [p. 296](nim-v18.pdf#page=296) |
| 79–84 | Options, JSON & utilities | [p. 90](nim-v18.pdf#page=90) | [p. 210](nim-v18.pdf#page=210) | [p. 398](nim-v18.pdf#page=398) | [p. 302](nim-v18.pdf#page=302) |
| 85–90 | Literal & expression details | [p. 96](nim-v18.pdf#page=96) | [p. 216](nim-v18.pdf#page=216) | [p. 404](nim-v18.pdf#page=404) | — |
| 91–96 | Type-directed syntax | [p. 102](nim-v18.pdf#page=102) | [p. 222](nim-v18.pdf#page=222) | [p. 410](nim-v18.pdf#page=410) | — |
| 97–102 | Text operations | [p. 108](nim-v18.pdf#page=108) | [p. 228](nim-v18.pdf#page=228) | [p. 416](nim-v18.pdf#page=416) | [p. 308](nim-v18.pdf#page=308) |
| 103–108 | Collection expressions | [p. 114](nim-v18.pdf#page=114) | [p. 234](nim-v18.pdf#page=234) | [p. 422](nim-v18.pdf#page=422) | [p. 314](nim-v18.pdf#page=314) |
| 109–114 | Values & expression boundaries | [p. 120](nim-v18.pdf#page=120) | [p. 240](nim-v18.pdf#page=240) | [p. 428](nim-v18.pdf#page=428) | — |
| 115–120 | Implicit forms & expansion | [p. 126](nim-v18.pdf#page=126) | [p. 246](nim-v18.pdf#page=246) | [p. 434](nim-v18.pdf#page=434) | — |

## Practice

- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **[Blocks](nim-v18.pdf#page=489):** write whole constructs using two spaces per indentation level. Try `recall block 3` or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`.
- **Shuffle:** compile `nim c recall.nim` inside the extracted ZIP. On Windows, run `.\recall.exe all 10`, then `.\recall.exe review`. On other platforms use `./recall`. Use `:show` to mark a miss, `:context` for earlier bindings and `:quit` to finish. Only missed card IDs are saved locally. [All commands](nim-v18.pdf#page=538)
- **Retry:** the trainer points to the first differing character before showing the answer. A correct retry stays in review until the next first-try success. `recall status` lists pending cards. Use `recall carry PATH` to merge IDs from a previous progress file.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- **Mixed:** choose a five-question round. Each blank comes from a different part of the guide. The kit has `mixed.md` and `mixed-key.md` for offline practice.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

120 sheets · 600 forms · 89 checked rejections · 180 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v18](nim-v18.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v18.html) · [ZIP](nim-v18-examples.zip) · Adds 60 forms for mutation, control flow, implicit iterators, overloads, references and metaprogramming. Each new sheet runs its own assertions.
- [v17](nim-v17.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v17.html) · [ZIP](nim-v17-examples.zip) · Write 24 complete Nim constructs with indentation. Each exercise has a runnable check and a separate answer.
- [v16](nim-v16.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v16.html) · [ZIP](nim-v16-examples.zip) · Retry a miss at the first differing character. Inspect the review queue or import missed IDs from an earlier kit.
- [v15](nim-v15.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v15.html) · [ZIP](nim-v15-examples.zip) · Shuffled practice in Nim. Pick a mode and sheet, keep a local list of misses, and clear them by recalling the answers later.
- [v14](nim-v14.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v14.html) · [ZIP](nim-v14-examples.zip) · Mix 120 forms in 24 five-question rounds. Each round contrasts spellings from different sheets and links directly to the originals.
- [v13](nim-v13.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v13.html) · [ZIP](nim-v13-examples.zip) · Adds 60 checked library expressions: text, cursor parsing, streams, sequences, sets, table references, options and arithmetic.
- [v12](nim-v12.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v12.html) · [ZIP](nim-v12-examples.zip) · Adds 60 forms for literals, ordinal types, assignment, operator declarations, generic dispatch and resumable iterators.
- [v11](nim-v11.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11.html) · [ZIP](nim-v11-examples.zip) · Repair rejected lines. Type a correction, then compare it with the compiler-checked form and its rule.
- [v10](nim-v10.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v10.html) · [ZIP](nim-v10-examples.zip) · Start a drill before seeing the answer. Includes 84 whole-line PDF sheets, direct practice links and per-mode feedback.

Earlier: [v9](nim-v9.pdf) · [v8](nim-v8.pdf) · [v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)
