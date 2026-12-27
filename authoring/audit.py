"""Compare rendered and downloaded content against compiler inputs."""
from base64 import b64decode
from zipfile import ZipFile
import re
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
        expected = dict(contents(lessons, exercises))
        assert set(z.namelist()) == set(expected)
        for name, source in expected.items():
            assert z.read(name) == source.encode(), name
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
    print(len(pdf_file), 'pages,', links, 'links,', len(lessons), 'listings and edits,', len(expected), 'ZIP entries')


if __name__ == '__main__':
    check()
