"""Pairs of legal Nim spellings that differ at one site and produce different values."""
from dataclasses import dataclass
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from textwrap import indent
from forms import HERE, GAP


@dataclass(frozen=True)
class Pair:
    number: int
    sheet: int
    title: str
    prompt: str
    imports: str
    pattern: str
    choices: tuple[str, str]
    values: tuple[str, str]
    reason: str

    @property
    def name(self):
        return f'p{self.number:02}'

    def variant(self, i, marker=None):
        code = self.pattern.replace('«'+'¦'.join(self.choices)+'»', self.choices[i] if marker is None else marker)
        before, expr = code.split('=> ')
        return before.rstrip(), expr

    def listing(self, i, hide=True, marker=None):
        before, expr = self.variant(i, marker)
        assertion = f'doAssert ({expr}) == ({GAP if hide else self.values[i]})'
        return '\n'.join(filter(None, (before, assertion)))

    def exercise(self, i, spell):
        return self.listing(i,False,GAP) if spell else self.listing(i)

    def source(self, hide, spell=False):
        parts = [f'# {self.number:02} / {self.title}']
        if spell:
            parts.append('# '+self.prompt)
        if self.imports:
            parts.append(self.imports)
        for i in range(2):
            body = self.exercise(i,spell) if hide else self.listing(i,False)
            parts.append(f'block:  # {"AB"[i]}\n'+indent(body,'  '))
        return '\n\n'.join(parts)+'\n'

    def card(self, i, spell=False):
        label = 'AB'[i]
        mode,keys = ('spell',self.choices) if spell else ('pair',self.values)
        prompt = self.prompt if spell else 'Fill the right-hand side.'
        question = '\n'.join(filter(None, (f'{self.title} / {label} · {prompt}',
                                          self.imports, self.exercise(i,spell))))
        return dict(id=f'{mode}:{self.number:02}.{label}', sheet=self.sheet, mode=mode,
                    question=question, key=keys[i], opposite=keys[1-i],
                    note=f'A: {self.choices[0]} gives {self.values[0]}\nB: {self.choices[1]} gives {self.values[1]}\n{self.reason}',
                    context='Compare with the other version:\n'+self.exercise(1-i,spell))


def read_pairs():
    pairs = []
    for n, raw in enumerate((HERE/'pairs.txt').read_text(encoding='utf8').strip().split('\n\n'),1):
        header, prompt, body = raw.split('\n',2)
        assert prompt.startswith('? '), header
        sheet,title = header.removeprefix('@@ ').split(' | ')
        program, result, reason = body.rsplit('\n',2)
        imports = ''
        if program.startswith('import '):
            imports,program = program.split('\n',1)
        assert result.startswith('== ') and program.count('=> ') == 1, title
        assert program.count('«') == program.count('¦') == program.count('»') == 1, title
        a,b = program.split('«')[1].split('»')[0].split('¦')
        x,y = result[3:].split(' | ')
        assert a!=b and x!=y and reason.count('`')%2==0, title
        pair = Pair(n,int(sheet),title,prompt[2:],imports,program,(a,b),(x,y),reason)
        for i in range(2):
            assert max(map(len,pair.listing(i,False).splitlines())) <= 52, title
            assert pair.listing(i).replace(GAP,pair.values[i]) == pair.listing(i,False)
            assert pair.exercise(i,True).replace(GAP,pair.choices[i]) == pair.listing(i,False)
        pairs.append(pair)
    return pairs


def kit(items):
    for item in items:
        yield f'pairs/work/{item.name}.nim',item.source(True)
        yield f'pairs/spell/{item.name}.nim',item.source(True,True)
        yield f'pairs/answer/{item.name}.nim',item.source(False)
    yield 'pairs/run.nim','{.warning[UnusedImport]: off.}\n'+''.join(
        f'import answer/{p.name}\n' for p in items)


def verify(items, flags, cache):
    with TemporaryDirectory(dir=cache) as tmp:
        for name,text in kit(items):
            path = Path(tmp)/name
            path.parent.mkdir(parents=True,exist_ok=True)
            path.write_text(text,encoding='utf8',newline='\n')
        subprocess.run(['nim','c','-r',*flags,f'--nimcache:{cache / "pair-cache"}','pairs/run.nim'],
                       cwd=tmp,check=True,timeout=240)
    print(len(items)*2,'paired assertions passed')
