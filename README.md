# Nim 2.4.2 · Pocket guide

**[Read v2](nim-v2.pdf)** · [Download the offline reader](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v2.html) · [Example kit](nim-v2-examples.zip) · [Editable Typst](nim-v2.typ)

Open `index.html` in a browser. Start with a task, see the program and output, then change one line. **A–Z** finds a name. **Write** gives you a contract, four cases and two implementations to compare. The reader includes the entire ZIP and works offline without scripts.

In the PDF, use the [task map](nim-v2.pdf#page=1), [exercise index](nim-v2.pdf#page=116), [syntax guide](nim-v2.pdf#page=153) or [A–Z](nim-v2.pdf#page=171). Each worked example occupies one phone-width page.

All 281 checks passed on Nim 2.4.2: 108 programs, 108 edits, 11 expected compiler errors, 18 starters that stop at the missing body, 18 solutions and 18 deliberately flawed implementations.

```sh
nim c -r examples/001/main.nim
nim c -r edits/001/main.nim
```

Run these in the extracted kit. To practice, replace the error marker in `practice/01/work.nim`, then run `nim c -r practice/01/work.nim`. Passing checks print nothing.

## Rebuild

With Python 3.10+, Pygments, PyMuPDF, Typst 0.15.1, Ubuntu Sans and Ubuntu Mono, Nim 2.4.2 and GCC:

```sh
python authoring/verify.py
python authoring/printbook.py
python authoring/audit.py
```

Or compile the editable source by itself: `typst compile nim-v2.typ preview.pdf`.

Earlier edition: [v1 offline reader](nim-v1.html) · [v1 ZIP](nim-v1-examples.zip).
