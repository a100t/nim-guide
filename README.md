# Nim 2.4.2 · Pocket guide

**[Download the offline reader](https://github.com/a100t/nim-guide/raw/refs/heads/main/nim-v1.html)** · [Example kit](nim-v1-examples.zip)

Open `index.html` in a browser. Start with a task, see the program and output, then change one line. **A–Z** finds a name. **Write** gives you a contract, four cases and two implementations to compare. The reader includes the entire ZIP and works offline without scripts.

The first edition contains 108 examples in 18 chapters, from procedures and value semantics to modules, streams and concurrent work. Verification is in progress: the first 90 examples, their edits and 11 intentional compiler rejections passed on Nim 2.4.2.

```sh
nim c -r examples/001/main.nim
nim c -r edits/001/main.nim
```

Run these in the extracted kit. To practice, replace the error marker in `practice/01/work.nim`, then run `nim c -r practice/01/work.nim`. Passing checks print nothing.

Rebuild with `python authoring/reader.py` (Pygments). `python authoring/verify.py` checks the listings and exercises using Nim 2.4.2 and GCC.
