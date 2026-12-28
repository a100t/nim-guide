# Nim 2.4.2 · Syntax trainer

**The goal is fluent production of Nim syntax from memory.** Teach exact declarations, expressions, punctuation, indentation and substitution. Keep identifiers short. Show the form first and put the precise rule immediately below. Include useful standard-library operations as compact import, call and checked result triples. Contrast similar spellings, especially mutating vs returning a copy. Keep application walkthroughs and codebase comprehension out of the trainer.

The active authoring source is `authoring/syntax/`. `index.html` is the current offline trainer. Keep earlier snapshots in place. The old `authoring/printbook.py` builds the archived v7 book and would replace the home page; use the syntax builder below instead.

## Edit

Keep the syntax and drill indexes separate in every edition. The reference lists one link per topic, including standard-library topics. No drill links or mode buttons under the chapter entries. Use the dedicated Drills directory for practice navigation in PDF, HTML and README.

- Each numbered text file contains six `@@` sheets. Each sheet is one complete Nim module, split into five successive forms. Each `?` line gives the prompt, a separator ` | ` and the rule. Put `«…»` around the exact tokens to recall. The containing line is also a whole-line drill. Keep the indentation outside the markers. Both exercises must reconstruct the original source.
- Explain the effect of the syntax, not just its name. Use one concrete substitution, intermediate value or minimal contrast where it helps. Keep it local to the form. Put short code fragments in backticks for inline highlighting. Don't repeat the prompt as the explanation.
- An optional `!` line names a form number, rejected substitution and reason. The replacement must fail under `nim check` in the same module. An expression that parses but might fail at runtime is not a valid rejection.
- Library sheets start with `> import std/...` after the header and add `= expression | expected` after each form. Each becomes a `doAssert` immediately after the snippet. Use stable expected values, never unspecified hash order or local timezone. In Results mode the entire right-hand side becomes the blank.
- `marks.txt` links punctuation and contrasts to actual lines by `sheet.form`, independent of page numbers. `mix.txt` holds groups of five independent prompts in the same notation. Each uses the actual marked line from its sheet. A mixed prompt must include enough context to answer without seeing earlier items.
- Set `EDITION` in `forms.py` and append a line to `editions.txt` before publishing. Run `python authoring/syntax/release.py --nim` to check the compiler inputs, generate the PDF, Typst, ZIP and reader, run both audits and refresh README with calculated page links. For purely presentational edits without changes to checked inputs omit `--nim`. Keep all older release files intact. Use the existing tools.
- Since v10 the active sheet mode is encoded in the fragment (`#s1`, `#gap1`, `#line1`, `#result61`). Never reveal an answer while navigating between drills. Reveals use form controls to support a complete script-free reset.
- v11 introduced repair rounds; v12 and v13 added 120 forms, including 60 more checked library expressions. v14 introduced 24 mixed rounds. v15 adds an optional native trainer in the ZIP. The website still runs entirely offline without scripts.

## Edition 15

The 108 sheets contain 540 forms. The PDF has forms on pp. 11–118, gaps on pp. 119–226, symbols on pp. 227–235, index on pp. 236–253, imports on pp. 254–256, result drills on pp. 257–292, whole lines on pp. 293–400, repairs on pp. 401–421, mixed rounds on pp. 422–446 and local practice on p. 447.

`build.deck` derives 1,458 cards from the HTML keys. The ZIP packages `recall.nim` and `cards.json` together. Compiling the former embeds the latter. Review progress is keyed by mode, sheet and form; only missed IDs are kept, never typed responses. Use a new edition number when changing the meaning of a card. `python authoring/syntax/audit.py --recall` includes a compile and multi-session test in a temporary directory, using the exact files in the ZIP. The release script runs this automatically.

## Editions 16–20

- v16: the native trainer reports the first differing character and allows one retry. Only a correct first attempt clears a saved miss. `recall carry PATH` merges known IDs from an earlier progress file. Keep existing sheet IDs and block numbers stable when appending material.
- v17: `blocks.txt` holds independent, multiline construction prompts. Each `@@` header identifies a related sheet and title. Follow the prompt with the exact model definition, then `==` and executable checks. Keep two-space indentation. The audit compiles the extracted `blocks/run.nim`, verifies that replacing the marker reconstructs each solution and checks a multiline retry.
- v18 and v19: the 24 sheets numbered 109–132 cover language expressions and standard-library signatures. `probe_sheets` explicitly selects the language sheets safe to execute. The library runner includes every sheet with an import header.
- v20: each of 48 independent five-card mixed rounds has a browser feedback toggle. `recall exam 20` draws from the 240 mixed cards, suppresses hints and retries, then prints missed keys after the score. Exam misses use the original mix IDs so a later `review` can clear them. The deck has 1,921 cards. The browser has 1,975 response fields because each of the 24 blocks spans multiple lines.

The v20 PDF starts forms on p. 13, gaps on p. 145, symbols on p. 277, A–Z on p. 286, imports on p. 308, results on p. 312, lines on p. 360, repairs on p. 492, mixed rounds on p. 518, blocks on p. 567 and native practice on p. 616. Use the dynamic page calculations for later editions.

## Edition 22

All 132 sheets include revised explanations. The 24 block answers have a `> ` line after the header that explains why the code passes its check. Keep this text out of the prompt, indentation hint and starter file. The PDF and browser audits compare the rendered notes with their authoring inputs. `mix.txt` and `marks.txt` now point at the prefix parser, interpolation and Unicode sheets in their actual order (64, 65, 66).

## Editions 23 and 24 · syntax pairs

`pairs.txt` defines two working versions of each fragment. The header identifies a related sheet, `?` introduces the reverse prompt, `«left¦right»` marks the single changed span, `=>` gives the expression to observe and `==` supplies two distinct expected values. End with a short explanation tracing both paths. The variants run in independent scopes. Keep the checked condition observable and deterministic, including when the same numeric result would otherwise hide a difference in mutation or evaluation count.

`pairs.py` generates the answer, prediction and spelling files. Both practice directions reconstruct the same Nim listing. The release with `--nim` compiles and runs `pairs/run.nim`. The reader and native deck share the same answer keys. In the CLI, `pair` asks for an expression's result and `spell` asks for syntax; the opposite side's key triggers a contrast-specific hint. Keep IDs stable when adding more pairs. Both directories belong only to Drills.

## Check and build from the repository root

```sh
python authoring/syntax/forms.py
python authoring/syntax/build.py
python authoring/syntax/audit.py
```

`forms.py` checks accepted sheets and intentional rejections with Nim 2.4.2. It checks reconstruction of both syntax drill levels. Success markers in `.checks/` include the source, mode, flags and compiler version. The library sheets and the explicitly selected syntax probes (85–96 and 109–120) are compiled and run with the native C backend. The kit separates these checks into `library.nim` and `probes.nim`. A literal or comment containing a blank can still parse: the trainer checks spelling separately.

`build.py` uses Python 3.10+, Pygments, Typst 0.15.1, Ubuntu Sans and Ubuntu Mono. It produces the HTML, PDF, ZIP and standalone Typst. The `.typ` file alone is sufficient to typeset the PDF with the fonts available. `audit.py --book` needs PyMuPDF and accepts page numbers for PNG previews. `--site` uses Playwright with Chromium or `BROWSER_CHANNEL=chrome`, offline and without page scripts. No flag runs both.
