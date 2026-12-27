import base64
from html import escape as esc
import re
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from pygments import highlight
from pygments.lexers import NimrodLexer
from pygments.formatters import HtmlFormatter
from book import ROOT, NAME, VERSION, TASKS, read_book, files, decisions


def contents(lessons, exercises):
    index = ['# Nim ' + VERSION, '', 'Run `nim c -r examples/001/main.nim` from here.',
             'Compare `edits/001/main.nim`. The `rejected` examples intentionally fail compilation.',
             'In `practice/01/work.nim`, replace the error pragma with your implementation.',
             'Run it with `nim c -r`. Passing checks are silent. `miss.nim` demonstrates failing cases.', '']
    for item in lessons:
        index.append(f'- {item.n:03} {item.title}')
        for kind, sources, output, error in item.variants():
            folder = f'{kind}/{item.n:03}/'
            for file, text in sources.items():
                yield folder + file, text
            yield folder + 'expected.txt', (error or output) + '\n'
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
        out.append(f'<output>{esc(t.output)}</output><h4>Read the code</h4>')
        for piece, explanation in t.notes:
            out.append(f'<pre class="line">{esc(piece)}</pre><p>{prose(explanation)}</p>')
        out.append(f'<aside>{prose(t.rule)}</aside><h4>Change one line</h4><pre class="line">{esc(t.old)}</pre>')
        out.append('<small>With</small>' + code(t.new) + f'<details class="predict"><summary>Predict, then reveal output</summary><output>{esc(t.after)}</output><p>{prose(t.why)}</p>')
        for name, source in list(t.variants())[1][1].items():
            out.append(download(name,source,'Edited '+name))
        out.append('</details>')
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
    out.append('<h2 id="write">Write the code</h2><section>')
    out.extend(link('w'+str(e.n), e.title) for e in exercises)
    out.append('</section>')
    for e in exercises:
        out.append(f'<article id="w{e.n}"><small>Write {e.n:02}</small><h2>{e.title}</h2><p>{prose(e.contract)}</p>' + code(e.header))
        downloads = [download(kind+'.nim', sources[kind+'.nim'], kind+'.nim') for kind, sources, *_ in e.variants()]
        out.append('<footer>'+downloads[0]+link(e.related,'Review example')+'</footer>')
        if e.helper:
            out.append('<h4>Test helper</h4>' + code(e.helper))
        for call, expected, *_ in e.tests:
            out.append(f'<pre class="line">{esc(call)} → {esc(expected)}</pre>')
        failed = ', '.join(str(i) for i,case in enumerate(e.tests,1) if len(case)==3)
        out.append('<details class="answer"><summary>Show solution and near miss</summary>' + code(e.header+'\n'+e.solution) + f'<p>{prose(e.why)}</p><h4>Near miss · fails {failed}</h4>' + code(e.miss) + f'<p>{prose(e.trap)}</p><footer>{downloads[1]} {downloads[2]}</footer></details></article>')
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
