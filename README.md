# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v17.html)** · [496-page PDF](nim-v17.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v17-examples.zip) · [Typst](nim-v17.typ)

**v17** · Write 24 complete Nim constructs with indentation. Each exercise has a runnable check and a separate answer.

Open the downloaded HTML or `index.html` locally. Choose a mode beside any sheet. **Next** keeps that mode. Correct answers light up the numbered markers. **Reset sheet** clears answers and closes reveals. No JavaScript or network connection is required.

[Forms](nim-v17.pdf#page=11) | [Gaps](nim-v17.pdf#page=119) | [Lines](nim-v17.pdf#page=293) | [Imports](nim-v17.pdf#page=254) | [Results](nim-v17.pdf#page=257) | [Repairs](nim-v17.pdf#page=401) | [Mixed recall](nim-v17.pdf#page=422) | [Symbols](nim-v17.pdf#page=227) | [A–Z](nim-v17.pdf#page=236)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v17.pdf#page=78) · [Predict their results](nim-v17.pdf#page=264)

## Pick a sheet

| Sheets | Topic | Forms | Gaps | Lines | Results |
| --- | --- | --- | --- | --- | --- |
| 01–06 | Declarations & literals | [p. 11](nim-v17.pdf#page=11) | [p. 119](nim-v17.pdf#page=119) | [p. 293](nim-v17.pdf#page=293) | — |
| 07–12 | Expressions & calls | [p. 17](nim-v17.pdf#page=17) | [p. 125](nim-v17.pdf#page=125) | [p. 299](nim-v17.pdf#page=299) | — |
| 13–18 | Control flow | [p. 23](nim-v17.pdf#page=23) | [p. 131](nim-v17.pdf#page=131) | [p. 305](nim-v17.pdf#page=305) | — |
| 19–24 | Built-in types | [p. 29](nim-v17.pdf#page=29) | [p. 137](nim-v17.pdf#page=137) | [p. 311](nim-v17.pdf#page=311) | — |
| 25–30 | Routine syntax | [p. 35](nim-v17.pdf#page=35) | [p. 143](nim-v17.pdf#page=143) | [p. 317](nim-v17.pdf#page=317) | — |
| 31–36 | Objects & indirection | [p. 41](nim-v17.pdf#page=41) | [p. 149](nim-v17.pdf#page=149) | [p. 323](nim-v17.pdf#page=323) | — |
| 37–42 | Generic syntax | [p. 47](nim-v17.pdf#page=47) | [p. 155](nim-v17.pdf#page=155) | [p. 329](nim-v17.pdf#page=329) | — |
| 43–48 | Callables & operators | [p. 53](nim-v17.pdf#page=53) | [p. 161](nim-v17.pdf#page=161) | [p. 335](nim-v17.pdf#page=335) | — |
| 49–54 | Templates & macros | [p. 59](nim-v17.pdf#page=59) | [p. 167](nim-v17.pdf#page=167) | [p. 341](nim-v17.pdf#page=341) | — |
| 55–60 | Imports & pragmas | [p. 65](nim-v17.pdf#page=65) | [p. 173](nim-v17.pdf#page=173) | [p. 347](nim-v17.pdf#page=347) | — |
| 61–66 | Text & conversion | [p. 71](nim-v17.pdf#page=71) | [p. 179](nim-v17.pdf#page=179) | [p. 353](nim-v17.pdf#page=353) | [p. 257](nim-v17.pdf#page=257) |
| 67–72 | Sequences & ordering | [p. 77](nim-v17.pdf#page=77) | [p. 185](nim-v17.pdf#page=185) | [p. 359](nim-v17.pdf#page=359) | [p. 263](nim-v17.pdf#page=263) |
| 73–78 | Tables, sets & queues | [p. 83](nim-v17.pdf#page=83) | [p. 191](nim-v17.pdf#page=191) | [p. 365](nim-v17.pdf#page=365) | [p. 269](nim-v17.pdf#page=269) |
| 79–84 | Options, JSON & utilities | [p. 89](nim-v17.pdf#page=89) | [p. 197](nim-v17.pdf#page=197) | [p. 371](nim-v17.pdf#page=371) | [p. 275](nim-v17.pdf#page=275) |
| 85–90 | Literal & expression details | [p. 95](nim-v17.pdf#page=95) | [p. 203](nim-v17.pdf#page=203) | [p. 377](nim-v17.pdf#page=377) | — |
| 91–96 | Type-directed syntax | [p. 101](nim-v17.pdf#page=101) | [p. 209](nim-v17.pdf#page=209) | [p. 383](nim-v17.pdf#page=383) | — |
| 97–102 | Text operations | [p. 107](nim-v17.pdf#page=107) | [p. 215](nim-v17.pdf#page=215) | [p. 389](nim-v17.pdf#page=389) | [p. 281](nim-v17.pdf#page=281) |
| 103–108 | Collection expressions | [p. 113](nim-v17.pdf#page=113) | [p. 221](nim-v17.pdf#page=221) | [p. 395](nim-v17.pdf#page=395) | [p. 287](nim-v17.pdf#page=287) |

## Practice

- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **[Blocks](nim-v17.pdf#page=447):** write whole constructs using two spaces per indentation level. Try `recall block 3` or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`.
- **Shuffle:** compile `nim c recall.nim` inside the extracted ZIP. On Windows, run `.\recall.exe all 10`, then `.\recall.exe review`. On other platforms use `./recall`. Use `:show` to mark a miss, `:context` for earlier bindings and `:quit` to finish. Only missed card IDs are saved locally. [All commands](nim-v17.pdf#page=496)
- **Retry:** the trainer points to the first differing character before showing the answer. A correct retry stays in review until the next first-try success. `recall status` lists pending cards. Use `recall carry PATH` to merge IDs from a previous progress file.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- **Mixed:** choose a five-question round. Each blank comes from a different part of the guide. The kit has `mixed.md` and `mixed-key.md` for offline practice.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

108 sheets · 540 forms · 78 checked rejections · 180 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v17](nim-v17.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v17.html) · [ZIP](nim-v17-examples.zip) · Write 24 complete Nim constructs with indentation. Each exercise has a runnable check and a separate answer.
- [v16](nim-v16.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v16.html) · [ZIP](nim-v16-examples.zip) · Retry a miss at the first differing character. Inspect the review queue or import missed IDs from an earlier kit.
- [v15](nim-v15.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v15.html) · [ZIP](nim-v15-examples.zip) · Shuffled practice in Nim. Pick a mode and sheet, keep a local list of misses, and clear them by recalling the answers later.
- [v14](nim-v14.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v14.html) · [ZIP](nim-v14-examples.zip) · Mix 120 forms in 24 five-question rounds. Each round contrasts spellings from different sheets and links directly to the originals.
- [v13](nim-v13.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v13.html) · [ZIP](nim-v13-examples.zip) · Adds 60 checked library expressions: text, cursor parsing, streams, sequences, sets, table references, options and arithmetic.
- [v12](nim-v12.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v12.html) · [ZIP](nim-v12-examples.zip) · Adds 60 forms for literals, ordinal types, assignment, operator declarations, generic dispatch and resumable iterators.
- [v11](nim-v11.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v11.html) · [ZIP](nim-v11-examples.zip) · Repair rejected lines. Type a correction, then compare it with the compiler-checked form and its rule.
- [v10](nim-v10.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v10.html) · [ZIP](nim-v10-examples.zip) · Start a drill before seeing the answer. Includes 84 whole-line PDF sheets, direct practice links and per-mode feedback.

Earlier: [v9](nim-v9.pdf) · [v8](nim-v8.pdf) · [v7](nim-v7.pdf) · [v6](nim-v6.pdf) · [v5](nim-v5.pdf) · [v4](nim-v4.pdf) · [v3](nim-v3.pdf) · [v2](nim-v2.pdf) · [v1](nim-v1.html)
