import base64
from json import dumps
from html import escape as esc
import re
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from pygments import highlight
from pygments.lexers import NimrodLexer
from pygments.formatters import HtmlFormatter
from book import ROOT, HERE, NAME, VERSION, TASKS, read_book, files, decisions


def contents(lessons, exercises):
    index = ['# Nim ' + VERSION, '', 'Run `nim c -r examples/001/main.nim` from here.',
             'Compare `edits/001/main.nim`. The `rejected` examples intentionally fail compilation.',
             'In `practice/01/work.nim`, replace the error pragma with your implementation.',
             'Run `nim c -r work.nim` in that folder. Passing checks are silent.',
             'For a debugging exercise, predict which cases fail before running `nim c -r miss.nim`.',
             'A failing program prints the call, expected value and actual result for each mismatch,',
             'then exits with status 1. Fix the implementation. Compare with `answer.nim` last.', '']
    index += ['## Command-line sessions', '',
              'Examples 151–162 read real input. Try `python replay.py 151` here, or choose another number.',
              'The script compiles with Nim, supplies the exact inputs in `cases.json`, and checks both streams and status.',
              'Each nonempty expected output ends with a line break. The stdin strings are used as supplied.',
              'To run a command yourself, compile `nim c examples/151/main.nim` and run the binary with one argument, `"Ada Lee"`.',
              'For piped examples, `input.txt` contains the normal input and `probe.txt` the boundary input.',
              'For example, in a POSIX shell use `nim c examples/158/main.nim` followed by',
              '`examples/158/main < examples/158/probe.txt`. On Windows from cmd.exe run',
              '`examples\\158\\main.exe < examples\\158\\probe.txt` after compilation.', '', '## Programs', '']
    yield 'replay.py', (HERE / 'replay.py').read_text(encoding='utf8')
    for item in lessons:
        index.append(f'- {item.n:03} {item.title}')
        for kind, sources, output, error in item.variants():
            folder = f'{kind}/{item.n:03}/'
            for file, text in sources.items():
                yield folder + file, text
            yield folder + 'expected.txt', (error or output) + '\n'
            runs = item.runs(kind)
            if runs:
                yield folder + 'cases.json', dumps(runs, ensure_ascii=False, indent=2)+'\n'
                yield folder + 'input.txt', runs[0]['stdin']
                if len(runs) > 1:
                    yield folder + 'probe.txt', runs[1]['stdin']
    index.append('\n## Write\n')
    for item in exercises:
        index.append(f'- {item.n:02} {item.title}')
        for _, sources, _, _ in item.variants():
            for file, text in sources.items():
                yield f'practice/{item.n:02}/{file}', text
    yield 'README.md', '\n'.join(index) + '\n'


def encode(blob):
    return base64.b64encode(blob).decode('ascii')


def prose(text):
    return re.sub('`([^`]+)`', r'<code>\1</code>', esc(text))


def code(text):
    return '<pre>' + highlight(text, NimrodLexer(), HtmlFormatter(nowrap=True)).rstrip() + '</pre>'


def link(target, title):
    return f'<a href="#{target}">{esc(title)}</a>'


def download(name, source, label):
    return f'<a download="{name}" href="data:text/plain;base64,{encode(source.encode())}">{esc(label)} ↓</a>'


def recall(t):
    piece, note = t.notes[0]
    pattern = ''.join(f'\\u{ord(c):04x}' for c in piece)
    return f'''<section id="s{t.n}" class="recall"><h3>{link(t.n,t.title)}</h3>
<p>{prose(note)}</p><label>Recall the exact spelling · {len(piece)} characters
<input required pattern="{pattern}" placeholder="Type the highlighted fragment" spellcheck="false" autocomplete="off" autocapitalize="off"></label>
<span class="ok">Matches the example.</span><span class="retry">Keep going · spaces and case count.</span>
<details><summary>Reveal fragment</summary>{code(piece)}</details></section>'''


def console(t, kind, probe=False):
    rows = ''.join(f'<dt>{label}</dt><dd>{esc(value)}</dd>'
                   for label,value in t.console_rows(kind, probe))
    return f'<dl class="console">{rows}</dl>'


