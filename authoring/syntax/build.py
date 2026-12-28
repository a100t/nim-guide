"""Build the standalone Nim syntax trainer and printable drill cards."""
from base64 import b64encode
from html import escape
from json import dumps
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
import subprocess
from dataclasses import dataclass
import blocks
import pairs
from pygments import highlight
from pygments.formatters import HtmlFormatter
from pygments.lexers import NimrodLexer
from forms import HERE, ROOT, EDITION, VERSION, GAP, read_sheets, runner, probes

ZIP = EDITION + '-examples.zip'
MODES = ('answer','gap','line','result')
LABELS = dict(zip(MODES, ('Forms','Gaps','Lines','Results')))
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


@dataclass(frozen=True)
class Card:
    sheet: int
    number: int
    task: str
    prompt: str
    key: str
    note: str

    @property
    def ref(self):
        return f'{self.sheet:02}.{self.number}'


def repairs(sheets):
    cards = []
    for s in sheets:
        if s.trap:
            i,wrong,why = s.trap
            f = s.forms[i-1]
            bad = f.line.strip().replace('«'+f.answer+'»',wrong)
            assert bad != f.full
            cards.append(Card(s.n,i,bad,f.prompt,f.full,why))
    return chunks(cards,4)


def mixed(sheets):
    groups = {}
    seen = set()
    for block in (HERE/'mix.txt').read_text(encoding='utf8').strip().split('\n\n'):
        title,*lines = block.splitlines()
        assert len(lines)==5 and title not in groups, title
        cards = []
        for line in lines:
            ref, prompt = line.split(' ',1)
            n,i = map(int,ref.split('.'))
            assert 1<=n<=len(sheets) and 1<=i<=5 and (n,i) not in seen, ref
            seen.add((n,i))
            f = sheets[n-1].forms[i-1]
            frame = f.line.strip().replace('«'+f.answer+'»',GAP)
            assert frame.replace(GAP,f.answer)==f.full
            cards.append(Card(n,i,frame,prompt,f.answer,f.note))
        groups[title] = cards
    return groups


def deck(sheets):
    """Use exactly the checked web keys, including the independent mixed prompts."""
    def card(mode, s, i, question, key, note):
        earlier = '\n'.join(f.code for f in s.forms[:i-1])
        if s.imports:
            question = s.imports+'\n'+question
        return dict(id=f'{mode}:{s.n:02}.{i}', mode=mode, sheet=s.n, key=key, note=note,
                    question=question, context=earlier or 'First form on this sheet.')
    for kind,groups in [('fix',repairs(sheets)),('mix',mixed(sheets).values())]:
        for group in groups:
            for c in group:
                instruction = 'Correct the whole line.' if kind=='fix' else 'Fill the blank.'
                yield card(kind,sheets[c.sheet-1],c.number,'\n'.join([instruction,c.task,c.prompt]),c.key,c.note)
    for s in sheets:
        for i,f in enumerate(s.forms,1):
            yield card('gap',s,i,f.prompt+'\n'+f.replace(GAP),f.answer,f.note)
            cue = '\nGiven: '+f.cue if f.cue else ''
            yield card('line',s,i,'Write the whole line. '+f.prompt+cue+'\n'+f.blank,f.full,f.note)
            if f.expected:
                yield card('result',s,i,f.code+'\n'+f.assertion(True),f.expected,f.note)
    for b in blocks.blocks():
        yield b.card()
    comparisons = pairs.read_pairs()
    for spell in (False,True):
        for p in comparisons:
            for i in range(2):
                yield p.card(i,spell)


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
    yield 'probes.nim', probes(sheets)
    yield from blocks.kit(blocks.blocks())
    yield from pairs.kit(pairs.read_pairs())
    yield 'recall.nim', (HERE/'recall.nim').read_text(encoding='utf8').replace('@EDITION@',EDITION)
    yield 'cards.json', dumps(list(deck(sheets)),ensure_ascii=False,indent=1)+'\n'
    readme[2:2] = ['## Shuffled recall', '',
        'Run `nim c recall.nim` beside `cards.json`. Try `./recall gap 10` or `.\\recall.exe gap 10` on Windows.',
        'Modes: `all`, `gap`, `line`, `result`, `fix`, `mix`, `block`, `pair`, `spell`, `review`. Add a count and optionally a sheet number.',
        'Use `./recall pair 8` to predict results or `./recall spell 8` to write the corresponding syntax. `:context` shows the other version.',
        'In `pairs/spell/p01.nim` replace the two blanks with syntax that makes the assertions pass. Run `nim c -r pairs/spell/p01.nim`.',
        'In `pairs/work/p01.nim` fill both blanks and run `nim c -r pairs/work/p01.nim`. Each block starts fresh.',
        'Compare `pairs/answer/p01.nim`. Run all 64 assertions with `nim c -r pairs/run.nim`.',
        'Use `./recall block 3` for multiline practice. Keep two spaces per indentation level.',
        'Use `./recall exam 20` for 20 mixed blanks with one attempt each. Feedback follows the score. `:show` skips a prompt for review.',
        'Or replace the error marker in `blocks/work/b01.nim` and run `nim c -r blocks/work/b01.nim`. A passing run is silent.',
        '`:context` shows earlier forms. `:show` scores a miss; `:quit` stops. A first attempt always counts.',
        'A typo gets one retry with the first differing position. Only a correct first attempt clears a saved miss.',
        'Use `./recall status` to see IDs. `./recall carry nim-v15-missed.txt` merges matching IDs from a previous kit.',
        f'Wrong and revealed card IDs go in `{EDITION}-missed.txt` beside the executable. Correct recall removes them.',
        'Use `./recall review` to revisit them. No typed answers are saved.', '', '## Single sheets', '']
    repair_list = ['# Correct the marked form', '',
                   'Open the rejected module. Correct the line in the numbered form, then run `nim check` on the file.',
                   'Compare with the matching answer only after trying a correction.', '']
    for i, group in enumerate(repairs(sheets),1):
        repair_list.append(f'## Round {i}')
        for c in group:
            name = sheets[c.sheet-1].filename
            repair_list.append(f'- [{c.ref}](reject/{name}) · [Answer](answer/{name})')
    yield 'repair.md', '\n'.join(repair_list)+'\n'
    exercises = ['# Mixed recall', '', 'Each blank is independent. Write just the missing tokens, then open `mixed-key.md`.', '']
    answers = ['# Mixed recall · key', '']
    for j,(name,cards) in enumerate(mixed(sheets).items(),1):
        for document in (exercises,answers):
            document.append(f'## {j:02} · {name}\n')
        for c in cards:
            exercises.append(f'{c.ref} · {c.prompt}\n\n```nim\n{c.task}\n```\n')
            answers.append(f'[{c.ref}](answer/{sheets[c.sheet-1].filename}) · {c.note}\n\n```nim\n{c.task.replace(GAP,c.key)}\n```\n')
    yield 'mixed.md','\n'.join(exercises)
    yield 'mixed-key.md','\n'.join(answers)
    yield 'README.md', '\n'.join(readme)+'\n'


