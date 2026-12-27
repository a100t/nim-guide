"""Audit the shipped syntax editions against the checked sheet bodies."""
from base64 import b64decode
import os
import sys
from zipfile import ZipFile
import pymupdf as pdf
from playwright.sync_api import sync_playwright
from build import ZIP, MODES, kit, chunks, marks, terms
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
    assert pages == len(doc.get_toc()) == index+len(chunks(terms(sheets),30))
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
        for page,drill in [(ref,False),(test,True)]:
            text = compact(page.get_text())
            for f in s.forms:
                body = f.replace(GAP) if drill else f.code
                assert compact(body) in text, (s.n,body,text[:450])
            if drill:
                assert text.count(GAP) == 5, s.title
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
        assert page.locator('.sheet section .answer pre').all_text_contents()==[f.code for s in sheets for f in s.forms]
        files = page.locator('a[download]').evaluate_all('links => links.map(a=>[a.download,a.href.split(",")[1]])')
        assert b64decode(files[0][1]) == (ROOT/ZIP).read_bytes()
        assert [(a,b64decode(b).decode()) for a,b in files[1:]] == [
            (f'{m}{s.n:02}.nim',s.source(m)) for s in sheets for m in MODES]
        keys = [item for s in sheets for f in s.forms for item in (f.answer,f.full)]
        fields = page.locator('.practice input')
        assert fields.count()==len(keys)
        bad = fields.evaluate_all('''(fields,keys)=>fields.flatMap((input,i)=>{
          input.value=keys[i]; const valid=input.matches(':valid');
          input.value+='!'; const invalid=input.matches(':invalid');input.value='';
          return valid && invalid ? [] : [i];
        })''',keys)
        assert not bad, bad
        for width in [320,360,390,820,1280]:
            page.set_viewport_size({'width':width,'height':800})
            for mode in MODES:
                page.locator(f'.modes input[value={mode}]').evaluate_all('els=>els.forEach(e=>e.checked=true)')
                assert page.evaluate('document.documentElement.scrollWidth')==width,(mode,width)
        page.locator('nav a[href="#map"]').click()
        page.locator('a[href="#s1"]').first.click()
        first = page.locator('#s1')
        for mode in ('gap','line'):
            first.locator(f'input[value={mode}]').check()
            assert not first.locator('section .answer').first.is_visible()
            block = first.locator('.'+mode+'.practice').first
            block.locator('input').fill(keys[int(mode=='line')])
            assert block.locator('input').evaluate('e=>e.matches(":valid")')
            block.locator('.solution summary').click()
            assert block.locator('.solution pre').is_visible()
        first.locator('button').click()
        assert first.locator('section .answer').first.is_visible()
        assert not first.locator('.practice input:valid').count()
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
