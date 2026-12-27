"""Build the standalone Nim syntax trainer and printable drill cards."""
from base64 import b64encode
from html import escape
from json import dumps
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import subprocess
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import NimrodLexer
from forms import HERE, ROOT, EDITION, VERSION, GAP, read_sheets

ZIP = EDITION + '-examples.zip'
MODES = ('answer','gap','line')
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


def kit(sheets):
    readme = ['# Nim 2.4.2 · Syntax', '', 'Pick one sheet. Each file is independent.',
              '1. Open `answer/s01.nim`. Memorize the five forms.',
              '2. In `gap/s01.nim`, replace each `___` with the missing syntax.',
              '3. In `line/s01.nim`, restore the five complete lines. Keep the indentation.',
              '4. Run `nim check line/s01.nim` from this directory. Compare with the answer too.', '',
              'The checker validates syntax and types, not intent. A gap inside a literal or comment may still parse.',
              'Each file in `reject/` intentionally breaks one form. Compare it with the matching answer.', '']
    for s in sheets:
        readme.append(f'- [{s.n:02} {s.title}](answer/{s.filename})')
        for mode in MODES:
            yield f'{mode}/{s.filename}', s.source(mode)
        if s.trap:
            yield f'reject/{s.filename}', s.source('reject')
    yield 'README.md', '\n'.join(readme)+'\n'


def data(raw):
    return b64encode(raw).decode('ascii')


def link(target, label):
    return f'<a href="#{target}">{escape(label)}</a>'


def code(text):
    return '<pre>'+highlight(text,lexer,formatter).rstrip()+'</pre>'


def drill(s, i, f, mode):
    gap = mode == 'gap'
    task = f.replace(GAP) if gap else f.blank
    key = f.answer if gap else f.full
    # HTML patterns use Unicode Sets syntax. Escape punctuation, including brackets and quotes.
    pattern = ''.join(f'\\u{ord(c):04x}' for c in key)
    hint = '' if gap else f'<details class="hint"><summary>Show the frame</summary>{code(f.line.strip().replace("«"+f.answer+"»",GAP))}</details>'
    return f'''<div class="{mode} practice"><p>{escape(f.prompt)}</p>{code(task)}
<input type="text" aria-label="{s.n}.{i} {mode}" spellcheck="false" autocomplete="off" autocorrect="off" autocapitalize="off" required pattern="{pattern}" placeholder="{'Missing syntax' if gap else 'Entire line, without indentation'}">
<span class="feedback"></span>{hint}
<details class="solution"><summary>Reveal form</summary>{code(f.code)}<p>{escape(f.note)}</p></details></div>'''


def sheet_html(s, total):
    choices = ''.join(f'<label><input type="radio" name="mode" value="{m}" {"checked" if m=="answer" else ""}><span>{label}</span></label>'
                      for m,label in zip(MODES,['Forms','Gaps','Lines']))
    parts = [f'''<form class="sheet" id="s{s.n}"><small>{s.n:02} / {escape(s.group)}</small>
<h2>{escape(s.title)}</h2><div class="modes">{choices}</div>
<div class="gap intro">Fill the blank. Use the exact spacing in the form.</div>
<div class="line intro">Recall the whole line from Forms. Use the frame for a cue. Keep internal spaces and omit indentation.</div>''']
    for i, f in enumerate(s.forms,1):
        parts.append(f'<section id="f{s.n}-{i}"><b>{s.n:02}.{i}</b><div class="answer">{code(f.code)}<p>{escape(f.note)}</p></div>')
        parts.extend(drill(s,i,f,mode) for mode in ('gap','line'))
        parts.append('</section>')
    if s.trap:
        i, wrong, why = s.trap
        bad = s.forms[i-1].line.strip().replace('«'+s.forms[i-1].answer+'»',wrong)
        parts.append(f'<aside class="answer"><small>Rejected · {s.n:02}.{i}</small>{code(bad)}<p>{escape(why)}</p></aside>')
    parts.append('<div class="actions">')
    for mode in MODES:
        src = data(s.source(mode).encode())
        parts.append(f'<a class="{mode}" download="{mode}{s.n:02}.nim" href="data:text/plain;base64,{src}">{mode}{s.n:02}.nim ↓</a>')
    parts.append('<button type="reset">Reset sheet</button></div>')
    parts.append('<footer>'+link(f's{s.n-1}' if s.n>1 else 'map','← Back') + link('map','Sheets') +
                 link(f's{s.n+1}' if s.n<total else 'marks','Next →')+'</footer></form>')
    return '\n'.join(parts)


