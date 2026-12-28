"""Build the standalone Nim syntax trainer and printable drill cards."""
from base64 import b64encode
from html import escape
from json import dumps
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import subprocess
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import NimrodLexer
from forms import HERE, ROOT, EDITION, VERSION, GAP, read_sheets, runner

ZIP = EDITION + '-examples.zip'
MODES = ('answer','gap','line','result')
NUMBER = EDITION.split('-v')[1].zfill(2)
lexer = NimrodLexer(stripnl=False)
formatter = HtmlFormatter(nowrap=True)


def chunks(items, n):
    return [items[i:i+n] for i in range(0,len(items),n)]


def marks(sheets):
    for group in (HERE/'marks.txt').read_text(encoding='utf8').strip().split('\n\n'):
        name, *lines = group.splitlines()
        entries = []
        for line in lines:
            symbol, label, ids = line.split(' | ')
            refs = []
            for value in ids.split():
                n, i = map(int, value.split('.'))
                form = sheets[n-1].forms[i-1]
                refs.append((n,i,form.full))
            entries.append((symbol,label,refs))
        yield name, entries


def terms(sheets):
    return sorted([(term,s.n) for s in sheets for term in s.keys], key=lambda row:row[0].casefold())


def modes(sheet):
    return MODES if sheet.imports else MODES[:3]


def library(sheets):
    return sorted((s for s in sheets if s.imports), key=lambda s: s.imports.replace('[',''))


def kit(sheets):
    readme = ['# Nim 2.4.2 · Syntax', '', 'Pick one sheet. Each file is independent.',
              '1. Open `answer/s01.nim`. Memorize the five forms.',
              '2. In `gap/s01.nim`, replace each `___` with the missing syntax.',
              '3. In `line/s01.nim`, restore the five complete lines. Keep the indentation.',
              '4. Run `nim check line/s01.nim` from this directory. Compare with the answer too.', '',
              '## Standard library', '',
              'Read each sheet from top to bottom: later expressions can use earlier bindings.',
              'In `result/s61.nim`, replace each blank with the expected right-hand side.',
              'Run `nim c -r result/s61.nim` to execute all five assertions. Success is silent.',
              'Run `nim c -r library.nim` here to check all standard-library answers together.', '',
              'The checker validates syntax and types, not intent. A gap inside a literal or comment may still parse.',
              'Each file in `reject/` intentionally breaks one form. Compare it with the matching answer.', '']
    for s in sheets:
        readme.append(f'- [{s.n:02} {s.title}](answer/{s.filename})')
        for mode in modes(s):
            yield f'{mode}/{s.filename}', s.source(mode)
        if s.trap:
            yield f'reject/{s.filename}', s.source('reject')
    yield 'library.nim', runner(sheets)
    yield 'README.md', '\n'.join(readme)+'\n'


def data(raw):
    return b64encode(raw).decode('ascii')


def link(target, label):
    return f'<a href="#{target}">{escape(label)}</a>'


def code(text):
    return '<pre>'+highlight(text,lexer,formatter).rstrip()+'</pre>'


def drill(s, i, f, mode):
    hint = cue = ''
    prompt = f.prompt
    if mode == 'gap':
        task, key, placeholder = f.replace(GAP), f.answer, 'Missing syntax'
    elif mode == 'line':
        task, key, placeholder = f.blank, f.full, 'Entire line, without indentation'
        if f.cue:
            cue = f'<p class="cue">Given: <code>{escape(f.cue)}</code></p>'
        hint = f'<details class="hint"><summary>Show the frame</summary>{code(f.line.strip().replace("«"+f.answer+"»",GAP))}</details>'
    else:
        task, key, placeholder = f.code, f.expected, 'Right-hand side in Nim syntax'
        prompt = 'Predict the missing value.'
    # HTML patterns use Unicode Sets syntax. Escape punctuation, including brackets and quotes.
    pattern = ''.join(f'\\u{ord(c):04x}' for c in key)
    check = f'<pre class="check">{escape(f.assertion(mode=="result"))}</pre>' if f.expected else ''
    solution = code(f.assertion()) if mode=='result' else code(f.code)
    return f'''<div class="{mode} practice"><p>{escape(prompt)}</p>{cue}{code(task)}{check}
<input type="text" aria-label="{s.n}.{i} {mode}" spellcheck="false" autocomplete="off" autocorrect="off" autocapitalize="off" required pattern="{pattern}" placeholder="{placeholder}">
<span class="feedback"></span>{hint}
<details class="solution"><summary>Reveal {'result' if mode=='result' else 'form'}</summary>{solution}<p>{escape(f.note)}</p></details></div>'''


