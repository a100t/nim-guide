"""Nim 2.4.2 syntax sheets: one compilable module and five marked forms per sheet."""
from concurrent.futures import ThreadPoolExecutor
from dataclasses import dataclass
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import re
import os
import shutil
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
EDITION = 'nim-v24'
VERSION = '2.4.2'
GAP = '___'


@dataclass
class Form:
    prompt: str
    note: str
    marked: str
    expression: str = ''
    expected: str = ''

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

    @property
    def cue(self):
        # Retain identifiers and literals outside the tested span, never its punctuation.
        start = self.line.index('«') - (len(self.line) - len(self.line.lstrip()))
        end = start + len(self.answer)
        tokens = re.finditer(r'''"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])'|\w+''', self.full)
        return ' · '.join(m[0] for m in tokens if m.end() <= start or m.start() >= end)

    def assertion(self, hide=False):
        return f'doAssert ({self.expression}) == ({GAP if hide else self.expected})'


@dataclass
class Sheet:
    n: int
    group: str
    title: str
    keys: list
    forms: list
    trap: tuple | None
    imports: str = ''

    @property
    def filename(self):
        return f's{self.n:02}.nim'

    def source(self, mode='answer'):
        parts = [f'# {self.n:02} / {self.title}']
        if self.imports:
            parts.append(self.imports)
        for i, form in enumerate(self.forms, 1):
            code = form.code
            cue = ''
            if mode == 'gap':
                code = form.replace(GAP)
            if mode == 'line':
                code = form.blank
                if form.cue:
                    cue = f'\n# Given: {form.cue}'
            if mode == 'reject' and self.trap and self.trap[0] == i:
                code = form.replace(self.trap[1])
            if form.expected:
                code += '\n' + form.assertion(mode == 'result')
            parts.append(f'# {i}. {form.prompt}{cue}\n{code}')
        return '\n\n'.join(parts) + '\n'


def read_sheets():
    result = []
    for path in sorted(HERE.glob('[0-9]*.txt')):
        group, *entries = path.read_text(encoding='utf8').strip().split('\n@@ ')
        assert len(entries) == 6, path.name
        for entry in entries:
            body, *bad = entry.strip().split('\n! ')
            header, *items = body.split('\n? ')
            header, _, imports = header.partition('\n> ')
            title, keys = header.split(' | ')
            assert not imports or imports.startswith('import std/'), title
            forms = []
            for item in items:
                desc, marked = item.rstrip().split('\n',1)
                prompt, note = desc.split(' | ')
                assert note.count('`') % 2 == 0, (title,note)
                assert marked.count('«') == marked.count('»') == 1, marked
                marked, _, check = marked.partition('\n= ')
                assert bool(check) == bool(imports), (title, prompt)
                f = Form(prompt, note, marked, *check.split(' | ')) if check else Form(prompt,note,marked)
                assert not check or (f.expression and f.expected and GAP not in check), check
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
            result.append(Sheet(len(result)+1, group.strip(), title, keys.split(' · '), forms, trap, imports))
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


def runner(sheets):
    return '{.warning[UnusedImport]: off.}\n' + ''.join(f'import answer/{s.filename[:-4]}\n' for s in sheets if s.imports)


def probe_sheets(sheets):
    # Only opt in sheets whose module-level statements are deterministic and safe to run.
    return [s for s in sheets if 85 <= s.n <= 96 or 109 <= s.n <= 120]


def probes(sheets):
    return '{.warning[UnusedImport]: off.}\n' + ''.join(f'import answer/{s.filename[:-4]}\n' for s in probe_sheets(sheets))


def check_results(sheets):
    library = [s for s in sheets if s.imports]
    if not library:
        return
    with TemporaryDirectory(dir=ROOT/'.checks') as tmp:
        folder = Path(tmp)
        (folder/'answer').mkdir()
        for s in library + probe_sheets(sheets):
            (folder/'answer'/s.filename).write_text(s.source(), encoding='utf8', newline='\n')
        (folder/'library.nim').write_text(runner(library)+probes(sheets), encoding='utf8', newline='\n')
        flags = ['--colors:off','--hints:off','--warnings:off','--skipUserCfg:on','--skipParentCfg:on',
                 '--mm:orc','--threads:on','--parallelBuild:1',f'--nimcache:{ROOT / ".checks" / "lib-cache"}']
        if os.name == 'nt' and shutil.which('gcc'):
            flags.append(f'--gcc.path:{Path(shutil.which("gcc")).parent}')
        subprocess.run(['nim','c','-r',*flags,'library.nim'], cwd=folder, check=True, timeout=240)
    print(sum(len(s.forms) for s in library), 'library assertions passed;',len(probe_sheets(sheets)),'syntax sheets executed')
    import pairs
    pairs.verify(pairs.read_pairs(),[f for f in flags if not f.startswith('--nimcache:')],ROOT/'.checks')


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
    check_results(sheets)
