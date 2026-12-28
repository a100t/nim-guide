"""Audit the shipped syntax editions against the checked sheet bodies."""
from base64 import b64decode
import os
import sys
import blocks
import pairs
import json
import shutil
import subprocess
from tempfile import TemporaryDirectory
from zipfile import ZipFile
import pymupdf as pdf
from playwright.sync_api import sync_playwright
from build import ZIP, kit, chunks, marks, terms, library, modes, repairs, mixed
from forms import ROOT, EDITION, GAP, read_sheets


def compact(text):
    return ''.join(text.split())


def check_book(sheets):
    with ZipFile(ROOT/ZIP) as z:
        expected = dict(kit(sheets))
        assert sorted(z.namelist()) == sorted(expected)
        for name, text in expected.items():
            assert z.read(name) == text.encode(), name
    doc = pdf.open(ROOT/(EDITION+'.pdf'))
    pages = len(doc)
    groups = chunks(sheets,12)
    start = 1 + len(groups)
    drills = start+len(sheets)
    gaps = drills+1+len(groups)
    index = gaps + len(sheets) + len(list(marks(sheets)))
    directory = index+len(chunks(terms(sheets),30))
    lib = [s for s in sheets if s.imports]
    results = directory + len(chunks(lib,12))
    lines = results+len(lib)
    hub = {l['page'] for l in doc[drills].get_links()}
    def entries(page):
        return {l['page'] for l in page.get_links() if page.get_textbox(l['from']).strip() not in ('Prev','Next')}
    for i, group in enumerate(groups,1):
        syntax = entries(doc[i])
        practice = entries(doc[drills+i])
        assert drills+i in hub
        assert syntax.intersection(range(start,drills)) == {start+s.n-1 for s in group}
        for base,topics in [(gaps,sheets),(lines,sheets),(results,lib)]:
            destinations = set(range(base,base+len(topics)))
            assert not syntax.intersection(destinations)
            assert practice.intersection(destinations) == {base+topics.index(s) for s in group if s in topics}
    fix = lines+len(sheets)
    fixes = repairs(sheets)
    mix = fix+1+len(fixes)
    sets = mixed(sheets)
    constructs = mix+1+len(sets)
    units = blocks.blocks()
    contrasts = pairs.read_pairs()
    first_pair = constructs+2+len(units)*2
    first_spell = first_pair+2*len(contrasts)+1
    assert pages == len(doc.get_toc()) == first_spell+len(contrasts)+1
    for i,pair in enumerate(contrasts):
        prompt = doc[first_pair+i]
        answer = doc[first_pair+i+len(contrasts)]
        spelling = doc[first_spell+i]
        assert answer.number in {l['page'] for l in spelling.get_links()}
        assert spelling.number in {l['page'] for l in answer.get_links()}
        assert compact(pair.prompt) in compact(spelling.get_text())
        assert answer.number in {link['page'] for link in prompt.get_links()}
        assert {prompt.number,start+pair.sheet-1} <= {link['page'] for link in answer.get_links()}
        assert prompt.get_text().count(GAP) == 2
        for side in range(2):
            assert compact(pair.listing(side)) in compact(prompt.get_text()),pair.title
            assert compact(pair.listing(side,False)) in compact(answer.get_text()),pair.title
            assert compact(pair.exercise(side,True)) in compact(spelling.get_text()),pair.title
        assert compact(pair.reason.replace('`','')) in compact(answer.get_text()),pair.title
    for b in units:
        work = doc[constructs+b.number]
        answer = doc[constructs+len(units)+b.number]
        assert compact(b.prompt) in compact(work.get_text())
        assert compact(b.code) in compact(answer.get_text())
        assert compact(b.note.replace('`','')) in compact(answer.get_text()), b.title
        assert answer.number in {l['page'] for l in work.get_links()}
        assert work.number in {l['page'] for l in answer.get_links()}
    assert 'recall.nim' in doc[-1].get_text()
    links = 0
    for p in doc:
        targets = p.get_links()
        links += len(targets)
        assert all(0 <= link.get('page',-1) < pages for link in targets), p.number+1
        assert len(targets)>=7
        for x,y,right,bottom,word,*_ in p.get_text('words'):
            assert 8 < x < right < p.rect.width-8 and 6 < y < bottom < p.rect.height-6, (p.number+1,word)
        if str(p.number+1) in sys.argv:
            dest = ROOT/'.checks'
            dest.mkdir(exist_ok=True)
            p.get_pixmap(matrix=pdf.Matrix(1.35,1.35)).save(dest/f'syntax{p.number+1}.png')
    for i,s in enumerate(sheets):
        ref = doc[start+i]
        test = doc[gaps+i]
        assert test.number in [l['page'] for l in ref.get_links()]
        assert ref.number in [l['page'] for l in test.get_links()]
        writing = doc[lines+i]
        assert writing.number in [l['page'] for l in test.get_links()]
        assert {ref.number, test.number} <= {l['page'] for l in writing.get_links()}
        writing_text = compact(writing.get_text())
        assert writing_text.count(GAP) == 5
        for f in s.forms:
            assert compact(f.blank) in writing_text and compact(f.prompt) in writing_text, s.title
        for page,drill in [(ref,False),(test,True)]:
            text = compact(page.get_text())
            if s.imports:
                assert compact(s.imports) in text
            for f in s.forms:
                body = f.replace(GAP) if drill else f.code
                assert compact(body) in text, (s.n,body,text[:450])
                if not drill:
                    assert compact(f.note.replace('`','')) in text, (s.n,f.note)
                if f.expected:
                    assert compact(f.assertion()) in text, (s.n,f.assertion())
            if drill:
                assert text.count(GAP) == 5, s.title
    for i,s in enumerate(lib):
        reference = start+s.n-1
        entry = doc[directory+library(sheets).index(s)//12]
        result = doc[results+i]
        assert reference in [l['page'] for l in entry.get_links()]
        assert reference in [l['page'] for l in result.get_links()]
        assert result.number in [l['page'] for l in doc[gaps+s.n-1].get_links()]
        text = compact(result.get_text())
        assert text.count(GAP)==5 and compact(s.imports) in text
        for f in s.forms:
            assert compact(f.assertion(True)) in text, s.title
    for i,group in enumerate(fixes,1):
        page = doc[fix+i]
        text = compact(page.get_text())
        targets = {l['page'] for l in page.get_links()}
        for c in group:
            assert compact(c.task) in text and start+c.sheet-1 in targets
            s = sheets[c.sheet-1]
            assert c.task in s.source('reject') and c.key in s.source()
    for i,(name,group) in enumerate(sets.items(),1):
        page = doc[mix+i]
        text = compact(page.get_text())
        assert compact(name) in text and text.count(GAP)==5, name
        targets = {l['page'] for l in page.get_links()}
        for c in group:
            assert compact(c.task) in text and start+c.sheet-1 in targets, c.ref
    print(pages,'pages,',links,'links,',len(expected),'ZIP entries checked')


def check_site(sheets):
    site = ROOT/'index.html'
    assert site.read_bytes() == (ROOT/(EDITION+'.html')).read_bytes()
    with sync_playwright() as pw:
        browser = pw.chromium.launch(channel=os.environ.get('BROWSER_CHANNEL') or None)
        page = browser.new_page(offline=True, java_script_enabled=False)
        page.set_default_timeout(6000)
        page.set_default_navigation_timeout(60000)
        page.goto(site.as_uri())
        assert page.locator('script').count()==0
        assert not page.locator('a[href^="#"]').evaluate_all('links => links.map(a => a.hash.slice(1)).filter(id => !document.getElementById(id))')
        assert page.locator('.sheet section .answer pre:first-child').all_text_contents()==[f.code for s in sheets for f in s.forms]
        notes = [f.note.replace('`','') for s in sheets for f in s.forms]
        assert page.locator('.sheet section .answer .rule').all_text_contents()==notes
        assert page.locator('.sheet .gap .solution .rule').all_text_contents()==notes
        assert page.locator('.construction .solution .rule').all_text_contents()==[b.note.replace('`','') for b in blocks.blocks()]
        assert page.locator('.sheet .import pre').all_text_contents()==[s.imports for s in sheets if s.imports]
        assert page.locator('.sheet .answer .check').all_text_contents()==[f.assertion() for s in sheets if s.imports for f in s.forms]
        assert page.locator('.result .check').all_text_contents()==[f.assertion(True) for s in sheets if s.imports for f in s.forms]
        assert page.locator('.cue code').all_text_contents()==[f.cue for s in sheets for f in s.forms if f.cue]
        files = page.locator('a[download]').evaluate_all('links => links.map(a=>[a.download,a.href.split(",")[1]])')
        assert b64decode(files[0][1]) == (ROOT/ZIP).read_bytes()
        assert [(a,b64decode(b).decode()) for a,b in files[1:]] == [
            (f'{m}{s.n:02}.nim',s.source(m)) for s in sheets for m in modes(s)]
        keys = [c.key for group in repairs(sheets) for c in group]
        keys.extend(c.key for group in mixed(sheets).values() for c in group)
        keys.extend(item for s in sheets for f in s.forms for item in (f.answer,f.full,f.expected) if item)
        fields = page.locator('.practice input[type=text]')
        with ZipFile(ROOT/ZIP) as archive:
            bank = json.loads(archive.read('cards.json'))
        keys.extend(b.code for b in blocks.blocks())
        contrasts = pairs.read_pairs()
        keys.extend(value for pair in contrasts for value in pair.values)
        keys.extend(value for pair in contrasts for value in pair.choices)
        assert page.locator('.duo .practice pre').all_text_contents()==[p.exercise(i,spell) for spell in (False,True) for p in contrasts for i in range(2)]
        assert page.locator('.duo mark').all_text_contents()==[x for p in contrasts for x in p.choices]+[GAP]*2*len(contrasts)
        assert page.locator('.duo .rule').all_text_contents()==[p.reason.replace('`','') for p in contrasts]*2
        assert len({c['id'] for c in bank}) == len(keys)
        assert [c['key'] for c in bank] == keys
        keys = [line for key in keys for line in key.splitlines()]
        assert fields.count()==len(keys)
        bad = fields.evaluate_all('''(fields,keys)=>fields.flatMap((input,i)=>{
          input.value=keys[i]; const valid=input.matches(':valid');
          input.value+='!'; const invalid=input.matches(':invalid');input.value='';
          return valid && invalid ? [] : [i];
        })''',keys)
        assert not bad, bad
        for width in [320,360,390,820,1280]:
            page.set_viewport_size({'width':width,'height':800})
            for mode in ('map','drills','s68','line68','result68','gap68','mix1','b01','p13','write-p21','fix1'):
                page.goto(site.as_uri()+'#'+mode)
                assert page.evaluate('document.documentElement.scrollWidth')==width,(mode,width)
        repair = page.locator('#fix1')
        repair.locator('.solution label').first.click()
        assert repair.locator('.solution pre').first.text_content() == keys[0]
        repair.locator('button').click()
        assert not repair.locator('.solution pre:visible').count()
        page.locator('nav a[href="#drills"]').click()
        page.locator('#drills a[href="#mix"]').click()
        page.locator('a[href="#mix1"]').first.click()
        round_one = page.locator('#mix1')
        round_one.locator('.blind input').check()
        round_one.locator('input[type=text]').first.fill(sheets[0].forms[1].answer)
        assert not round_one.locator('.feedback:visible,.solution:visible').count()
        assert round_one.locator('.unblind').is_visible()
        round_one.locator('.blind input').uncheck()
        assert round_one.locator('.feedback').first.is_visible()
        round_one.locator('.solution label').first.click()
        assert round_one.locator('.solution pre').first.text_content()==sheets[0].forms[1].full
        round_one.locator('a[href="#mix2"]').click()
        assert not page.locator('#mix2 .solution pre:visible').count()
        page.locator('nav a[href="#map"]').click()
        refs = page.locator('#syntax-index a, .catalog a').evaluate_all('links=>links.map(a=>a.hash)')
        assert sorted(refs)==sorted(f'#s{s.n}' for s in sheets)
        assert not page.locator('#drills').is_visible()
        page.locator('nav a[href="#drills"]').click()
        assert not page.locator('#syntax-index').is_visible()
        for mode in ('line','result','gap'):
            page.locator(f'#drills input[value={mode}] + span').click()
            targets = page.locator('[data-drill]:visible').evaluate_all('links=>links.map(a=>a.hash)')
            assert targets==[f'#{mode}{s.n}' for s in sheets if mode in modes(s)]
        page.locator('#drills a[href="#gap1"]').click()
        first = page.locator('#s1')
        assert not page.locator('.sheet .answer:visible').count()
        first.locator('a[href="#gap2"]').click()
        assert page.locator('#s2 .gap.practice').first.is_visible()
        page.locator('#s2 footer a[href="#gap1"]').click()
        for mode in ('gap','line'):
            first.locator(f'a.to-{mode}').click()
            assert not first.locator('section .answer').first.is_visible()
            block = first.locator('.'+mode+'.practice').first
            cell = first.locator('.tracker span').first
            initial = cell.evaluate('e=>getComputedStyle(e).backgroundColor')
            f = sheets[0].forms[0]
            block.locator('input[type=text]').fill(f.answer if mode=='gap' else f.full)
            assert cell.evaluate('e=>getComputedStyle(e).backgroundColor') != initial
            block.locator('.solution label').click()
            assert block.locator('.solution pre').is_visible()
        first.locator('button').click()
        assert first.locator('.line.practice').first.is_visible()
        assert not first.locator('input[type=text]:valid, input:checked, .solution pre:visible').count()
        page.locator('nav a[href="#library"]').click()
        page.locator('.catalog a[href="#s68"]').click()
        sheet = page.locator('#s68')
        sheet.locator('.to-result').click()
        assert sheet.locator('.result .check').first.is_visible()
        assert not sheet.locator('.answer .check').first.is_visible()
        for i,f in enumerate(sheets[67].forms):
            sheet.locator('.result input[type=text]').nth(i).fill(f.expected)
        assert '5 / 5' in sheet.locator('.intro.result').evaluate('e=>getComputedStyle(e,"::after").content')
        sheet.locator('.result input[type=text]').first.fill('0')
        assert '5 / 5' not in sheet.locator('.intro.result').evaluate('e=>getComputedStyle(e,"::after").content')
        sheet.locator('.result .solution label').first.click()
        assert sheet.locator('.result .solution pre').first.is_visible()
        page.locator('nav a[href="#drills"]').click()
        page.locator('#drills a[href="#blocks"]').click()
        page.locator('a[href="#b01"]').first.click()
        form = page.locator('#b01')
        for i,line in enumerate(blocks.blocks()[0].lines):
            form.locator('input[type=text]').nth(i).fill(line)
        assert form.locator('.complete').is_visible()
        form.locator('input[type=text]').nth(1).fill('a = 2')
        assert not form.locator('.complete').is_visible()
        page.locator('nav a[href="#drills"]').click()
        page.locator('#drills a[href="#pairs"]').click()
        page.locator('a[href="#p01"]').first.click()
        duo = page.locator('#p01')
        duo.locator('.blind input').check()
        assert not duo.locator('.solution').is_visible()
        duo.locator('.blind input').uncheck()
        duo.locator('.solution label').click()
        assert duo.locator('.rule').is_visible()
        duo.locator('button').click()
        assert not duo.locator('.rule').is_visible()
        duo.locator('a[href="#write-p01"]').click()
        spelling = page.locator('#write-p01')
        assert spelling.locator('.practice pre').first.is_visible()
        assert not spelling.locator('.rule').is_visible()
        spelling.locator('.solution label').last.click()
        assert spelling.locator('.rule').is_visible()
        spelling.locator('a[href="#p01"]').click()
        assert duo.is_visible()
        with page.expect_download() as downloaded:
            page.locator('nav a[download]').click()
        assert downloaded.value.path().read_bytes()==(ROOT/ZIP).read_bytes()
        browser.close()
    print(len(keys),'practice inputs,',len(files)-1,'source downloads, reveals, reset, offline layouts 320–1280px')


def check_recall():
    # Compile the files shipped to the learner, then exercise persistence across processes.
    with TemporaryDirectory(dir=ROOT/'.checks') as tmp:
        folder = ROOT/'.checks'/tmp
        with ZipFile(ROOT/ZIP) as archive:
            archive.extract('recall.nim',tmp)
            archive.extract('cards.json',tmp)
            for name in archive.namelist():
                if name.startswith('blocks/'): archive.extract(name,tmp)
        bank = {c['id']:c for c in json.loads((folder/'cards.json').read_text(encoding='utf8'))}
        flags = ['--colors:off','--hints:off','--skipUserCfg:on','--skipParentCfg:on',
                 '--parallelBuild:1',f'--nimcache:{ROOT / ".checks" / "recall-cache"}']
        if os.name=='nt' and shutil.which('gcc'):
            flags.append(f'--gcc.path:{os.path.dirname(shutil.which("gcc"))}')
        subprocess.run(['nim','c',*flags,'recall.nim'],cwd=tmp,check=True,timeout=240)
        subprocess.run(['nim','c','-r',*flags,'blocks/run.nim'],cwd=tmp,check=True,timeout=240)
        for b in blocks.blocks():
            src = (folder/'blocks'/'work'/(b.name+'.nim')).read_text(encoding='utf8')
            assert src.replace('{.error: "Replace this line with your block".}', b.code)==b.source(True)
        exe = folder / ('recall.exe' if os.name=='nt' else 'recall')
        progress = folder / f'{EDITION}-missed.txt'
        def run(args,answers='',status=0):
            proc = subprocess.run([str(exe),*args.split()],input=answers,encoding='utf8',
                                  capture_output=True,cwd=tmp,timeout=12)
            assert proc.returncode==status,(args,proc.stdout,proc.stderr)
            return proc.stdout
        assert 'No misses' in run('review')
        assert 'Score: 0/0' in run('all 1',':quit\n')
        assert not progress.exists()
        run('gap 0',status=2)
        run('result 1 1',status=2)
        assert 'Score: 0/5' in run('gap 8 1',':show\n'*5)
        missed = progress.read_text().splitlines()[1:]
        assert set(missed)=={f'gap:01.{i}' for i in range(1,6)}
        for mode,n in [('fix',1),('mix',1),('result',68),('line',37)]:
            first = run(f'{mode} 1 {n}',':context\nwrong answer\n:show\n')
            ids = [x for x in progress.read_text().splitlines()[1:] if x.startswith(mode+':')]
            assert len(ids)==1 and bank[ids[0]]['sheet']==n
            card = bank[ids[0]]
            assert card['context'] in first and 'Answer: '+card['key'] in first
            assert 'Score: 1/1  Review: 5' in run(f'review 1 {n}' if n!=1 else f'{mode} 1 {n}',card['key']+'\n')
        assert 'wrong answer' not in progress.read_text()
        key = bank['fix:01.2']['key']
        typo = run('fix 1 1',key[:-1]+'\n'+key+'\n')
        assert 'Correct prefix' in typo and 'Corrected' in typo and 'Score: 0/1' in typo
        assert 'fix:01.2' in run('status')
        assert 'Extra text' in run('fix 1 1',key+'!\n:show\n')
        assert 'First difference at character 2' in run('fix 1 1',key[0]+'!\n:quit\n')
        assert 'Score: 1/1' in run('fix 1 1',key+'\n')
        old = folder/'old.txt'
        old.write_text('Nim syntax practice / nim-v15\nfix:01.2\ngap:01.1\nunknown\n',encoding='utf8')
        assert 'Added: 1  Unknown: 1' in run('carry old.txt')
        assert 'Added: 0' in run('carry old.txt')
        assert 'unknown' not in run('status')
        old.write_text('invalid',encoding='utf8')
        before = progress.read_bytes()
        run('carry old.txt',status=2)
        assert before==progress.read_bytes()
        b = blocks.blocks()[0]
        wrong = b.code.replace('\n  ','\n ',1)
        out = run('block 1 2',wrong+'\n'+b.code+'\n')
        assert 'Line 2:' in out and 'Corrected.' in out and 'Score: 0/1' in out, out
        assert 'Score: 1/1' in run('review 1 2',b.code+'\n')
        mixed_key = bank['mix:01.2']['key']
        exam = run('exam 1 1',':context\n:show\n')
        assert 'No hints' in exam and 'Retry >' not in exam
        assert exam.index('Score: 0/1') < exam.index('Answer: '+mixed_key)
        assert 'mix:01.2' in run('status')
        assert 'Score: 1/1' in run('exam 1 1',mixed_key+'\n')
        assert 'mix:01.2' not in run('status')
        exam = run('exam 5 109','wrong\n'*5)
        assert 'Score: 0/5' in exam and exam.count('Answer: ')==5
        assert 'Answer:' not in exam.split('Score:')[0] and 'Retry >' not in exam
        out = run('pair 2 16',':context\n:show\n:show\n')
        assert 'other version' in out and 'Score: 0/2' in out
        assert 'pair:01.A' in run('status') and 'pair:01.B' in run('status')
        # Which side comes first is randomized. Cover both with the same guessed spelling.
        out = run('spell 2 16','a, b\n'*3)
        assert 'matches the other version' in out and 'Score: 1/2' in out, out
        assert 'spell:01.B' in run('status')
        assert 'spell:01.A' not in run('status')
        print('Native recall: retries, carry, pairs and',len(blocks.blocks()),'checked blocks passed')


if __name__ == '__main__':
    sheets = read_sheets()
    if '--site' not in sys.argv:
        check_book(sheets)
    if '--book' not in sys.argv:
        check_site(sheets)
    if '--recall' in sys.argv:
        check_recall()