def data(raw):
    return b64encode(raw).decode('ascii')


def link(target, label):
    return f'<a href="#{target}">{escape(label)}</a>'


def code(text):
    return '<pre>'+highlight(text,lexer,formatter).rstrip()+'</pre>'


def explanation(note):
    text = ''.join(f'<code>{escape(part)}</code>' if i%2 else escape(part)
                   for i,part in enumerate(note.split('`')))
    return f'<p class="rule">{text}</p>'


def reveal(name, kind, label, body):
    # Unlike <details>, these controls participate in native form reset.
    return (f'<div class="reveal {kind}"><input type="checkbox" id="{name}">'
            f'<label for="{name}">{label}</label><div>{body}</div></div>')


def field(key, label, placeholder):
    pattern = ''.join(f'\\u{ord(c):04x}' for c in key)
    return (f'<input type="text" aria-label="{escape(label)}" spellcheck="false" autocomplete="off" '
            f'autocorrect="off" autocapitalize="off" required pattern="{pattern}" placeholder="{escape(placeholder)}">'
            '<span class="feedback"></span>')


def drill(s, i, f, mode):
    identity = f'{mode}-{s.n}-{i}'
    hint = cue = ''
    prompt = f.prompt
    if mode == 'gap':
        task, key, placeholder = f.replace(GAP), f.answer, 'Missing syntax'
    elif mode == 'line':
        task, key, placeholder = f.blank, f.full, 'Entire line, without indentation'
        if f.cue:
            cue = f'<p class="cue">Given: <code>{escape(f.cue)}</code></p>'
        hint = reveal('h-'+identity,'hint','Line frame',code(f.line.strip().replace('«'+f.answer+'»',GAP)))
    else:
        task, key, placeholder = f.code, f.expected, 'Right-hand side in Nim syntax'
        prompt = 'Predict the missing value.'
    check = f'<pre class="check">{escape(f.assertion(mode=="result"))}</pre>' if f.expected else ''
    solution = code(f.assertion()) if mode=='result' else code(f.code)
    answer = reveal('a-'+identity,'solution','Result' if mode=='result' else 'Form',solution+explanation(f.note))
    return (f'<div class="{mode} practice"><p>{escape(prompt)}</p>{cue}{code(task)}{check}'
            + field(key,f'{s.n}.{i} {mode}',placeholder) + hint + answer + '</div>')