def sheet_html(s, total):
    choices = ''.join(f'<label><input type="radio" name="mode" value="{m}" {"checked" if m=="answer" else ""}><span>{label}</span></label>'
                      for m,label in zip(modes(s),['Forms','Gaps','Lines','Results']))
    parts = [f'''<form class="sheet" id="s{s.n}"><small>{s.n:02} / {escape(s.group)}</small>
<h2>{escape(s.title)}</h2><div class="modes">{choices}</div>
<div class="gap intro">Fill the blank. Use the exact spacing in the form.</div>
<div class="line intro">Write the whole line. Given words are in order. Keep internal spaces and omit indentation.</div>''']
    if s.imports:
        parts.append(f'<div class="result intro">Complete the right-hand side of each assertion using the spelling in Forms. Include quotes on strings.</div><div class="import">{code(s.imports)}<small>Five steps · bindings carry forward</small></div>')
    for i, f in enumerate(s.forms,1):
        check = f'<pre class="check">{escape(f.assertion())}</pre>' if f.expected else ''
        parts.append(f'<section id="f{s.n}-{i}"><b>{s.n:02}.{i}</b><div class="answer">{code(f.code)}{check}<p>{escape(f.note)}</p></div>')
        parts.extend(drill(s,i,f,mode) for mode in modes(s)[1:])
        parts.append('</section>')
    if s.trap:
        i, wrong, why = s.trap
        bad = s.forms[i-1].line.strip().replace('«'+s.forms[i-1].answer+'»',wrong)
        parts.append(f'<aside class="answer"><small>Rejected · {s.n:02}.{i}</small>{code(bad)}<p>{escape(why)}</p></aside>')
    parts.append('<div class="actions">')
    for mode in modes(s):
        src = data(s.source(mode).encode())
        parts.append(f'<a class="{mode}" download="{mode}{s.n:02}.nim" href="data:text/plain;base64,{src}">{mode}{s.n:02}.nim ↓</a>')
    parts.append('<button type="reset">Reset sheet</button></div>')
    home = link('library','Stdlib') if s.imports else link('map','Sheets')
    parts.append('<footer>'+link(f's{s.n-1}' if s.n>1 else 'map','← Back') + home +
                 link(f's{s.n+1}' if s.n<total else 'marks','Next →')+'</footer></form>')
    return '\n'.join(parts)


