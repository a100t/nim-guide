"""Turn the shared records into a single editable, package-free Typst document."""
from json import dumps
import subprocess
from book import NAME, VERSION, ROOT, HERE, TASKS, files, read_book, decisions
from reader import render


def q(value):
    return dumps(value, ensure_ascii=False)


def prose(text):
    return ''.join(f'#{"word" if i % 2 else "text"}({q(s)})'
                   for i, s in enumerate(text.split('`')) if s)


def chunks(items, size):
    return [items[i:i+size] for i in range(0, len(items), size)]


def assemble():
    chapters, lessons, exercises = read_book()
    assert len(chapters) == len(exercises)
    terms = sorted(((k, t.n) for t in lessons for k in t.terms), key=lambda x:x[0].casefold())
    term_pages = chunks(terms, 36)
    toc = 2
    start = toc + len(chapters) // 3 + bool(len(chapters) % 3)
    choices = decisions(lessons)
    compare = start + len(lessons)
    practice = compare + len(chapters) + 1
    answers = practice + 1 + len(exercises)
    syntax = answers + len(exercises)
    lookup = syntax + len(chapters)
    repairs = lookup + len(term_pages)
    pages = repairs + len(exercises)
    defs = dict(edition=NAME, version=VERSION, pages=pages, toc=toc, compare=compare, practice=practice, terms=lookup)
    out = [f'#let {name} = {q(value)}' for name, value in defs.items()]
    out += [f'#set document(title: "Write Nim {VERSION} · {NAME}", date: none)',
            (HERE / 'layout.typ').read_text(encoding='utf8')]
    page = 0

    def mast(kicker, title):
        nonlocal page
        page += 1
        out.append(f'\n#mast({q(kicker)}, {q(title)}, {page})')

    def finish():
        out.append(f'\n#foot({page})')

    def tag(n, name, dark=False):
        assert 1 <= n <= pages
        out.append(f'#tag({n}, {q(name)}, dark: {q(dark)})')

    def rail(first, count):
        buttons = ''.join(f'({p}, {q(p==page)}),' for p in range(first, first+count))
        out.append(f'#rail(({buttons}))')

    def code(s, dark=True):
        out.append(f'#listing({q(s)}, dark: {q(dark)})')

    def explain(s):
        out.append(prose(s) + '\n')

    def console(t, kind, probe=False):
        for label, value in t.console_rows(kind, probe):
            out.append(f'#output({q(value)}, label: {q(label)})')

    mast('Nim · ' + VERSION, 'Task map')
    out.append('#hero()')
    assert sorted(sum(TASKS.values(), [])) == list(range(1,len(chapters)+1))
    out.append('#bar("Look up or practice")')
    tag(toc, f'Find a program  ·  {len(lessons)} worked examples', True)
    tag(compare, f'Compare alternatives  ·  {len(chapters)*3} decisions', True)
    tag(practice, f'Write a procedure  ·  {len(exercises)} exercises', True)
    tag(repairs, f'Debug a program  ·  {len(exercises)} repairs', True)
    tag(syntax, 'Read a line  ·  syntax by chapter', True)
    tag(lookup, f'Find a name  ·  {len(terms)} entries', True)
    for task, ids in TASKS.items():
        out.append(f'#bar({q(task)})')
        for i in ids:
            tag(start + 6*(i-1), f'{i:02}   {chapters[i-1]}')
    explain('Run `nim c -r examples/001/main.nim` inside the extracted ZIP. Each edit has its own complete program. Page numbers and shaded rows are links.')
    finish()
    for group, titles in enumerate(chunks(chapters, 3)):
        mast('Programs', f'Chapter index  /  {group+1}')
        rail(toc, start-toc)
        for j, title in enumerate(titles):
            i = group*3+j
            out.append(f'#bar({q(title)})')
            for t in lessons[6*i:6*i+6]:
                tag(start+t.n-1, f'{t.n:03}   {t.title}')
        finish()
    for t in lessons:
        chapter = t.chapter-1
        mast(f'{t.n:03}   /   {chapters[chapter]}', t.title)
        assert page == start+t.n-1
        for name, source in files(t.code).items():
            out.append(f'#cap({q(name)})')
            code(source.rstrip())
        if t.session:
            console(t, 'examples')
            explain(f'Arguments are listed separately. In stdin, `\\n` marks a line break. From the ZIP run `python replay.py {t.n}`.')
        else:
            out.append(f'#output({q(t.output)})')
        out.append('#bar("Read the code")')
        for piece, text in t.notes:
            code(piece, False)
            explain(text)
        out.append('#note[' + prose(t.rule) + ']')
        out.append('#bar("Change one line")')
        code(t.old, False)
        out.append('#cap("With")')
        code(t.new)
        if t.session:
            console(t, 'edits')
        else:
            out.append(f'#output({q(t.after)}, label: "Now")')
        explain(t.why)
        if t.session:
            out.append('#bar("Same program, different input")')
            console(t, 'examples', True)
            explain(t.session['why'])
        if t.error:
            good, bad, msg, why = t.error
            out.append('#bar("Compiler check · rejected")')
            code(bad)
            out.append(f'#output({q(msg)}, label: "Error")')
            explain(why)
            out.append('#cap("Use instead")')
            code(good, False)
        out.append('#rule()')
        tag(compare+t.chapter, 'Choose  ·  '+chapters[chapter], True)
        tag(toc+chapter//3, 'Chapter index  ·  '+chapters[chapter])
        tag(practice+t.chapter, 'Write  ·  '+exercises[chapter].title)
        tag(start+t.related-1, 'Also  ·  '+lessons[t.related-1].title)
        tag(syntax+chapter, 'Syntax  ·  '+chapters[chapter])
        rail(start + 6*chapter, 6)
        finish()
    mast('Decisions', 'Choose an approach')
    explain('Pick a task, compare the two approaches and follow either link to a complete program.')
    for i, chapter in enumerate(chapters, 1):
        tag(compare+i, f'{i:02}   {chapter}')
    finish()
    for i, rows in enumerate(choices):
        mast(f'Choose  /  {i+1:02}', chapters[i])
        for question, pair in rows:
            out.append(f'#bar({q(question)})')
            for n, explanation in pair:
                tag(start+n-1, lessons[n-1].title)
                explain(explanation)
        tag(compare, 'All decisions', True)
        finish()
    mast('Practice', 'Write the code')
    explain('Open `practice/01/work.nim` in the extracted kit. Replace the error pragma with your body. Run `nim c -r work.nim` from that folder. A passing run is silent. A failed run reports every mismatch and exits with status 1.')
    tag(repairs, 'Debug the faulty programs first', True)
    for e in exercises:
        tag(practice+e.n, f'{e.n:02}   {e.title}')
    tag(answers, 'Compare solutions and near misses', True)
    finish()
    for e in exercises:
        mast(f'Write  /  {e.n:02}', e.title)
        code(e.header+'\n  # Write the body here')
        explain(e.contract)
        if e.helper:
            out.append('#bar("Test helper")')
            code(e.helper)
        for i, (call, expected, *_) in enumerate(e.tests, 1):
            code(call, False)
            out.append(f'#output({q(expected)}, label: "Case {i}")')
        out.append('#bar("Hint")')
        explain(e.hint)
        tag(start+e.related-1, 'Review  ·  '+lessons[e.related-1].title)
        tag(repairs+e.n, 'Debug a faulty implementation')
        tag(answers+e.n-1, 'Show solution and near miss', True)
        finish()
    for e in exercises:
        mast(f'Answer  /  {e.n:02}', e.title)
        code(e.header+'\n'+e.solution)
        explain(e.why)
        out.append('#bar("Why the near miss fails")')
        code(e.miss, False)
        explain(e.trap)
        for i, call, expected, wrong in e.failures():
            code(call, False)
            out.append(f'#output({q(wrong)}, label: "Case {i} · Got")')
            out.append(f'#output({q(expected)}, label: "Need")')
        tag(practice+e.n, 'Back to the problem')
        tag(repairs+e.n, 'Back to the repair')
        tag(practice+e.n+1 if e.n < len(exercises) else practice, 'Next problem' if e.n < len(exercises) else 'All problems')
        finish()
    for i, chapter in enumerate(chapters):
        mast(f'Read syntax  /  {i+1:02}', chapter)
        for t in lessons[6*i:6*i+6]:
            snippet, text = t.notes[0]
            tag(start+t.n-1, t.title, True)
            code(snippet, False)
            explain(text)
        finish()
    for group, entries in enumerate(term_pages):
        mast('A–Z   /   lookup', entries[0][0]+' – '+entries[-1][0])
        for i in range(0, len(term_pages), 6):
            rail(lookup+i, min(6, len(term_pages)-i))
        for term, n in entries:
            tag(start+n-1, term)
        finish()
    mast('Debug', 'Find the counterexample')
    assert page == repairs
    explain('Each listing compiles but breaks its contract. Predict which calls fail, then run `nim c -r miss.nim` in the matching practice folder. Fix the implementation without changing the checks. A passing run prints nothing.')
    for e in exercises:
        tag(repairs+e.n, f'{e.n:02}   {e.title}')
    finish()
    for e in exercises:
        mast(f'Debug  /  {e.n:02}', e.title)
        code(e.header+'\n'+e.miss)
        explain(e.contract)
        if e.helper:
            out.append('#bar("Test helper")')
            code(e.helper)
        out.append('#bar("Which cases fail? · run in order")')
        for i, (call, expected, *_) in enumerate(e.tests, 1):
            code(call, False)
            out.append(f'#output({q(expected)}, label: "Need {i}")')
        explain(f'Run `nim c -r practice/{e.n:02}/miss.nim` from the kit. Compare the first mismatch with your prediction, then check the remaining cases.')
        tag(answers+e.n-1, 'Compare results and see a repair', True)
        tag(practice+e.n, 'Write from scratch  ·  hint')
        tag(repairs, 'All repairs')
        finish()
    assert page == pages
    source = '\n'.join(out) + '\n'
    (ROOT / f'{NAME}.typ').write_text(source, encoding='utf8', newline='\n')
    print(defs, 'start', start, 'answers', answers, 'syntax', syntax)
    return pages


if __name__ == '__main__':
    render()
    assemble()
    subprocess.run(['typst', 'compile', NAME+'.typ'], cwd=ROOT, check=True)
