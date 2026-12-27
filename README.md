# Nim 2.4.2 · Pocket guide

**[Read v5](nim-v5.pdf)** · [Download the offline reader](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v5.html) · [Download the example kit](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v5-examples.zip) · [Editable Typst](nim-v5.typ)

Start with [a task](nim-v5.pdf#page=1) or [a name](nim-v5.pdf#page=263). Each example fits on one phone-width page: a complete program and its output, the lines that determine the result, then an experiment that changes just one line.

| What are you writing? | Jump to a chapter |
| --- | --- |
| Functions and modules | [Bindings and branches](nim-v5.pdf#page=11) · [Procedures](nim-v5.pdf#page=17) · [Module boundaries](nim-v5.pdf#page=95) · [Reading declarations](nim-v5.pdf#page=137) |
| Types and state | [Records and variants](nim-v5.pdf#page=23) · [Sharing and lifetime](nim-v5.pdf#page=65) · [Custom operators](nim-v5.pdf#page=131) |
| Collections | [Editing sequences](nim-v5.pdf#page=29) · [Keys and groups](nim-v5.pdf#page=35) · [Sorting and searching](nim-v5.pdf#page=41) · [Iterators and queues](nim-v5.pdf#page=71) · [Reshaping data](nim-v5.pdf#page=125) |
| Input and validation | [Text and UTF-8](nim-v5.pdf#page=47) · [Parsing](nim-v5.pdf#page=53) · [Options and errors](nim-v5.pdf#page=59) · [Numeric limits](nim-v5.pdf#page=119) · [URLs](nim-v5.pdf#page=143) |
| Reusable behavior | [Callbacks](nim-v5.pdf#page=77) · [Generics](nim-v5.pdf#page=83) · [Compile-time code](nim-v5.pdf#page=89) |
| System operations | [Files and arguments](nim-v5.pdf#page=101) · [JSON and time](nim-v5.pdf#page=107) · [Async and threads](nim-v5.pdf#page=113) · [Directories](nim-v5.pdf#page=149) |
| Small programs | [Count tags](nim-v5.pdf#page=155) · [Moving sums](nim-v5.pdf#page=156) · [Import rows](nim-v5.pdf#page=157) · [Rank totals](nim-v5.pdf#page=158) · [Stage updates](nim-v5.pdf#page=159) · [Build a two-file parser](nim-v5.pdf#page=160) |

Open the downloaded HTML (or `index.html` in a checkout) in your browser. Use Find to search the code. **[Choose](nim-v5.pdf#page=161)** compares 75 decisions. **[Write](nim-v5.pdf#page=187)** gives you 25 problems with four checks each and [solutions](nim-v5.pdf#page=213). **[Syntax](nim-v5.pdf#page=238)** lets you recall a fragment and check its spelling. Everything, including the ZIP and individual `.nim` files, works offline with JavaScript disabled.

### Try an example

In the extracted kit, run an original program and its one-line variation:

```sh
nim c -r examples/001/main.nim
nim c -r edits/001/main.nim
```

For practice, replace the error marker in `practice/01/work.nim`, then run `nim c -r practice/01/work.nim`. Passing checks print nothing. Compare `answer.nim` with `miss.nim` to see why a plausible implementation fails. Programs in `rejected/` deliberately fail to compile; `expected.txt` gives the diagnostic fragment.

**Verified on Nim 2.4.2:** 150 programs, 150 edits, 13 expected compiler errors, 25 starters, 25 solutions and 25 deliberately flawed implementations. The 100 exercise cases expose 36 failures in the flawed versions.

## Rebuild

With Python 3.10+, Pygments, PyMuPDF, Typst 0.15.1, Ubuntu Sans and Ubuntu Mono, Nim 2.4.2 and GCC:

```sh
python authoring/verify.py
python authoring/printbook.py
python authoring/audit.py
```

Or compile the editable source by itself: `typst compile nim-v5.typ preview.pdf`. `python authoring/browser.py` uses Playwright and Chromium for offline checks. Set `BROWSER_CHANNEL=chrome` to use Chrome. See [authoring notes](CONTEXT.md) for the input format and verification details.

## Editions

| Edition | What's inside | Files |
| --- | --- | --- |
| 5 | 276 pages · 150 programs · complete workflows | [PDF](nim-v5.pdf) · [HTML](nim-v5.html) · [ZIP](nim-v5-examples.zip) · [Typst](nim-v5.typ) |
| 4 | 232 pages · arithmetic, collections and operators | [PDF](nim-v4.pdf) · [HTML](nim-v4.html) · [ZIP](nim-v4-examples.zip) · [Typst](nim-v4.typ) |
| 3 | 199 pages · decisions, source downloads and recall | [PDF](nim-v3.pdf) · [HTML](nim-v3.html) · [ZIP](nim-v3-examples.zip) · [Typst](nim-v3.typ) |
| 2 | 180 pages · linked book and practice kit | [PDF](nim-v2.pdf) · [HTML](nim-v2.html) · [ZIP](nim-v2-examples.zip) · [Typst](nim-v2.typ) |
| 1 | First offline edition | [HTML](nim-v1.html) · [ZIP](nim-v1-examples.zip) |