def route(sheet, mode):
    return ('s' if mode=='answer' else mode)+str(sheet.n)


def tracker(count):
    return '<div class="tracker" aria-label="Exact matches by question">' + ''.join(
        f'<span>{i+1}</span>' for i in range(count))+'</div>'


def track_styles(count):
    return '\n'.join(
        f'form:has(.show-{m}:target):has(>section:nth-of-type({i}) .{m} input[type=text]:valid) .tracker span:nth-child({i})'
        '{background:var(--sea);color:white}' for i in range(1,count+1) for m in MODES[1:])


def round_html(prefix, heading, groups, instruction, names=None):
    parts = [f'<h2 id="{prefix}">{escape(heading)}</h2><p>{escape(instruction)}</p><div class="rounds">']
    for i,group in enumerate(groups,1):
        title = names[i-1] if names else f'{group[0].ref} – {group[-1].ref}'
        parts.append(link(f'{prefix}{i}',f'{i:02}   /   {title}'))
    parts.append('</div>')
    for i,group in enumerate(groups,1):
        target = f'{prefix}{i}'
        title = names[i-1] if names else heading
        parts.append(f'<form class="round {prefix}" id="{target}" autocomplete="off"><small>{escape(title)}  /  {i:02}</small><h3>{escape(instruction)}</h3>')
        parts.append('<label class="blind"><input type="checkbox"> Hide feedback until I finish</label>')
        for j,c in enumerate(group,1):
            key = f'{target}-{j}'
            parts.append(f'<section class="practice"><b>{j} · {c.ref}</b>{code(c.task)}<p>{escape(c.prompt)}</p>')
            parts.append(field(c.key,key,'Type the corrected line' if prefix=='fix' else 'Missing syntax'))
            answer = code(c.task.replace(GAP,c.key) if prefix=='mix' else c.key) + explanation(c.note) + link(f's{c.sheet}',f'Form {c.ref} →')
            parts.append(reveal(key,'solution','Answer and rule',answer)+'</section>')
        next_link = link(f'{prefix}{i+1}','Next round →') if i<len(groups) else link('map','Finish')
        parts.append('<p class="unblind">Uncheck “Hide feedback” above to see your results.</p>')
        parts.append('<footer>'+link(prefix,'Rounds')+'<button type="reset">Reset round</button>'+next_link+'</footer></form>')
    return '\n'.join(parts)


def drill_directory(sheets):
    parts = ['<div id="drills"><h2>Drill index</h2>',
             '<div class="start">'+link('pairs','Predict pairs')+link('spell','Spell pairs')+link('fix','Repairs')+link('mix','Mixed')+link('blocks','Blocks')+link('shuffle','Shuffle')+'</div>',
             '<p class="guide">Choose a mode, then a topic. Next stays in the same mode. Results covers library sheets.</p>',
             '<div class="modes" role="group" aria-label="Drill mode">']
    for m in MODES[1:]:
        parts.append(f'<label><input type="radio" name="drill-mode" value="{m}" {"checked" if m=="gap" else ""}><span>{LABELS[m]}</span></label>')
    parts.append('</div><div class="grid">')
    for group in chunks(sheets,6):
        parts.append(f'<div class="{"library-group" if group[0].imports else "language-group"}"><h3>{escape(group[0].group)}</h3>')
        for s in group:
            for m in modes(s)[1:]:
                parts.append(f'<a class="topic" data-drill="{m}" href="#{route(s,m)}">{s.n:02} · {escape(s.title)}</a>')
        parts.append('</div>')
    return '\n'.join(parts)+'</div></div>'


def block_html(items):
    out = ['<h2 id="blocks">Write a complete construct</h2><div class="rounds">']
    out.extend(link(b.name,b.label) for b in items)
    out.append('</div>')
    for i,b in enumerate(items):
        out.append(f'<form class="round construction" id="{b.name}" autocomplete="off"><small>Block {b.number:02}</small><h2>{escape(b.title)}</h2><p>{escape(b.prompt)}</p>')
        out.append('<p>Enter one line per box, with two spaces per indentation level.</p>')
        for j,line in enumerate(b.lines,1):
            out.append('<div class="practice">'+field(line,f'{b.name} line {j}',f'Line {j}')+'</div>')
        out.append('<p class="complete">All lines match.</p>')
        out.append(reveal(b.name+'-hint','hint','Indentation','<p>Leading spaces: '+b.indent+'</p>'))
        out.append(reveal(b.name+'-tests','hint','Executable check',code(b.tests)))
        out.append(reveal(b.name+'-answer','solution','Complete answer',code(b.code)+explanation(b.note)+link(f's{b.sheet}','Related sheet →')))
        nxt = link(items[i+1].name,'Next →') if i+1<len(items) else link('map','Finish')
        out.append('<footer>'+link('blocks','All blocks')+'<button type="reset">Reset</button>'+nxt+'</footer></form>')
    return '\n'.join(out)


