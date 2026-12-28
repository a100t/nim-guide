# Nim 2.4.2 · Syntax & standard library

**[Download the offline trainer](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v24.html)** · [726-page PDF](nim-v24.pdf) · [Nim practice kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v24-examples.zip) · [Typst](nim-v24.typ)

**v24** · Work backward from a required result. Restore 64 spellings, get a targeted retry for the opposite choice, and compare both solutions.

Open the downloaded HTML or `index.html` locally. **Syntax** opens the reference. **Drills** lets you choose a mode and then a topic. **Next** keeps that mode. No JavaScript or network connection is required.

[Syntax index](nim-v24.pdf#page=2) · [Drill index](nim-v24.pdf#page=145) · [Imports](nim-v24.pdf#page=320) · [Symbols](nim-v24.pdf#page=289) · [A–Z](nim-v24.pdf#page=298)

```nim
import std/sequtils
var xs = @[1, 2, 3]
let zs = xs.filterIt(it > 1)
doAssert xs == @[1, 2, 3]
xs.keepItIf(it > 1)
doAssert xs == zs
```

`filterIt` returns a new sequence. `keepItIf` changes the receiver. [Compare the spellings](nim-v24.pdf#page=80) · [Predict their results](nim-v24.pdf#page=331)

## Syntax index

| Sheets | Topic |
| --- | --- |
| 01–06 | [Declarations & literals](nim-v24.pdf#page=13) |
| 07–12 | [Expressions & calls](nim-v24.pdf#page=19) |
| 13–18 | [Control flow](nim-v24.pdf#page=25) |
| 19–24 | [Built-in types](nim-v24.pdf#page=31) |
| 25–30 | [Routine syntax](nim-v24.pdf#page=37) |
| 31–36 | [Objects & indirection](nim-v24.pdf#page=43) |
| 37–42 | [Generic syntax](nim-v24.pdf#page=49) |
| 43–48 | [Callables & operators](nim-v24.pdf#page=55) |
| 49–54 | [Templates & macros](nim-v24.pdf#page=61) |
| 55–60 | [Imports & pragmas](nim-v24.pdf#page=67) |
| 61–66 | [Text & conversion](nim-v24.pdf#page=73) |
| 67–72 | [Sequences & ordering](nim-v24.pdf#page=79) |
| 73–78 | [Tables, sets & queues](nim-v24.pdf#page=85) |
| 79–84 | [Options, JSON & utilities](nim-v24.pdf#page=91) |
| 85–90 | [Literal & expression details](nim-v24.pdf#page=97) |
| 91–96 | [Type-directed syntax](nim-v24.pdf#page=103) |
| 97–102 | [Text operations](nim-v24.pdf#page=109) |
| 103–108 | [Collection expressions](nim-v24.pdf#page=115) |
| 109–114 | [Values & expression boundaries](nim-v24.pdf#page=121) |
| 115–120 | [Implicit forms & expansion](nim-v24.pdf#page=127) |
| 121–126 | [Character & parser forms](nim-v24.pdf#page=133) |
| 127–132 | [Bit, type & sequence forms](nim-v24.pdf#page=139) |

## Drill index

[All topics](nim-v24.pdf#page=145) · [Gaps](nim-v24.pdf#page=157) · [Lines](nim-v24.pdf#page=372) · [Results](nim-v24.pdf#page=324) · [Repairs](nim-v24.pdf#page=504) · [Mixed recall](nim-v24.pdf#page=530) · [Blocks](nim-v24.pdf#page=579)

- **[Pairs](nim-v24.pdf#page=628):** change one spelling, predict both results and check the explanation. Try `recall pair 8` or fill the two blanks in `pairs/work/p01.nim` and run `nim c -r pairs/work/p01.nim`.
- **[Spell](nim-v24.pdf#page=693):** start with the required result and reconstruct the missing syntax. Run `recall spell 8` or edit `pairs/spell/p01.nim` and run `nim c -r pairs/spell/p01.nim`. Compare with `pairs/answer/p01.nim`.
- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.
- **[Blocks](nim-v24.pdf#page=579):** write whole constructs using two spaces per indentation level. Try `recall block 3` or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`.
- **Shuffle:** compile `nim c recall.nim` inside the extracted ZIP. On Windows, run `.\recall.exe all 10`, then `.\recall.exe review`. On other platforms use `./recall`. Use `:show` to mark a miss, `:context` for earlier bindings and `:quit` to finish. Only missed card IDs are saved locally. [All commands](nim-v24.pdf#page=726)
- **Retry:** the trainer points to the first differing character before showing the answer. A correct retry stays in review until the next first-try success. `recall status` lists pending cards. Use `recall carry PATH` to merge IDs from a previous progress file.
- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.
- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.
- **Mixed:** choose a five-question round and check **Hide feedback** to test yourself. The kit has `mixed.md` and `mixed-key.md` for offline practice.
- **Exam:** run `recall exam 20` for 20 shuffled blanks, one attempt each. Corrections appear after the score. Use `:show` to skip and mark a miss. Run `recall review` to practice missed items.
- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.

132 sheets · 660 forms · 97 checked rejections · 240 library assertions. [Authoring notes](CONTEXT.md)

## Editions

- [v24](nim-v24.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v24.html) · [ZIP](nim-v24-examples.zip) · Work backward from a required result. Restore 64 spellings, get a targeted retry for the opposite choice, and compare both solutions.
- [v23](nim-v23.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v23.html) · [ZIP](nim-v23-examples.zip) · Predict both sides of 32 syntax pairs. Every pair changes one part of an expression or declaration and checks both results.
- [v22](nim-v22.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v22.html) · [ZIP](nim-v22-examples.zip) · Clearer explanations beneath the code, with intermediate values, equivalent spellings and one-token contrasts.
- [v21](nim-v21.pdf) · [HTML](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v21.html) · [ZIP](nim-v21-examples.zip) · Separate Syntax and Drills indexes. Each syntax topic has one link. Pick a practice mode in Drills.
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
