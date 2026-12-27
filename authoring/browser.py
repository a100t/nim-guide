"""Exercise the file:// reader in a network-disabled, script-disabled browser."""
from base64 import b64decode
from collections import Counter
import os
from playwright.sync_api import sync_playwright
from book import ROOT, read_book


def check():
    chapters, lessons, exercises = read_book()
    with sync_playwright() as pw:
        browser = pw.chromium.launch(channel=os.environ.get('BROWSER_CHANNEL') or None)
        context = browser.new_context(offline=True, java_script_enabled=False, accept_downloads=True)
        page = context.new_page()
        page.goto((ROOT / 'index.html').as_uri())
        page.set_default_timeout(5000)
        assert page.locator('script').count() == 0
        broken = page.locator('a[href^="#"]').evaluate_all('links => links.map(a => a.hash.slice(1)).filter(id => !document.getElementById(id))')
        assert not broken, broken
        downloads = page.locator('a[download][href^="data:text"]').evaluate_all('nodes => nodes.map(a => [a.download, a.href.split(",")[1]])')
        wanted = [(k, source) for t in lessons+exercises for name, files, *_ in t.variants()
                  if name != 'rejected' for k, source in files.items()]
        assert Counter((k,b64decode(blob).decode()) for k,blob in downloads) == Counter(wanted)
        for t in lessons:
            if t.session:
                values = page.locator(f'article[id="{t.n}"] .console dd').all_text_contents()
                assert values == [v for kind, probe in [('examples',False), ('edits',False), ('examples',True)]
                                  for _,v in t.console_rows(kind, probe)], t.title
        for e in exercises:
            panel = page.locator(f'#w{e.n}')
            panel.locator('.hint summary').click()
            assert panel.locator('.hint aside').inner_text() == e.hint.replace('`','')
            panel.locator('.repair > summary').click()
            assert not panel.locator('.answer pre').is_visible()
            assert panel.locator('.repair > pre').text_content() == e.header+'\n'+e.miss
            panel.locator('.report summary').click()
            assert panel.locator('.report .again').is_visible()
            for i, *rest in e.failures():
                panel.locator('.quiz input').nth(i-1).check()
            assert panel.locator('.report .right').is_visible()
            assert panel.locator('.trace').all_text_contents() == [
                f'Expected  {expected}\nReceived  {actual}' for _,_,expected,actual in e.failures()]
            first_pass = next(i for i,test in enumerate(e.tests) if len(test) == 2)
            panel.locator('.quiz input').nth(first_pass).check()
            assert panel.locator('.report .again').is_visible()
            panel.locator('.quiz button').click()
            assert not panel.locator('.quiz input:checked').count()
        for w in [320, 360, 390, 820, 1280]:
            page.set_viewport_size({'width':w, 'height':800})
            assert page.evaluate('document.documentElement.scrollWidth') == w, w
            assert page.locator('nav').bounding_box()['height'] < 70
        for target in ['choose', 'c1', '1']:
            page.locator(f'a[href="#{target}"]').first.click()
            assert page.url.endswith('#'+target)
        page.locator('.predict summary').first.click()
        assert page.locator('.predict output').first.is_visible()
        page.locator('.answer summary').first.click()
        assert page.locator('.answer pre').first.is_visible()
        with page.expect_download() as response:
            page.locator('nav a[download]').click()
        download = response.value
        assert download.path().read_bytes() == (ROOT / download.suggested_filename).read_bytes()
        bad = page.locator('.recall input').evaluate_all('''(nodes, values) => nodes.flatMap((node,i) => {
          node.value = values[i]; const good = node.matches(':valid');
          node.value += '!'; return good && node.matches(':invalid') ? [] : [i+1];
        })''', [t.notes[0][0] for t in lessons])
        assert not bad, bad
        assert page.locator('.recall input').count() == len(lessons)
        page.locator('.recall input').first.fill(lessons[0].notes[0][0])
        assert page.locator('.recall .ok').first.is_visible()
        print(len(downloads), 'source downloads,', len(lessons), 'syntax checks,', len(exercises), 'debug quizzes, navigation, reveals and ZIP; 320–1280px offline')
        browser.close()


if __name__ == '__main__':
    check()