def pairs_html(items,spell=False):
    prefix = 'write-' if spell else ''
    directory = 'spell' if spell else 'pairs'
    action = 'Write the syntax' if spell else 'Predict the result'
    parts = [f'<h2 id="{directory}">{action}</h2><p>Each side starts fresh. Fill both blanks before checking the answer.</p><div class="rounds">']
    parts.extend(link(prefix+p.name,f'{p.number:02} · {p.title}') for p in items)
    parts.append('</div>')
    for p in items:
        identity = prefix+p.name
        parts.append(f'<form class="round duo" id="{identity}" autocomplete="off"><small>{action} / {p.number:02}</small><h2>{escape(p.title)}</h2>')
        if p.imports:
            parts.append(code(p.imports))
        parts.append('<p>'+escape(p.prompt if spell else 'Enter both missing values in Nim syntax. The highlight shows what changed.')+'</p>')
        parts.append('<label class="blind"><input type="checkbox"> Hide feedback until I finish</label>')
        for i, letter in enumerate('AB'):
            left, right = p.listing(i,hide=not spell,marker='«»').split('«»')
            sample = escape(left)+'<mark>'+escape(GAP if spell else p.choices[i])+'</mark>'+escape(right)
            expected = p.choices[i] if spell else p.values[i]
            parts.append(f'<section class="practice"><b>{letter}</b><pre>{sample}</pre>'+field(expected,identity+letter,'Missing syntax' if spell else 'Missing value')+'</section>')
        if spell:
            parts.append(reveal('options-'+identity,'solution','Two possible spellings',code('\n'.join(sorted(p.choices)))))
        answer = ''.join(f'<h3>{letter}</h3>'+code(p.listing(i,False)) for i,letter in enumerate('AB'))
        answer += explanation(p.reason)+link(f's{p.sheet}',f'Review sheet {p.sheet:02} →')
        parts.append(reveal('answer-'+identity,'solution','Both results and why',answer))
        parts.append(link(p.name,'Predict these results →') if spell else link('write-'+p.name,'Write these forms →'))
        nxt = link(prefix+items[p.number].name,'Next pair →') if p.number<len(items) else link('drills','Finish')
        parts.append('<footer>'+link(directory,'All pairs')+'<button type="reset">Reset pair</button>'+nxt+'</footer></form>')
    return '\n'.join(parts)


def sheet_html(s, routes, repair_links):
    anchors = ''.join(f'<span class="route show-{m}" id="{route(s,m)}"></span>' for m in modes(s)[1:])
    choices = ''.join(f'<a class="to-{m}" href="#{route(s,m)}">{LABELS[m]}</a>' for m in modes(s))
    parts = [f'''<form class="sheet" id="s{s.n}" autocomplete="off">{anchors}<small>{s.n:02} / {escape(s.group)}</small>
<h2>{escape(s.title)}</h2><div class="modes">{choices}</div>
<div class="gap intro">Fill the blank. Use the exact spacing in the form.</div>
<div class="line intro">Write the whole line. Given words are in order. Keep internal spaces and omit indentation.</div>''']
    if s.imports:
        parts.append(f'<div class="result intro">Complete the right-hand side of each assertion using the spelling in Forms. Include quotes on strings.</div><div class="import">{code(s.imports)}<small>Five steps · bindings carry forward</small></div>')
    parts.append(tracker(5))
    for i, f in enumerate(s.forms,1):
        check = f'<pre class="check">{escape(f.assertion())}</pre>' if f.expected else ''
        parts.append(f'<section id="f{s.n}-{i}"><b>{s.n:02}.{i}</b><div class="answer">{code(f.code)}{check}{explanation(f.note)}</div>')
        parts.extend(drill(s,i,f,mode) for mode in modes(s)[1:])
        parts.append('</section>')
    if s.trap:
        i, wrong, why = s.trap
        bad = s.forms[i-1].line.strip().replace('«'+s.forms[i-1].answer+'»',wrong)
        parts.append(f'<aside class="answer"><small>Rejected · {s.n:02}.{i}</small>{code(bad)}<p>{escape(why)}</p></aside>')
        parts.append('<div class="answer">'+link(repair_links[s.n],'Practice this repair →')+'</div>')
    parts.append('<div class="actions">')
    for mode in modes(s):
        src = data(s.source(mode).encode())
        parts.append(f'<a class="{mode}" download="{mode}{s.n:02}.nim" href="data:text/plain;base64,{src}">{mode}{s.n:02}.nim ↓</a>')
    parts.append('<button type="reset">Reset sheet</button></div>')
    for m in modes(s):
        home = link('drills','Drills') if m!='answer' else link('library','Stdlib') if s.imports else link('map','Syntax')
        sequence = routes[m]
        pos = sequence.index(s)
        prev = route(sequence[pos-1],m) if pos else 'map'
        nxt = route(sequence[pos+1],m) if pos+1 < len(sequence) else 'map'
        parts.append(f'<div class="{m}"><footer>'+link(prev,'← Back') + home +
                     link(nxt,'Next →' if nxt!='map' else 'Finish')+'</footer></div>')
    parts.append('</form>')
    return '\n'.join(parts)