def debugging(e, miss_download):
    parts = ['<details class="repair"><summary>Debug the faulty version</summary>',
             code(e.header+'\n'+e.miss), miss_download,
             '<form class="quiz"><fieldset><legend>Which cases fail? Select all that apply.</legend>']
    for i, (call, expected, *wrong) in enumerate(e.tests, 1):
        kind = 'fails' if wrong else 'passes'
        parts.append(f'<label class="{kind}"><input type="checkbox"><span>{i}. <code>{esc(call)}</code> → {esc(expected)}</span></label>')
    parts.append('''</fieldset><button type="reset">Clear choices</button>
<details class="report"><summary>Check prediction</summary>
<p class="right">You found every failing case.</p>
<p class="again">Compare your selections with the failures below.</p>''')
    for i, call, expected, wrong in e.failures():
        parts.append(f'<h4>Case {i} · {esc(call)}</h4><pre class="trace">Expected  {esc(expected)}\nReceived  {esc(wrong)}</pre>')
    parts.append(f'<p>{prose(e.trap)}</p></details></form></details>')
    return ''.join(parts)


def render():
    chapters, lessons, exercises = read_book()
    zipname = NAME + '-examples.zip'
    with ZipFile(ROOT / zipname, 'w') as z:
        for file, text in contents(lessons, exercises):
            z.writestr(ZipInfo(file), text.encode(), compress_type=ZIP_DEFLATED)
    data = encode((ROOT / zipname).read_bytes())
    css = (ROOT / 'authoring/reader.css').read_text(encoding='utf8')
    out = [f'''<!doctype html><html lang="en"><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Nim {VERSION} · Pocket guide</title><style>{css}</style>
<nav><a href="#map">Map</a><a href="#choose">Choose</a><a href="#syntax">Syntax</a><a href="#index">A–Z</a><a href="#write">Write</a>
<a download="{zipname}" href="data:application/zip;base64,{data}">ZIP ↓</a></nav>
<main><header id="map"><small>Pocket guide &nbsp; / &nbsp; {NAME}</small><h1>Write Nim {VERSION}</h1>
<p>{len(lessons)} programs · {len(chapters)} chapters · {len(exercises)} exercises</p></header>
<p>Open a program below, or use Find to search all code. The ZIP includes both versions of every program and a practice kit.</p>
<div class="map">''']
    for task, ids in TASKS.items():
        out.append(f'<div class="task"><h3>{esc(task)}</h3>')
        out.extend(link(f'ch{i}', f'{i:02}   {chapters[i-1]}') for i in ids)
        out.append('</div>')
    out.append('</div><h2>Program index</h2>')
    for i, chapter in enumerate(chapters):
        out.append(f'<section id="ch{i+1}"><h3>{i+1:02} &nbsp; {chapter}</h3>')
        for t in lessons[6*i:6*i+6]:
            out.append(link(t.n, f'{t.n:03}  {t.title}'))
        out.append('<footer>'+link(f'c{i+1}', 'Compare choices') + link(f'w{i+1}', 'Write the code') + '</footer></section>')
    for t in lessons:
        out.append(f'<article id="{t.n}"><small>{t.n:03} &nbsp; / &nbsp; {chapters[t.chapter-1]}</small><h2>{t.title}</h2>')
        for name, source in files(t.code).items():
            out.append(f'<div class="file">{download(name,source,name)} {link("c"+str(t.chapter), "Choose ↗")}</div>' + code(source))
        if t.session:
            out.append(console(t,'examples'))
            out.append(f'<p>Arguments are listed separately. The stdin string shows line breaks as <code>\\n</code>. Replay from the ZIP: <code>python replay.py {t.n}</code>.</p>')
        else:
            out.append(f'<output>{esc(t.output)}</output>')
        out.append('<h4>Read the code</h4>')
        for piece, explanation in t.notes:
            out.append(f'<pre class="line">{esc(piece)}</pre><p>{prose(explanation)}</p>')
        out.append(f'<aside>{prose(t.rule)}</aside><h4>Change one line</h4><pre class="line">{esc(t.old)}</pre>')
        edited = console(t,'edits') if t.session else f'<output>{esc(t.after)}</output>'
        out.append('<small>With</small>' + code(t.new) + f'<details class="predict"><summary>Predict, then reveal output</summary>{edited}<p>{prose(t.why)}</p>')
        for name, source in list(t.variants())[1][1].items():
            out.append(download(name,source,'Edited '+name))
        out.append('</details>')
        if t.session:
            out.append('<h4>Same program, different input</h4>'+console(t,'examples', True)+f'<p>{prose(t.session["why"])}</p>')
        if t.error:
            good, bad, message, note = t.error
            out.append('<h4>Rejected</h4>' + code(bad) + f'<output>{esc(message)}</output><p>{prose(note)}</p><small>Use</small>' + code(good))
        out.append('<footer>' + link(t.related, 'Also: ' + lessons[t.related-1].title) + link('w'+str(t.chapter),'Practice →') + '</footer>')
        out.append('<footer>' + link(f'ch{t.chapter}', 'Chapter') + link(f's{t.n}', 'Recall syntax') + link(min(t.n+1,len(lessons)) if t.n<len(lessons) else 'write','Next →') + '</footer></article>')
    out.append('<h2 id="choose">Choose an approach</h2><div class="map">')
    out.extend(link(f'c{i}', title) for i, title in enumerate(chapters,1))
    out.append('</div>')
    for i, choices in enumerate(decisions(lessons),1):
        out.append(f'<article id="c{i}"><small>Choose · {i:02}</small><h2>{chapters[i-1]}</h2>')
        for question, pair in choices:
            out.append(f'<h3>{esc(question)}</h3><div class="pair">')
            for n, description in pair:
                out.append(f'<div>{link(n, lessons[n-1].title)}<p>{prose(description)}</p></div>')
            out.append('</div>')
        out.append('</article>')
    out.append('''<h2 id="write">Write or debug</h2><section>
<p>Write the missing body in <code>work.nim</code> or open the faulty version and predict its failures. Run <code>nim c -r work.nim</code> or <code>nim c -r miss.nim</code> locally. Passing checks are silent. A failed check prints the call and both values.</p>''')
    out.extend(link('w'+str(e.n), f'{e.n:02}   {e.title}') for e in exercises)
    out.append('</section>')
    for e in exercises:
        out.append(f'<article id="w{e.n}"><small>Write {e.n:02}</small><h2>{e.title}</h2><p>{prose(e.contract)}</p>' + code(e.header))
        downloads = [download(kind+'.nim', sources[kind+'.nim'], kind+'.nim') for kind, sources, *_ in e.variants()]
        out.append('<footer>'+downloads[0]+link(e.related,'Review example')+'</footer>')
        if e.helper:
            out.append('<h4>Test helper</h4>' + code(e.helper))
        for call, expected, *_ in e.tests:
            out.append(f'<pre class="line">{esc(call)} → {esc(expected)}</pre>')
        out.append(f'<details class="hint"><summary>Get a hint</summary><aside>{prose(e.hint)}</aside></details>')
        out.append(debugging(e, downloads[2]))
        out.append('<details class="answer"><summary>Show a solution</summary>' + code(e.header+'\n'+e.solution) + f'<p>{prose(e.why)}</p>{downloads[1]}</details>')
        next_target = f'w{e.n+1}' if e.n < len(exercises) else 'write'
        out.append('<footer>'+link('write', 'All exercises') + link(next_target,'Next exercise →' if e.n < len(exercises) else 'Back to start')+'</footer></article>')
    out.append('<h2 id="syntax">Recall the syntax</h2><p>Type the first highlighted fragment from each example. This checks exact text, not equivalent Nim code.</p><div class="map">')
    out.extend(link(f's{i*6+1}', title) for i, title in enumerate(chapters))
    out.append('</div>')
    out.extend(recall(t) for t in lessons)
    out.append('<h2 id="index">A–Z</h2><section class="terms">')
    terms = [(term, t.n) for t in lessons for term in t.terms]
    out.extend(link(i, f'{term} · {i:03}') for term, i in sorted(terms, key=lambda p:p[0].lower()))
    out.append('</section></main></html>')
    for name in ('index', NAME):
        (ROOT / (name+'.html')).write_text('\n'.join(out), encoding='utf8', newline='\n')


if __name__ == '__main__':
    render()
