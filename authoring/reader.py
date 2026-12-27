import base64
from html import escape as esc
import re
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from pygments import highlight
from pygments.lexers import NimrodLexer
from pygments.formatters import HtmlFormatter
from book import ROOT, NAME, VERSION, read_book, files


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
<nav><a href="#map">Nim {VERSION}</a><a href="#index">A–Z</a><a href="#write">Write</a>
<a download="{zipname}" href="data:application/zip;base64,{data}">ZIP ↓</a></nav>
<main><header id="map"><small>Pocket guide &nbsp; / &nbsp; {NAME}</small><h1>Write Nim</h1>
<p>108 programs · 18 chapters · 18 exercises</p></header>''']
    for i, chapter in enumerate(chapters):
        out.append(f'<section><h3>{i+1:02} &nbsp; {chapter}</h3>')
        for t in lessons[6*i:6*i+6]:
            out.append(link(t.n, f'{t.n:03}  {t.title}'))
        out.append('</section>')
    for t in lessons:
        out.append(f'<article id="{t.n}"><small>{t.n:03} &nbsp; / &nbsp; {chapters[t.chapter-1]}</small><h2>{t.title}</h2>')
        for name, source in files(t.code).items():
            out.append(f'<small>{name}</small>' + code(source))
        out.append(f'<output>{esc(t.output)}</output><h4>Read the code</h4>')
        for piece, explanation in t.notes:
            out.append(f'<pre class="line">{esc(piece)}</pre><p>{prose(explanation)}</p>')
        out.append(f'<aside>{prose(t.rule)}</aside><h4>Change one line</h4><pre class="line">{esc(t.old)}</pre>')
        out.append('<small>With</small>' + code(t.new) + f'<output>{esc(t.after)}</output><p>{prose(t.why)}</p>')
        if t.error:
            good, bad, message, note = t.error
            out.append('<h4>Rejected</h4>' + code(bad) + f'<output>{esc(message)}</output><p>{prose(note)}</p><small>Use</small>' + code(good))
        out.append('<footer>' + link(t.related, 'Also: ' + lessons[t.related-1].title) + link('w'+str(t.chapter),'Practice →') + '</footer></article>')
    out.append('<h2 id="write">Write the code</h2><section>')
    out.extend(link('w'+str(e.n), e.title) for e in exercises)
    out.append('</section>')
    for e in exercises:
        out.append(f'<article id="w{e.n}"><small>Write {e.n:02}</small><h2>{e.title}</h2><p>{prose(e.contract)}</p>' + code(e.header))
        if e.helper:
            out.append('<h4>Test helper</h4>' + code(e.helper))
        for call, expected, *_ in e.tests:
            out.append(f'<pre class="line">{esc(call)} → {esc(expected)}</pre>')
        out.append('<details><summary>Show solution and near miss</summary>' + code(e.header+'\n'+e.solution) + f'<p>{prose(e.why)}</p><h4>Near miss</h4>' + code(e.miss) + f'<p>{prose(e.trap)}</p></details></article>')
    out.append('<h2 id="index">A–Z</h2><section class="terms">')
    terms = [(term, t.n) for t in lessons for term in t.terms]
    out.extend(link(i, f'{term} · {i:03}') for term, i in sorted(terms, key=lambda p:p[0].lower()))
    out.append('</section></main></html>')
    for name in ('index', NAME):
        (ROOT / (name+'.html')).write_text('\n'.join(out), encoding='utf8', newline='\n')


if __name__ == '__main__':
    render()