def html(sheets):
    with ZipFile(ROOT/ZIP,'w') as archive:
        for name, body in kit(sheets):
            archive.writestr(ZipInfo(name),body.encode(),compress_type=ZIP_DEFLATED)
    css = (HERE/'trainer.css').read_text(encoding='utf8') + '\n' + track_styles(5)
    routes = {m:[s for s in sheets if m in modes(s)] for m in MODES}
    fixes = repairs(sheets)
    mixes = mixed(sheets)
    repair_links = {c.sheet:f'fix{i}' for i,g in enumerate(fixes,1) for c in g}
    out = [f'''<!doctype html><html lang="en"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Nim {VERSION} · Syntax and standard library</title><style>{css}</style>
<nav>{link('map','Syntax')}{link('drills','Drills')}{link('library','Stdlib')}{link('marks','Symbols')}{link('terms','A–Z')}
<a download="{ZIP}" href="data:application/zip;base64,{data((ROOT/ZIP).read_bytes())}">ZIP ↓</a></nav>
<main><header id="map"><small>Nim {VERSION}  /  Syntax {NUMBER}</small><h1>Write it from memory.</h1>
<p>{len(sheets)*5} forms · {len(sheets)} sheets</p></header>
<h2>Syntax index</h2><div class="grid" id="syntax-index">''']
    for group in chunks([s for s in sheets if not s.imports],6):
        out.append(f'<div><h3>{escape(group[0].group)}</h3>')
        out.extend(f'<a class="topic" href="#s{s.n}">{s.n:02} · {escape(s.title)}</a>' for s in group)
        out.append('</div>')
    out.append('</div><h2 id="library">Standard library</h2><div class="catalog">')
    for s in library(sheets):
        out.append(f'<a class="topic" href="#s{s.n}">{s.n:02} · {escape(s.title)}<code>{escape(s.imports)}</code></a>')
    out.append('</div>')
    out.append(drill_directory(sheets))
    out.append('''<div class="topic" id="shuffle"><h2>Shuffle and revisit misses</h2>
<p>Extract the ZIP. Run <code>nim c recall.nim</code> in its root. The questions are built into your local executable.</p>
<pre>./recall all 10\n./recall line 5 37\n./recall block 3\n./recall exam 20\n./recall status\n./recall review</pre>
<p><code>exam</code> gives you a shuffled set of mixed blanks. Corrections appear after the score. Use <code>:show</code> to skip a question for review.</p>
<p>A typo gets a position hint and one retry. A card stays in review until you recall it on the first try. To bring earlier misses forward, run <code>./recall carry nim-v15-missed.txt</code> with the path to your old file.</p>
<p>On Windows use <code>.\\recall.exe</code>. Enter <code>:context</code> for earlier declarations, <code>:show</code> to reveal and mark a miss, or <code>:quit</code> to finish. Only missed card IDs are saved, beside the executable.</p></div>''')
    out.append('<div class="extra-drills">'+round_html('fix','Repair a rejected line',fixes,'Rewrite each line without leading indentation.')+'</div>')
    out.append('<div class="extra-drills">'+round_html('mix','Mixed recall',list(mixes.values()),'Fill each blank independently.',list(mixes))+'</div>')
    out.extend(sheet_html(s,routes,repair_links) for s in sheets)
    out.append('<div class="extra-drills">'+block_html(blocks.blocks())+'</div>')
    comparisons = pairs.read_pairs()
    for spell in (False,True):
        out.append('<div class="extra-drills">'+pairs_html(comparisons,spell)+'</div>')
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


def printed_note(note):
    parts = []
    for i,text in enumerate(note.split('`')):
        if not text:
            continue
        if i%2:
            token = f'word({q(text)})'
            parts.append('#'+(f'box({token})' if len(text)<=14 else token))
        else:
            parts.append(f'#text({q(text)})')
    return ''.join(parts)


