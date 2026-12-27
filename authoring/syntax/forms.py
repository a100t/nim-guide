"""Nim 2.4.2 syntax sheets: one compilable module and five marked forms per sheet."""
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import re
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
EDITION = 'nim-v8'
VERSION = '2.4.2'
GAP = '___'


@dataclass
class Form:
    prompt: str
    note: str
    marked: str

    @property
    def answer(self):
        return self.marked.split('«')[1].split('»')[0]

    def replace(self, s):
        return self.marked.replace('«' + self.answer + '»', s)

    @property
    def code(self):
        return self.replace(self.answer)

    @property
    def line(self):
        return next(line for line in self.marked.splitlines() if '«' in line)

    @property
    def full(self):
        return self.line.replace('«', '').replace('»', '').lstrip()

    @property
    def blank(self):
        return self.marked.replace(self.line, self.line[:len(self.line)-len(self.line.lstrip())]+GAP)


@dataclass
class Sheet:
    n: int
    group: str
    title: str
    keys: list
    forms: list
    trap: tuple | None

    @property
    def filename(self):
        return f's{self.n:02}.nim'

    def source(self, mode='answer'):
        parts = [f'# {self.n:02} / {self.title}']
        for i, form in enumerate(self.forms, 1):
            code = form.code
            if mode == 'gap':
                code = form.replace(GAP)
            if mode == 'line':
                code = form.blank
            if mode == 'reject' and self.trap and self.trap[0] == i:
                code = form.replace(self.trap[1])
            parts.append(f'# {i}. {form.prompt}\n{code}')
        return '\n\n'.join(parts) + '\n'


def read_sheets():
    result = []
    for path in sorted(HERE.glob('[0-9]*.txt')):
        group, *entries = path.read_text(encoding='utf8').strip().split('\n@@ ')
        assert len(entries) == 6, path.name
        for entry in entries:
            body, *bad = entry.strip().split('\n! ')
            header, *items = body.split('\n? ')
            title, keys = header.split(' | ')
            forms = []
            for item in items:
                desc, marked = item.rstrip().split('\n',1)
                prompt, note = desc.split(' | ')
                assert marked.count('«') == marked.count('»') == 1, marked
                f = Form(prompt, note, marked)
                assert f.answer and '\n' not in f.answer and f.answer == f.answer.strip(), f
                assert GAP not in f.code and f.blank.count(GAP) == 1 and f.replace(GAP).count(GAP) == 1
                assert max(map(len,f.code.splitlines())) <= 50, f
                forms.append(f)
            assert len(forms) == 5 and len(bad) <= 1, title
            trap = None
            if bad:
                index, wrong, why = bad[0].split(' | ')
                trap = (int(index), wrong, why)
                assert 1 <= trap[0] <= 5 and wrong != forms[trap[0]-1].answer
            result.append(Sheet(len(result)+1, group.strip(), title, keys.split(' · '), forms, trap))
    return result


def check(sheet, version):
    flags = ['nim', 'check', '--hints:off', '--warnings:off', '--colors:off', '--errorMax:1',
             '--skipUserCfg:on', '--skipParentCfg:on', '--threads:on', '--mm:orc']
    for f in sheet.forms:
        assert f.replace(GAP).replace(GAP, f.answer) == f.code
        assert f.blank.replace(GAP, f.full) == f.code
    with TemporaryDirectory(dir=ROOT / '.checks') as tmp:
        for mode in (['answer', 'reject'] if sheet.trap else ['answer']):
            source = sheet.source(mode)
            key = repr((version, flags, sheet.filename, mode, source))
            marker = ROOT / '.checks' / ('syntax-' + sha256(key.encode()).hexdigest())
            if marker.exists():
                continue
            (Path(tmp)/sheet.filename).write_text(source, encoding='utf8', newline='\n')
            res = subprocess.run([*flags, sheet.filename], cwd=tmp, capture_output=True,
                                 timeout=45, text=True, encoding='utf8', errors='replace')
            log = res.stderr + res.stdout
            if mode == 'answer' and res.returncode:
                return f'{sheet.filename} {sheet.title}: {log}'
            if mode == 'reject' and not (res.returncode == 1 and 'Error:' in log and sheet.filename in log):
                return f'{sheet.filename} expected rejection: {sheet.trap} {log}'
            marker.touch()


if __name__ == '__main__':
    version = subprocess.check_output(['nim','--version'], text=True)
    assert f'Version {VERSION} ' in version, version
    (ROOT/'.checks').mkdir(exist_ok=True)
    sheets = read_sheets()
    with ThreadPoolExecutor(max_workers=2) as pool:
        issues = [error for error in pool.map(lambda s: check(s,version),sheets) if error]
    if issues:
        raise SystemExit('\n'.join(issues))
    print(version.splitlines()[0], len(sheets), 'sheets,', len(sheets)*5, 'forms,', sum(bool(s.trap) for s in sheets), 'checked rejections')
