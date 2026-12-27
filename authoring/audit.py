"""Compare rendered and downloaded content against compiler inputs."""
from base64 import b64decode
from zipfile import ZipFile
from tempfile import TemporaryDirectory
import re
import subprocess
import sys
import pymupdf as pdf
from book import ROOT, NAME, read_book, files
from reader import contents


def compact(text):
    return ''.join(text.split())


def check():
    chapters, lessons, exercises = read_book()
    site = (ROOT / (NAME + '.html')).read_bytes()
    assert site == (ROOT / 'index.html').read_bytes()
    download = re.search(rb'data:application/zip;base64,([^"]+)', site)
    archive = ROOT / (NAME + '-examples.zip')
    assert b64decode(download[1]) == archive.read_bytes()
    with ZipFile(archive) as z:
        archive_files = dict(contents(lessons, exercises))
        assert set(z.namelist()) == set(archive_files)
        for name, source in archive_files.items():
            assert z.read(name) == source.encode(), name
        if '--replay' in sys.argv:
            with TemporaryDirectory(dir=ROOT / '.checks') as extracted:
                z.extractall(extracted)
                subprocess.run([sys.executable, 'replay.py', '158'], cwd=extracted, check=True, timeout=150)
    pdf_file = pdf.open(ROOT / (NAME + '.pdf'))
    assert len(pdf_file.get_toc()) == len(pdf_file)
    links = 0
    for p in pdf_file:
        targets = p.get_links()
        assert all(0 <= link.get('page', -1) < len(pdf_file) for link in targets), p.number+1
        links += len(targets)
        assert len(targets) >= 6, p.number+1
        for x, y, right, bottom, word, *_ in p.get_text('words'):
            assert x >= 10 and right <= p.rect.width-10 and 8 < y < bottom < p.rect.height-8, (p.number+1, word, x, right)
        if str(p.number+1) in sys.argv:
            dest = ROOT / '.checks'
            dest.mkdir(exist_ok=True)
            p.get_pixmap(matrix=pdf.Matrix(1.3, 1.3)).save(dest / f'p{p.number+1}.png')
    start = 2 + (len(chapters)+2)//3
    for lesson in lessons:
        page = pdf_file[start+lesson.n-2]
        displayed = compact(page.get_text())
        for s in [*files(lesson.code).values(), lesson.output, lesson.old, lesson.new, lesson.after]:
            assert compact(s) in displayed, (page.number+1, s, displayed[:500])
        if lesson.session:
            for kind, probe in [('examples',False), ('edits',False), ('examples',True)]:
                rows = lesson.console_rows(kind, probe)
                panel = ''.join(compact(k.upper()+v) for k,v in rows)
                assert panel in displayed, (lesson.n, panel)
    practice = start + len(lessons) + len(chapters) + 1
    repairs = len(pdf_file) - len(exercises)
    for e in exercises:
        problem = pdf_file[practice+e.n-1]
        answer = pdf_file[practice+len(exercises)+e.n-1]
        debug = pdf_file[repairs+e.n-1]
        assert compact(e.hint.replace('`','')) in compact(problem.get_text()), e.title
        assert compact(e.header + e.miss) in compact(debug.get_text()), e.title
        assert compact(e.header + e.solution) in compact(answer.get_text()), e.title
        for call, expected, *_ in e.tests:
            assert compact(call) in compact(debug.get_text()) and compact(expected) in compact(debug.get_text()), call
        for i, _, _, wrong in e.failures():
            assert compact(f'CASE {i} · GOT{wrong}') in compact(answer.get_text()), e.title
        for source, dest in [(debug, answer), (problem, debug), (answer, problem)]:
            assert dest.number in {link['page'] for link in source.get_links()}, (e.n, dest.number)
    print(len(pdf_file), 'pages,', links, 'links,', len(lessons), 'listings and edits,', len(archive_files), 'ZIP entries')


if __name__ == '__main__':
    check()
