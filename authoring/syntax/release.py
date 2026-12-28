"""Build the current edition, verify its artifacts and generate the repository landing page."""
import argparse
import subprocess
import sys
import audit
import build
from forms import EDITION, HERE, ROOT, VERSION, read_sheets


def landing(sheets, layout):
    number = int(build.NUMBER)
    raw = 'https://github.com/a100t/nim-guide/raw/refs/heads/main/'
    lib = [s for s in sheets if s.imports]
    def page(p, label=None):
        return f'[{label or "p. "+str(p)}]({EDITION}.pdf#page={p})'
    features = (HERE/'editions.txt').read_text(encoding='utf8').strip().splitlines()
    assert len(features) == number-9
    out = [f'# Nim {VERSION} · Syntax & standard library', '',
           f'**[Download the offline trainer]({raw}{EDITION}.html)** · [{layout["pages"]}-page PDF]({EDITION}.pdf) · [Nim practice kit]({raw}{build.ZIP}) · [Typst]({EDITION}.typ)', '',
           f'**v{number}** · {features[-1]}', '',
           'Open the downloaded HTML or `index.html` locally. **Syntax** opens the reference. **Drills** lets you choose a mode and then a topic. **Next** keeps that mode. No JavaScript or network connection is required.', '',
           ' · '.join(page(layout[k],label) for k,label in [('syntax','Syntax index'),('drills','Drill index'),('library','Imports'),('symbols','Symbols'),('index','A–Z')]), '',
           '```nim', 'import std/sequtils', 'var xs = @[1, 2, 3]', 'let zs = xs.filterIt(it > 1)', 'doAssert xs == @[1, 2, 3]', 'xs.keepItIf(it > 1)', 'doAssert xs == zs', '```', '',
           '`filterIt` returns a new sequence. `keepItIf` changes the receiver. '+page(layout['forms']+67,'Compare the spellings')+' · '+page(layout['results']+7,'Predict their results'), '',
           '## Syntax index', '', '| Sheets | Topic |','| --- | --- |']
    for group in build.chunks(sheets,6):
        s = group[0]
        out.append(f'| {s.n:02}–{group[-1].n:02} | {page(layout["forms"]+s.n-1,s.group)} |')
    out += ['', '## Drill index', '',
            ' · '.join(page(layout[k],label) for k,label in [('drills','All topics'),('gaps','Gaps'),('lines','Lines'),('results','Results'),('repairs','Repairs'),('mixed','Mixed recall'),('blocks','Blocks')]), '',
            '- **'+page(layout['pairs'],'Pairs')+':** change one spelling, predict both results and check the explanation. Try `recall pair 8` or fill the two blanks in `pairs/work/p01.nim` and run `nim c -r pairs/work/p01.nim`.',
            '- **'+page(layout['spell'],'Spell')+':** start with the required result and reconstruct the missing syntax. Run `recall spell 8` or edit `pairs/spell/p01.nim` and run `nim c -r pairs/spell/p01.nim`. Compare with `pairs/answer/p01.nim`.',
            '- **Gaps:** supply the missing tokens. **Lines:** type the complete target line, omitting leading indentation. Use the frame for a hint.',
            '- **'+page(layout['blocks'],'Blocks')+':** write whole constructs using two spaces per indentation level. Try `recall block 3` or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`.',
            '- **Shuffle:** compile `nim c recall.nim` inside the extracted ZIP. On Windows, run `.\\recall.exe all 10`, then `.\\recall.exe review`. On other platforms use `./recall`. Use `:show` to mark a miss, `:context` for earlier bindings and `:quit` to finish. Only missed card IDs are saved locally. '+page(layout['shuffle'],'All commands'),
            '- **Retry:** the trainer points to the first differing character before showing the answer. A correct retry stays in review until the next first-try success. `recall status` lists pending cards. Use `recall carry PATH` to merge IDs from a previous progress file.',
            '- **Results:** fill in the right-hand side of each library assertion. The bindings on a sheet carry forward.',
            '- **Repairs:** correct each rejected line before revealing the rule. The kit’s `repair.md` links each prompt to a full `.nim` file and its corrected version.',
            '- **Mixed:** choose a five-question round and check **Hide feedback** to test yourself. The kit has `mixed.md` and `mixed-key.md` for offline practice.',
            '- **Exam:** run `recall exam 20` for 20 shuffled blanks, one attempt each. Corrections appear after the score. Use `:show` to skip and mark a miss. Run `recall review` to practice missed items.',
            '- The trainer checks exact spelling. For alternatives, replace `___` in the extracted kit. Use `nim check line/s01.nim` for syntax and types or `nim c -r result/s68.nim` for executable checks. Run `nim c -r library.nim` for all library answers.', '',
            f'{len(sheets)} sheets · {len(sheets)*5} forms · {sum(bool(s.trap) for s in sheets)} checked rejections · {len(lib)*5} library assertions. [Authoring notes](CONTEXT.md)', '',
            '## Editions', '']
    for i,description in reversed(list(enumerate(features,10))):
        out.append(f'- [v{i}](nim-v{i}.pdf) · [HTML]({raw}nim-v{i}.html) · [ZIP](nim-v{i}-examples.zip) · {description}')
    out += ['', 'Earlier: '+' · '.join(f'[v{i}](nim-v{i}.pdf)' for i in range(9,1,-1))+' · [v1](nim-v1.html)']
    (ROOT/'README.md').write_text('\n'.join(out)+'\n',encoding='utf8',newline='\n')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--nim',action='store_true',help='run Nim checks when the sheet inputs changed')
    args = parser.parse_args()
    if args.nim:
        subprocess.run([sys.executable, str(HERE/'forms.py')],check=True)
    sheets = read_sheets()
    build.html(sheets)
    layout = build.book(sheets)
    subprocess.run(['typst','compile',EDITION+'.typ'],cwd=ROOT,check=True)
    audit.check_book(sheets)
    audit.check_site(sheets)
    audit.check_recall()
    landing(sheets,layout)
