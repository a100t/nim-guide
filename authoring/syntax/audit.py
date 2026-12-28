"""Audit the shipped syntax editions against the checked sheet bodies."""
from base64 import b64decode
import os
import sys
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
    start = 1 + len(chunks(sheets,12))
    index = start + 2*len(sheets) + len(list(marks(sheets)))
    directory = index+len(chunks(terms(sheets),30))
    lib = [s for s in sheets if s.imports]
    results = directory + len(chunks(lib,12))
    lines = results+len(lib)
    fix = lines+len(sheets)
    fixes = repairs(sheets)
    mix = fix+1+len(fixes)
    sets = mixed(sheets)
    assert pages == len(doc.get_toc()) == mix+1+len(sets)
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
        test = doc[start+i+len(sheets)]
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
        assert result.number in [l['page'] for l in doc[reference].get_links()]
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
        page.goto(site.as_uri())
        assert page.locator('script').count()==0
        assert not page.locator('a[href^="#"]').evaluate_all('links => links.map(a => a.hash.slice(1)).filter(id => !document.getElementById(id))')
        assert page.locator('.sheet section .answer pre:first-child').all_text_contents()==[f.code for s in sheets for f in s.forms]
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
        assert fields.count()==len(keys)
        bad = fields.evaluate_all('''(fields,keys)=>fields.flatMap((input,i)=>{
          input.value=keys[i]; const valid=input.matches(':valid');
          input.value+='!'; const invalid=input.matches(':invalid');input.value='';
          return valid && invalid ? [] : [i];
        })''',keys)
        assert not bad, bad
        for width in [320,360,390,820,1280]:
            page.set_viewport_size({'width':width,'height':800})
            for mode in ('map','s68','line68','result68','gap68','mix1','fix1'):
                page.goto(site.as_uri()+'#'+mode)
                assert page.evaluate('document.documentElement.scrollWidth')==width,(mode,width)
        repair = page.locator('#fix1')
        repair.locator('.solution label').first.click()
        assert repair.locator('.solution pre').first.text_content() == keys[0]
        repair.locator('button').click()
        assert not repair.locator('.solution pre:visible').count()
        page.locator('a[href="#mix1"]').first.click()
        round_one = page.locator('#mix1')
        round_one.locator('.solution label').first.click()
        assert round_one.locator('.solution pre').first.text_content()==sheets[0].forms[1].full
        round_one.locator('a[href="#mix2"]').click()
        assert not page.locator('#mix2 .solution pre:visible').count()
        page.locator('nav a[href="#map"]').click()
        page.locator('.start a[href="#gap1"]').click()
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
        with page.expect_download() as downloaded:
            page.locator('nav a[download]').click()
        assert downloaded.value.path().read_bytes()==(ROOT/ZIP).read_bytes()
        browser.close()
    print(len(keys),'practice inputs,',len(files)-1,'source downloads, reveals, reset, offline layouts 320–1280px')


if __name__ == '__main__':
    sheets = read_sheets()
    if '--site' not in sys.argv:
        check_book(sheets)
    if '--book' not in sys.argv:
        check_site(sheets)