def html(sheets):
    with ZipFile(ROOT/ZIP,'w') as archive:
        for name, body in kit(sheets):
            archive.writestr(ZipInfo(name),body.encode(),compress_type=ZIP_DEFLATED)
    css = (HERE/'trainer.css').read_text(encoding='utf8')
    out = [f'''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Nim {VERSION} · Syntax and standard library</title><style>{css}</style>
<nav>{link('map','Sheets')}{link('library','Stdlib')}{link('marks','Symbols')}{link('terms','A–Z')}
<a download="{ZIP}" href="data:application/zip;base64,{data((ROOT/ZIP).read_bytes())}">ZIP ↓</a></nav>
<main><header id="map"><small>Nim {VERSION}  /  Syntax {NUMBER}</small><h1>Write it from memory.</h1>
<p>Fill a gap. Write the line. Predict the result of a library call.</p>
<div class="start">{link('s1','Start 01 →')}{link('library','Standard library')}</div></header>
<p class="guide">{len(sheets)*5} forms · {len(sheets)} sheets. Switch modes at the top of any sheet. The trainer checks spelling, including spaces. Use <code>nim check</code> for other valid spellings.</p><div class="grid">''']
    for group in chunks([s for s in sheets if not s.imports],6):
        out.append(f'<div><h3>{escape(group[0].group)}</h3>')
        out.extend(link(f's{s.n}',f'{s.n:02}   {s.title}') for s in group)
        out.append('</div>')
    out.append('</div><h2 id="library">Standard library</h2><p>Choose an import. Each sheet has five calls and five executable checks. Use Results to hide the expected values.</p><div class="catalog">')
    for s in library(sheets):
        out.append(f'<a href="#s{s.n}"><small>{s.n:02}</small> {escape(s.title)}<code>{escape(s.imports)}</code></a>')
    out.append('</div>')
    out.extend(sheet_html(s,len(sheets)) for s in sheets)
    out.append('<h2 id="marks">Symbols</h2>')
    for name, entries in marks(sheets):
        out.append(f'<h3>{escape(name)}</h3>')
        for symbol, label, refs in entries:
            out.append(f'<div class="symbol"><b>{escape(symbol)}</b> {escape(label)}')
            out.extend(f'<a href="#s{n}"><small>{n:02}.{i}</small><code>{escape(line)}</code></a>' for n,i,line in refs)
            out.append('</div>')
    out.append('<h2 id="terms">A–Z</h2><div class="terms">')
    out.extend(link(f's{n}',f'{term} · {n:02}') for term,n in terms(sheets))
    out.append('</div></main></html>')
    doc = '\n'.join(out)+'\n'
    for name in (EDITION, 'index'):
        (ROOT/(name+'.html')).write_text(doc,encoding='utf8',newline='\n')


def q(s):
    return dumps(s,ensure_ascii=False)


