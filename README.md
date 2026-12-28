# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v20.html)** · [616-page PDF](nim-v20.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v20-examples.zip) · [Typst](nim-v20.typ)

**v20** · 48 mixed rounds and an exam mode. Delay feedback until the end, then recall only the missed spellings.

Open the downloaded HTML or `index.html` locally. Choose a mode beside any sheet. **Next** keeps that mode. Correct answers light up the numbered markers. **Reset sheet** clears answers and closes reveals. No JavaScript or network connection is required.

[Forms](nim-v20.pdf#page=13) | [Gaps](nim-v20.pdf#page=145) | [Lines](nim-v20.pdf#page=360) | [Imports](nim-v20.pdf#page=308) | [Results](nim-v20.pdf#page=312) | [Repairs](nim-v20.pdf#page=492) | [Mixed recall](nim-v20.pdf#page=518) | [Symbols](nim-v20.pdf#page=277) | [A–Z](nim-v20.pdf#page=286)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v20.pdf#page=80) · [Predict their results](nim-v20.pdf#page=319)

## Pick a sheet

| Sheets | Topic | Forms | Gaps | Lines | Results |
| --- | --- | --- | --- | --- | --- |
| 01–06 | Declarations & literals | [p. 13](nim-v20.pdf#page=13) | [p. 145](nim-v20.pdf#page=145) | [p. 360](nim-v20.pdf#page=360) | — |
| 07–12 | Expressions & calls | [p. 19](nim-v20.pdf#page=19) | [p. 151](nim-v20.pdf#page=151) | [p. 366](nim-v20.pdf#page=366) | — |
| 13–18 | Control flow | [p. 25](nim-v20.pdf#page=25) | [p. 157](nim-v20.pdf#page=157) | [p. 372](nim-v20.pdf#page=372) | — |
| 19–24 | Built-in types | [p. 31](nim-v20.pdf#page=31) | [p. 163](nim-v20.pdf#page=163) | [p. 378](nim-v20.pdf#page=378) | — |
| 25–30 | Routine syntax | [p. 37](nim-v20.pdf#page=37) | [p. 169](nim-v20.pdf#page=169) | [p. 384](nim-v20.pdf#page=384) | — |
| 31–36 | Objects & indirection | [p. 43](nim-v20.pdf#page=43) | [p. 175](nim-v20.pdf#page=175) | [p. 390](nim-v20.pdf#page=390) | — |
| 37–42 | Generic syntax | [p. 49](nim-v20.pdf#page=49) | [p. 181](nim-v20.pdf#page=181) | [p. 396](nim-v20.pdf#page=396) | — |
| 43–48 | Callables & operators | [p. 55](nim-v20.pdf#page=55) | [p. 187](nim-v20.pdf#page=187) | [p. 402](nim-v20.pdf#page=402) | — |
| 49–54 | Templates & macros | [p. 61](nim-v20.pdf#page=61) | [p. 193](nim-v20.pdf#page=193) | [p. 408](nim-v20.pdf#page=408) | — |
| 55–60 | Imports & pragmas | [p. 67](nim-v20.pdf#page=67) | [p. 199](nim-v20.pdf#page=199) | [p. 414](nim-v20.pdf#page=414) | — |
| 61–66 | Text & conversion | [p. 73](nim-v20.pdf#page=73) | [p. 205](nim-v20.pdf#page=205) | [p. 420](nim-v20.pdf#page=420) | [p. 312](nim-v20.pdf#page=312) |
| 67–72 | Sequences & ordering | [p. 79](nim-v20.pdf#page=79) | [p. 211](nim-v20.pdf#page=211) | [p. 426](nim-v20.pdf#page=426) | [p. 318](nim-v20.pdf#page=318) |
| 73–78 | Tables, sets & queues | [p. 85](nim-v20.pdf#page=85) | [p. 217](nim-v20.pdf#page=217) | [p. 432](nim-v20.pdf#page=432) | [p. 324](nim-v20.pdf#page=324) |
| 79–84 | Options, JSON & utilities | [p. 91](nim-v20.pdf#page=91) | [p. 223](nim-v20.pdf#page=223) | [p. 438](nim-v20.pdf#page=438) | [p. 330](nim-v20.pdf#page=330) |
| 85–90 | Literal & expression details | [p. 97](nim-v20.pdf#page=97) | [p. 229](nim-v20.pdf#page=229) | [p. 444](nim-v20.pdf#page=444) | — |
| 91–96 | Type-directed syntax | [p. 103](nim-v20.pdf#page=103) | [p. 235](nim-v20.pdf#page=235) | [p. 450](nim-v20.pdf#page=450) | — |
| 97–102 | Text operations | [p. 109](nim-v20.pdf#page=109) | [p. 241](nim-v20.pdf#page=241) | [p. 456](nim-v20.pdf#page=456) | [p. 336](nim-v20.pdf#page=336) |
| 103–108 | Collection expressions | [p. 115](nim-v20.pdf#page=115) | [p. 247](nim-v20.pdf#page=247) | [p. 462](nim-v20.pdf#page=462) | [p. 342](nim-v20.pdf#page=342) |
| 109–114 | Values & expression boundaries | [p. 121](nim-v20.pdf#page=121) | [p. 253](nim-v20.pdf#page=253) | [p. 468](nim-v20.pdf#page=468) | — |
| 115–120 | Implicit forms & expansion | [p. 127](nim-v20.pdf#page=127) | [p. 259](nim-v20.pdf#page=259) | [p. 474](nim-v20.pdf#page=474) | — |
| 121–126 | Character & parser forms | [p. 133](nim-v20.pdf#page=133) | [p. 265](nim-v20.pdf#page=265) | [p. 480](nim-v20.pdf#page=480) | [p. 348](nim-v20.pdf#page=348) |
| 127–132 | Bit, type & sequence forms | [p. 139](nim-v20.pdf#page=139) | [p. 271](nim-v20.pdf#page=271) | [p. 486](nim-v20.pdf#page=486) | [p. 354](nim-v20.pdf#page=354) |

## Practice

- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **[Blocks](nim-v20.pdf#page=567):** write whole constructs using two spaces per indentation level. Try `recall block 3` or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`.
- **Shuffle:** compile `nim c recall.nim` inside the extracted ZIP. On Windows, run `.\recall.exe all 10`, then `.\recall.exe review`. On other platforms use `./recall`. Use `:show` to mark a miss, `:context` for earlier bindings and `:quit` to finish. Only missed card IDs are saved locally. [All commands](nim-v20.pdf#page=616)
- **Retry:** the trainer points to the first differing character before showing the answer. A correct retry stays in review until the next first-try success. `recall status` lists pending cards. Use `recall carry PATH` to merge IDs from a previous progress file.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- **Mixed:** choose a five-question round and check **Hide feedback** to test yourself. The kit has `mixed.md` and `mixed-key.md` for offline practice.
- **Exam:** run `recall exam 20` for 20 shuffled blanks, one attempt each. Corrections appear after the score. Use `:show` to skip and mark a miss. Run `recall review` to practice missed items.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

132 sheets · 660 forms · 97 checked rejections · 240 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v20](nim-v20.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v20.html) · [ZIP](nim-v20-examples.zip) · 48 mixed rounds and an exam mode. Delay feedback until the end, then recall only the missed spellings.
- [v19](nim-v19.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v19.html) · [ZIP](nim-v19-examples.zip) · Adds 60 checked library calls on characters, strings, parsing, configuration, sets of bits, enums, type traits and sequence groups.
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
