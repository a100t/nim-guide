# Nim pocket guide · edition 7

Target: Nim 2.4.2, native C backend, ORC, threads enabled. Keep each edition's standalone artifacts. Change `NAME` in `authoring/book.py` before building a new edition. Only the newest HTML is also `index.html`. Earlier commits contain the exact authoring inputs for their respective editions.

## Write for the reader

Begin with a complete program. Show its output, then explain the unfamiliar lines directly underneath. Use the edit to reveal an actual choice: when a call mutates a slot, which part of a value is shared, whether a parser consumes the whole field or where a guard must go. Prefer named, concrete data and short source lines. Keep everyday language and library use together.

## Inputs

- `authoring/01-values.txt` through `09-pipes.txt`: `#` opens a chapter of six programs. Each `@@` header holds the task, index terms and related **lesson number**. `-- name.nim` introduces a file in a multi-module program. Put the importer `main.nim` last.
- `sessions.json` supplies actual arguments and stdin for 151–162 and an independent probe of each original. The first two runs use the normal and edited lesson output. Each nonempty expected output stream has one final newline; stdin is supplied exactly as specified. `replay.py` is shared by the verifier and the extracted kit. Run `python authoring/audit.py --replay` to exercise the packaged CSV command.
- `==` starts the expected output. Use literal `\n` for a line break in output. Next come two verbatim excerpts with notes, a rule and an edit (`old | new | output | explanation`). An optional `!` record contains the accepted line, rejected replacement, compiler message fragment and explanation. Match exactly one stripped line per replacement. Keep alternate programs independently runnable.
- `choose.txt`: three questions per chapter. Each alternative links to a lesson number and explains when to use it. `TASKS` in `book.py` groups the chapters on both front pages.
- `practice.txt`: one exercise per chapter. Supply a contract and a `Hint:` line. `--` separates the header, reference body, faulty body and optional test helper. After `==`, four calls name their expected values. For each failing case append ` | ` and the exact observed result, including quotes on strings. End with two explanations.

## Release checks

Run the commands in the README from the root. `verify.py` compiles independent programs, runs each executable in a fresh working directory and compares the full output. It also checks rejected lines, unfinished starters and the exact set of failing cases for each near miss. Success markers under `.checks/` include the input sources, flags, expected results and compiler versions. Delete this local cache for a cold run after toolchain or library changes. Set `NIM_JOBS=1` to serialize compilation.

`printbook.py` generates the offline reader, ZIP and editable Typst source, then calls Typst. Set `TYPST_FONT_PATHS` to an existing Ubuntu font directory when needed. `audit.py` checks PDF bounds, links, listings, edits, embedded archive and extracted bytes. Supply page numbers to save previews under `.checks/`. `browser.py` checks source downloads, fragment targets, syntax prompts, answer reveals and phone widths in a script-disabled offline browser.

Edition 7 passed 418 program checks including 36 CLI invocations. The audit checked 325 pages, 5,742 link regions and 827 archive entries. Chrome checked 413 individual source downloads, all CLI panels, 162 recall prompts and 27 debugging quizzes offline at 320–1280 pixels. The two new chapters use pp. 161–172. The first 150 program pages retain their v6 numbers.

Edition 6 adds an independent debugging section after the index. `checkCase` evaluates the learner's expression once. The template exercise deliberately uses a side effect to detect double evaluation. The verifier checks the exact failing values and exit status 1 of each flawed implementation; reference answers must exit 0 silently. Chrome checks predictions, false positives, clearing choices, hints and the answer reveal with scripts disabled.

Language references: [Nim manual](https://nim-lang.org/docs/manual.html), [library index](https://nim-lang.org/docs/lib.html), [memory management](https://nim-lang.org/docs/mm.html), [destructors and moves](https://nim-lang.org/docs/destructors.html). For version-sensitive behavior consult `doc/` and `lib/` in the 2.4.2 distribution used for checks.