def book(sheets):
    sections = chunks(sheets,6)
    symbols = list(marks(sheets))
    index = chunks(terms(sheets),30)
    lib = [s for s in sheets if s.imports]
    modules = chunks(library(sheets), 12)
    start = 2 + len(chunks(sections,2))
    practice = start + len(sheets)
    compare = practice + len(sheets)
    lookup = compare + len(symbols)
    directory = lookup + len(index)
    results = directory + len(modules)
    pages = results + len(lib) - 1
    out = [f'#set document(title: "Nim {VERSION} · Syntax", date: none)',
           f'#let version = "{VERSION}"\n#let edition = "{EDITION}"',
           f'#let toc = 2\n#let practice = {practice}\n#let compare = {compare}\n#let terms = {lookup}\n#let pages = {pages}',
           (HERE.parent/'layout.typ').read_text(encoding='utf8')]
    page = 0
    def begin(kicker, title):
        nonlocal page
        page += 1
        out.append(f'\n#mast({q(kicker)}, {q(title)}, {page})')

    def end():
        out.append(f'#foot({page}, contents: "Sheets", alternatives: "Symbols", exercises: "Drill")')

    def tag(target, title, dark=False):
        assert 1 <= target <= pages
        out.append(f'#tag({target}, {q(title)}, dark: {q(dark)})')

    def rail(first, size):
        buttons = ''.join(f'({p}, {q(p==page)}),' for p in range(first, first+size))
        out.append(f'#rail(({buttons}))')

    begin(f'Nim {VERSION}   /   Edition {NUMBER}', 'Syntax')
    cover = '\n'.join(f.code for f in sheets[36].forms[:2])
    out.append(f'#listing({q(cover)})')
    out.append('#text("Five forms per sheet. Memorize the spellings, then switch to the matching drill and replace each blank.")')
    tag(start, f'Forms  ·  {len(sheets)*5} spellings', True)
    tag(directory, f'Standard library  ·  {len(lib)} sheets by import', True)
    tag(practice, 'Drills  ·  fill the missing syntax', True)
    tag(results, f'Results  ·  {len(lib)*5} checked expressions', True)
    tag(compare, 'Symbols  ·  compare the same mark', True)
    tag(lookup, 'A–Z  ·  jump to a form', True)
    out.append('#bar("Sheets")')
    for i, group in enumerate(sections):
        tag(2+i//2,f'{group[0].n:02}–{group[-1].n:02}   {group[0].group}')
    out.append('#bar("Symbols")')
    for i,(name,_) in enumerate(symbols):
        tag(compare+i,name)
    end()
    for groups in chunks(sections,2):
        begin('Sheets',f'{groups[0][0].n:02}–{groups[-1][-1].n:02}   /   Syntax')
        rail(2,start-2)
        for group in groups:
            out.append(f'#bar({q(group[0].group)})')
            for s in group:
                tag(start+s.n-1,f'{s.n:02}   {s.title}')
                tag(practice+s.n-1,f'Drill  {s.n:02}',True)
        end()
    def sheet_page(s, mode, first, pos):
        drill = mode == 'Drill'
        predict = mode == 'Results'
        begin(f'{mode} {s.n:02}   /   {s.group}',s.title)
        assert page == first + pos
        alt = (practice if mode=='Forms' else start)+s.n-1
        tag(alt,'Cover the answers  ·  drill' if mode=='Forms' else 'Reveal the five forms',True)
        if s.imports:
            out.append(f'#listing({q(s.imports)})')
            out.append('#text("Use the bindings in order. Fill each right-hand side.")' if predict else '#text("Read from top to bottom. Bindings carry forward.")')
        for i,f in enumerate(s.forms,1):
            out.append(f'#bar("{s.n:02}.{i}")')
            out.append(f'#listing({q(f.replace(GAP) if drill else f.code)})')
            if f.expected:
                out.append(f'#listing({q(f.assertion(predict))}, dark: false)')
            if not predict:
                out.append(f'#text({q(f.prompt if drill else f.note)})\n')
        if s.trap and mode=='Forms':
            i,wrong,why = s.trap
            f = s.forms[i-1]
            out.append(f'#bar("Rejected  ·  {s.n:02}.{i}")')
            out.append(f'#listing({q(f.line.strip().replace("«"+f.answer+"»",wrong))}, dark: false)')
            out.append(f'#note[#text({q(why)})]')
        tag(alt,'Practice these five forms' if mode=='Forms' else 'Check the answers',True)
        if s.imports:
            if not predict:
                tag(results+lib.index(s),'Predict these five results')
            tag(directory,'Standard library  ·  find an import')
        tag(2+(s.n-1)//12,'Sheet index  ·  '+s.group)
        rail(first+6*(pos//6),6)
        end()
    for mode, first in [('Forms',start),('Drill',practice)]:
        for i,s in enumerate(sheets):
            sheet_page(s, mode, first, i)
    for name, entries in symbols:
        begin('Symbols', name)
        rail(compare,len(symbols))
        for symbol,label,refs in entries:
            out.append(f'#bar({q(symbol+"   /   "+label)})')
            for n,i,line in refs:
                target = start+n-1
                out.append(f'#go({target}, grid(columns: (1fr, auto), gutter: 4pt, align(horizon, listing({q(line)}, dark: false, reserve: 36pt)), align(horizon, num("{n:02}.{i}"))))')
        end()
    for part in index:
        begin('A–Z', part[0][0]+' – '+part[-1][0])
        for i in range(0,len(index),5):
            rail(lookup+i,min(5,len(index)-i))
        for term,n in part:
            tag(start+n-1,term)
        end()
    for group in modules:
        begin('Standard library', 'Find an import')
        rail(directory,len(modules))
        for s in group:
            out.append(f'#listing({q(s.imports)})')
            tag(start+s.n-1,f'{s.n:02}   {s.title}')
        tag(results,'Predict the results',True)
        end()
    for i,s in enumerate(lib):
        sheet_page(s,'Results',results,i)
    assert page == pages
    (ROOT/(EDITION+'.typ')).write_text('\n'.join(out)+'\n', encoding='utf8',newline='\n')
    print('Forms',start,'drills',practice,'symbols',compare,'index',lookup,'library',directory,'results',results,'pages',pages)


if __name__ == '__main__':
    sheets = read_sheets()
    html(sheets)
    book(sheets)
    subprocess.run(['typst','compile',EDITION+'.typ'], cwd=ROOT, check=True)