def book(sheets):
    sections = chunks(sheets,6)
    symbols = list(marks(sheets))
    index = chunks(terms(sheets),30)
    lib = [s for s in sheets if s.imports]
    modules = chunks(library(sheets), 12)
    directories = chunks(sections,2)
    start = 2 + len(directories)
    drill_index = start + len(sheets)
    practice = drill_index + 1 + len(directories)
    compare = practice + len(sheets)
    lookup = compare + len(symbols)
    directory = lookup + len(index)
    results = directory + len(modules)
    lines = results + len(lib)
    fixes = repairs(sheets)
    fix = lines + len(sheets)
    fix_pages = {c.sheet:fix+i for i,g in enumerate(fixes,1) for c in g}
    mixes = mixed(sheets)
    mix = fix + len(fixes)+1
    units = blocks.blocks()
    constructs = mix + len(mixes)+1
    solutions = constructs+1+len(units)
    comparisons = pairs.read_pairs()
    pair_index = solutions+len(units)
    pair_answers = pair_index+len(comparisons)+1
    spell_index = pair_answers+len(comparisons)
    shuffle = spell_index+1+len(comparisons)
    pages = shuffle
    out = [f'#set document(title: "Nim {VERSION} · Syntax", date: none)',
           f'#let version = "{VERSION}"\n#let edition = "{EDITION}"',
           f'#let toc = 2\n#let practice = {drill_index}\n#let compare = {compare}\n#let terms = {lookup}\n#let pages = {pages}',
           (HERE.parent/'layout.typ').read_text(encoding='utf8')]
    page = 0
    def begin(kicker, title):
        nonlocal page
        page += 1
        out.append(f'\n#mast({q(kicker)}, {q(title)}, {page})')

    def end():
        out.append(f'#foot({page}, contents: "Syntax", alternatives: "Symbols", exercises: "Drills")')

    def tag(target, title, dark=False):
        assert 1 <= target <= pages
        out.append(f'#tag({target}, {q(title)}, dark: {q(dark)})')

    def rail(first, size):
        buttons = ''.join(f'({p}, {q(p==page)}),' for p in range(first, first+size))
        out.append(f'#rail(({buttons}))')

    begin(f'Nim {VERSION}   /   Edition {NUMBER}', 'Syntax')
    cover = '\n'.join(f.code for f in sheets[36].forms[:2])
    out.append(f'#listing({q(cover)})')
    tag(2, f'Syntax index  ·  {len(sheets)} sheets', True)
    tag(drill_index, 'Drill index  ·  practice by topic or mode', True)
    tag(directory, f'Standard library  ·  {len(lib)} sheets by import', True)
    tag(compare, 'Symbols  ·  compare the same mark', True)
    tag(lookup, 'A–Z  ·  jump to a form', True)
    out.append('#bar("Sheets")')
    for i, group in enumerate(sections):
        tag(2+i//2,f'{group[0].n:02}–{group[-1].n:02}   {group[0].group}')
    out.append('#bar("Symbols")')
    for i,(name,_) in enumerate(symbols):
        tag(compare+i,name)
    end()
    for groups in directories:
        begin('Syntax index',f'{groups[0][0].n:02}–{groups[-1][-1].n:02}   /   Syntax')
        rail(2,start-2)
        for group in groups:
            out.append(f'#bar({q(group[0].group)})')
            for s in group:
                tag(start+s.n-1,f'{s.n:02}   {s.title}')
        end()
    def drill_pages():
        assert page+1 == drill_index
        begin('Practice','Drill index')
        out.append('#bar("By topic")')
        for i,groups in enumerate(directories,1):
            names = ' / '.join(group[0].group for group in groups)
            tag(drill_index+i,f'{groups[0][0].n:02}–{groups[-1][-1].n:02}   {names}')
        out.append('#bar("By mode")')
        tag(practice,'Gaps  ·  fill the missing syntax',True)
        tag(lines,'Lines  ·  write from memory',True)
        tag(results,f'Results  ·  {len(lib)*5} checked expressions',True)
        tag(fix,f'Repairs  ·  {len(fix_pages)} rejected lines',True)
        tag(mix,f'Mixed recall  ·  {len(mixes)} rounds',True)
        tag(constructs,f'Blocks  ·  {len(units)} complete constructs',True)
        tag(pair_index,f'Pairs  ·  {len(comparisons)} spelling contrasts',True)
        tag(spell_index,'Spell  ·  write the syntax from the result',True)
        tag(shuffle,'Shuffle and revisit misses  ·  local trainer',True)
        end()
        for groups in directories:
            begin('Drill index',f'{groups[0][0].n:02}–{groups[-1][-1].n:02}   /   Drills')
            rail(drill_index+1,len(directories))
            for group in groups:
                out.append(f'#bar({q(group[0].group)})')
                headers = ', '.join(q(LABELS[m]) for m in modes(group[0])[1:])
                out.append(f'#drill-table(({headers}), (')
                for s in group:
                    targets = [practice+s.n-1, lines+s.n-1]
                    if s.imports:
                        targets.append(results+lib.index(s))
                    out.append(f'  ({q(f"{s.n:02}   {s.title}")}, ({", ".join(map(str,targets))})),')
                out.append('))')
            end()
    def sheet_page(s, mode, first, pos):
        drill = mode == 'Drill'
        line = mode == 'Lines'
        predict = mode == 'Results'
        begin(f'{mode} {s.n:02}   /   {s.group}',s.title)
        assert page == first + pos
        alt = (practice if mode=='Forms' else start)+s.n-1
        if mode != 'Forms':
            tag(alt,'Reveal the five forms',True)
        if s.imports:
            out.append(f'#listing({q(s.imports)})')
            out.append('#text("Use the bindings in order. Fill each right-hand side.")' if predict else '#text("Read from top to bottom. Bindings carry forward.")')
        for i,f in enumerate(s.forms,1):
            out.append(f'#bar("{s.n:02}.{i}")')
            task = f.blank if line else f.replace(GAP) if drill else f.code
            out.append(f'#listing({q(task)})')
            if f.expected:
                out.append(f'#listing({q(f.assertion(predict))}, dark: false)')
            if not predict:
                out.append(printed_note(f.prompt if drill or line else f.note)+'\n')
            if line and f.cue:
                out.append(f'#text(size: 11.6pt, fill: sea, {q("Given: "+f.cue)})\n')
        if s.trap and mode=='Forms':
            i,wrong,why = s.trap
            f = s.forms[i-1]
            out.append(f'#bar("Rejected  ·  {s.n:02}.{i}")')
            out.append(f'#listing({q(f.line.strip().replace("«"+f.answer+"»",wrong))}, dark: false)')
            out.append(f'#note[#text({q(why)})]')
            tag(fix_pages[s.n],'Practice this repair')
        tag(alt,'Practice these five forms' if mode=='Forms' else 'Check the answers',True)
        if drill or predict:
            tag(lines+s.n-1,'Write the five lines from memory')
        elif line:
            tag(practice+s.n-1,'Show the frames')
        if s.imports:
            if drill or line:
                tag(results+lib.index(s),'Predict these five results')
            tag(directory,'Standard library  ·  find an import')
        if mode=='Forms':
            tag(2+(s.n-1)//12,'Syntax index  ·  '+s.group)
        else:
            tag(drill_index+1+(s.n-1)//12,'Drill index  ·  '+s.group)
        rail(first+6*(pos//6),6)
        end()
    for mode, first in [('Forms',start),('Drill',practice)]:
        if mode=='Drill':
            drill_pages()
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
        end()
    for i,s in enumerate(lib):
        sheet_page(s,'Results',results,i)
    for i,s in enumerate(sheets):
        sheet_page(s,'Lines',lines,i)
    def rounds(first, heading, groups, instruction, names=None):
        assert first == page+1
        begin('Practice',heading)
        out.append(f'#text({q(instruction)})')
        for i,g in enumerate(groups,1):
            title = names[i-1] if names else f'{g[0].ref} – {g[-1].ref}'
            tag(first+i,f'Round {i:02}    /    {title}')
        end()
        for i,g in enumerate(groups,1):
            begin(f'{heading}  /  {i:02}',names[i-1] if names else f'Round {i:02}')
            out.append(f'#text({q(instruction)})')
            for j,c in enumerate(g,1):
                out.append(f'#bar("{j}   /   {c.ref}")')
                out.append(f'#listing({q(c.task)})')
                out.append(f'#text({q(c.prompt)})\n')
                tag(start+c.sheet-1, f'Check form {c.ref}')
            tag(first,'All rounds',True)
            end()
    rounds(fix,'Repair a rejected line',fixes,'Each line below fails in its original sheet. Rewrite it to match the prompt, then follow the check link.')
    rounds(mix,'Mixed recall',list(mixes.values()),'Fill each blank independently. Write all five answers before checking. For a shuffled test, run ./recall exam 20.',list(mixes))
    begin('Write from memory','Complete constructs')
    out.append('#text("Two spaces per level. Each answer has an executable check. Write your version before following the answer link.")')
    for b in units:
        tag(constructs+b.number,b.label)
    end()
    for b in units:
        begin(f'Block {b.number:02}', b.title)
        out.append(f'#text({q(b.prompt)})')
        out.append('#bar("Write one line in each slot")')
        for j in range(len(b.lines)):
            out.append(f'#listing("{j+1}   _________________________________", dark: false)')
        out.append('#bar("Your code must pass")')
        out.append(f'#listing({q(b.tests)})')
        tag(solutions+b.number-1,'Compare with the answer',True)
        tag(start+b.sheet-1,'Review related syntax')
        tag(constructs,'All blocks')
        end()
    for b in units:
        begin(f'Block {b.number:02}  /  answer',b.title)
        out.append(f'#listing({q(b.code)})')
        out.append(printed_note(b.note)+'\n')
        out.append(f'#text({q("Leading spaces: "+b.indent)})')
        out.append('#bar("Check")')
        out.append(f'#listing({q(b.tests)}, dark: false)')
        tag(constructs+b.number,'Try again')
        if b.number<len(units): tag(constructs+b.number+1,'Next block',True)
        tag(constructs,'All blocks')
        end()
    begin('Drills','Change one spelling')
    assert page == pair_index
    out.append('#text("Both versions compile. Predict the two results independently. One part of the spelling changes in each pair.")')
    for p in comparisons:
        tag(pair_index+p.number, f'{p.number:02}   {p.title}')
    end()
    for stage in ('Predict','Answer','Spell'):
        show = stage == 'Answer'
        spell = stage == 'Spell'
        if spell:
            begin('Drills','Write the syntax')
            assert page == spell_index
            out.append('#text("Use each required value to reconstruct the missing syntax. Write both versions before checking.")')
            for p in comparisons:
                tag(spell_index+p.number, f'{p.number:02}   {p.title}')
            end()
        for p in comparisons:
            begin(f'Pair {p.number:02}   /   {stage}',p.title)
            if p.imports:
                out.append(f'#listing({q(p.imports)})')
            if spell:
                out.append(f'#text({q(p.prompt)})')
            elif not show:
                out.append('#text("Each version starts fresh. Write the two missing right-hand sides before checking.")')
            for i,label in enumerate('AB'):
                out.append(f'#bar("{label}")')
                snippet = p.listing(i,False) if show else p.exercise(i,spell)
                out.append(f'#listing({q(snippet)})')
            if show:
                out.append(printed_note(p.reason)+'\n')
                tag(start+p.sheet-1, f'Review  ·  {sheets[p.sheet-1].title}')
                tag(pair_index+p.number,'Predict again')
                tag(spell_index+p.number,'Write the syntax')
                if p.number<len(comparisons):
                    tag(pair_index+p.number+1,'Next prediction',True)
                    tag(spell_index+p.number+1,'Next spelling',True)
            else:
                tag(pair_answers+p.number-1,'Compare the results',True)
            tag(spell_index if spell else pair_index,'All pairs')
            end()
    begin('Offline practice','Shuffle and review')
    out.append('#text("From the extracted ZIP, compile beside cards.json. On Windows replace ./recall with .\\\\recall.exe.")')
    for command, help_text in [
        ('nim c recall.nim','Compile once with the supplied deck. The executable contains the questions.'),
        ('./recall all 10','Draw ten prompts without replacement. Compare the exact spelling, ignoring outer spaces.'),
        ('./recall line 5 37','Write five full lines from sheet 37. Other modes: gap, result, fix and mix.'),
        ('./recall block 3','Write three complete constructs. Keep leading spaces. A retry identifies the line and character.'),
        ('./recall pair 8','Predict one result at a time. Use :context for the contrasting spelling.'),
        ('./recall spell 8','Work backward from the result. If you supply the other spelling, a hint points you back to the distinction.'),
        ('./recall exam 20','Try 20 mixed blanks with no hints or retries. Type :show to skip a prompt. Check corrections after the score and use review to retry misses.'),
        (':context','Show earlier declarations from this sheet. Return to the same question.'),
        (':show','Reveal the answer and record a miss. For a typo, use the first differing character to retry once. The first attempt determines your score.'),
        ('./recall status','See pending card IDs. Use :quit to stop a session.'),
        ('./recall carry nim-v15-missed.txt','Merge matching IDs from an earlier progress file. Give its full path if it lives in another directory.'),
        ('./recall review','Revisit misses. A correct answer removes the card from the saved list. Only card IDs are stored beside the executable.')]:
        out.append(f'#listing({q(command)})\n#text({q(help_text)})\n')
    tag(mix,'Mixed recall',True)
    tag(fix,'Repair a line')
    end()
    assert page == pages
    (ROOT/(EDITION+'.typ')).write_text('\n'.join(out)+'\n', encoding='utf8',newline='\n')
    print('Forms',start,'drills',practice,'symbols',compare,'index',lookup,'library',directory,'results',results,'lines',lines,'pages',pages)
    return dict(syntax=2, drills=drill_index, forms=start, gaps=practice, symbols=compare, index=lookup, library=directory,
                results=results, lines=lines, repairs=fix, mixed=mix, blocks=constructs, pairs=pair_index, spell=spell_index, shuffle=shuffle, pages=pages)


if __name__ == '__main__':
    sheets = read_sheets()
    html(sheets)
    book(sheets)
    subprocess.run(['typst','compile',EDITION+'.typ'], cwd=ROOT, check=True)
