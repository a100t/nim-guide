# Nim pocket guide · edition 5

Target: Nim 2.4.2, native C backend, ORC, threads enabled. Keep each edition's standalone artifacts. Change `NAME` in `authoring/book.py` before building a new edition. Only the newest HTML is also `index.html`. Earlier commits contain the exact authoring inputs for their respective editions.

## Write for the reader

Begin with a complete program. Show its output, then explain the unfamiliar lines directly underneath. Use the edit to reveal an actual choice: when a call mutates a slot, which part of a value is shared, whether a parser consumes the whole field or where a guard must go. Prefer named, concrete data and short source lines. Keep everyday language and library use together.

## Inputs

- `authoring/01-values.txt` through `08-workflows.txt`: `#` opens a chapter of six programs. Each `@@` header holds the task, index terms and related **lesson number**. `-- name.nim` introduces a file in a multi-module program. Put the importer `main.nim` last.
- `==` starts the expected output. Use literal `\n` for a line break in output. Next come two verbatim excerpts with notes, a rule and an edit (`old | new | output | explanation`). An optional `!` record contains the accepted line, rejected replacement, compiler message fragment and explanation. Match exactly one stripped line per replacement. Keep alternate programs independently runnable.
- `choose.txt`: three questions per chapter. Each alternative links to a lesson number and explains when to use it. `TASKS` in `book.py` groups the chapters on both front pages.
- `practice.txt`: one exercise per chapter. `--` separates the supplied header, reference body, faulty body and optional test helper. After `==`, four calls name their expected values. Mark a case `| miss` only if the faulty body fails it. End with two explanations.

## Release checks

Run the commands in the README from the root. `verify.py` compiles independent programs, runs each executable in a fresh working directory and compares the full output. It also checks rejected lines, unfinished starters and the exact set of failing cases for each near miss. Success markers under `.checks/` include the input sources, flags, expected results and compiler versions. Delete this local cache for a cold run after toolchain or library changes. Set `NIM_JOBS=1` to serialize compilation.

`printbook.py` generates the offline reader, ZIP and editable Typst source, then calls Typst. Set `TYPST_FONT_PATHS` to an existing Ubuntu font directory when needed. `audit.py` checks PDF bounds, links, listings, edits, embedded archive and extracted bytes. Supply page numbers to save previews under `.checks/`. `browser.py` checks source downloads, fragment targets, syntax prompts, answer reveals and phone widths in a script-disabled offline browser.

Edition 5 passed 388 compiler/output checks. The PDF audit covered 276 pages and 4,986 internal link regions. Chrome checked 383 embedded source downloads plus the archive, 150 recall fields and layout at 320, 360, 390, 820 and 1280 pixels.

Language references: [Nim manual](https://nim-lang.org/docs/manual.html), [library index](https://nim-lang.org/docs/lib.html), [memory management](https://nim-lang.org/docs/mm.html), [destructors and moves](https://nim-lang.org/docs/destructors.html). For version-sensitive behavior consult `doc/` and `lib/` in the 2.4.2 distribution used for checks.
