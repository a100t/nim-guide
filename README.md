# Nim 2.4.2 · Pocket guide

**[Read v4](nim-v4.pdf)** · [Download the offline reader](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v4.html) · [Example kit](nim-v4-examples.zip) · [Editable Typst](nim-v4.typ)

Open `index.html` in a browser. Start with a task, see the program and output, then change one line. **A–Z** finds a name. **Write** gives you a contract, four cases and two implementations to compare. The reader includes the entire ZIP and works offline without scripts.

In the PDF, use the [task map](nim-v4.pdf#page=1), [63 decisions](nim-v4.pdf#page=135), [exercise index](nim-v4.pdf#page=157), [syntax guide](nim-v4.pdf#page=200) or [A–Z](nim-v4.pdf#page=221). Each worked example occupies one phone-width page.

All 327 checks passed on Nim 2.4.2: 126 programs, 126 edits, 12 expected compiler errors, 21 starters that stop at the missing body, 21 solutions and 21 deliberately flawed implementations.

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

Or compile the editable source by itself: `typst compile nim-v4.typ preview.pdf`. `python authoring/browser.py` uses Playwright and Chromium for offline checks. Set `BROWSER_CHANNEL=chrome` to use Chrome.

Earlier editions: [v3 PDF](nim-v3.pdf) · [v2 PDF](nim-v2.pdf) · [v2 reader](nim-v2.html) · [v1 reader](nim-v1.html) · [v1 ZIP](nim-v1-examples.zip).