def html(sheets):
    with ZipFile(ROOT/ZIP,'w') as archive:
        for name, body in kit(sheets):
            archive.writestr(ZipInfo(name),body.encode(),compress_type=ZIP_DEFLATED)
    css = (HERE/'trainer.css').read_text(encoding='utf8')
    out = [f'''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Nim {VERSION} · Syntax</title><style>{css}</style>
<nav>{link('map','Sheets')}{link('marks','Symbols')}{link('terms','A–Z')}
<a download="{ZIP}" href="data:application/zip;base64,{data((ROOT/ZIP).read_bytes())}">ZIP ↓</a></nav>
<main><header id="map"><small>Nim {VERSION}  /  Syntax 08</small><h1>Write it from memory.</h1>
<p>Study five forms. Fill the gaps. Then write each line cold.</p>
<div class="start">{link('s1','Start 01 →')}{link('marks','Compare symbols')}</div></header>
<p class="guide">{len(sheets)*5} forms · {len(sheets)} sheets. Switch modes at the top of any sheet. The trainer checks spelling, including spaces. Use <code>nim check</code> for other valid spellings.</p><div class="grid">''']
    for group in chunks(sheets,6):
        out.append(f'<div><h3>{escape(group[0].group)}</h3>')
        out.extend(link(f's{s.n}',f'{s.n:02}   {s.title}') for s in group)
        out.append('</div>')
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
    start = 2 + len(chunks(sections,2))
    practice = start + len(sheets)
    compare = practice + len(sheets)
    lookup = compare + len(symbols)
    pages = lookup + len(index) - 1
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

    begin(f'Nim {VERSION}   /   Edition 08', 'Syntax')
    cover = '\n'.join(f.code for f in sheets[36].forms[:2])
    out.append(f'#listing({q(cover)})')
    out.append('#text("Five forms per sheet. Memorize the spellings, then switch to the matching drill and replace each blank.")')
    tag(start, f'Forms  ·  {len(sheets)*5} spellings', True)
    tag(practice, 'Drills  ·  fill the missing syntax', True)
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
    for drill in (False,True):
        for s in sheets:
            begin(f'{"Drill" if drill else "Forms"} {s.n:02}   /   {s.group}',s.title)
            assert page == (practice if drill else start)+s.n-1
            alt = (start if drill else practice)+s.n-1
            tag(alt,'Reveal the five forms' if drill else 'Cover the answers  ·  drill',True)
            for i,f in enumerate(s.forms,1):
                out.append(f'#bar("{s.n:02}.{i}")')
                out.append(f'#listing({q(f.replace(GAP) if drill else f.code)})')
                out.append(f'#text({q(f.prompt if drill else f.note)})\n')
            if s.trap and not drill:
                i,wrong,why = s.trap
                f = s.forms[i-1]
                out.append(f'#bar("Rejected  ·  {s.n:02}.{i}")')
                out.append(f'#listing({q(f.line.strip().replace("«"+f.answer+"»",wrong))}, dark: false)')
                out.append(f'#note[#text({q(why)})]')
            tag(alt,'Check the answers' if drill else 'Practice these five forms',True)
            tag(2+(s.n-1)//12,'Sheet index  ·  '+s.group)
            rail((practice if drill else start)+6*((s.n-1)//6),6)
            end()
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
    assert page == pages
    (ROOT/(EDITION+'.typ')).write_text('\n'.join(out)+'\n', encoding='utf8',newline='\n')
    print('Forms',start,'drills',practice,'symbols',compare,'index',lookup,'pages',pages)


if __name__ == '__main__':
    sheets = read_sheets()
    html(sheets)
    book(sheets)
    subprocess.run(['typst','compile',EDITION+'.typ'], cwd=ROOT, check=True)
