"""Whole constructs with separate model solutions and executable probes."""
from dataclasses import dataclass
from forms import HERE


@dataclass(frozen=True)
class Block:
    number: int
    sheet: int
    title: str
    prompt: str
    code: str
    tests: str
    note: str

    @property
    def name(self):
        return f'b{self.number:02}'

    @property
    def lines(self):
        return self.code.splitlines()

    @property
    def indent(self):
        return ', '.join(str(len(line)-len(line.lstrip())) for line in self.lines)

    @property
    def label(self):
        return f'{self.number:02} · {self.title}'

    def source(self, answer):
        body = self.code if answer else '{.error: "Replace this line with your block".}'
        return f'# {self.label}\n# {self.prompt}\n# {len(self.lines)} lines\n{body}\n\n{self.tests}\n'

    def card(self):
        return dict(mode='block',id=f'block:{self.number:02}',sheet=self.sheet,
                    question=f'{self.label} · {len(self.lines)} lines, two spaces per level\n{self.prompt}',
                    key=self.code, note=self.note+'\nCheck: '+self.tests, context='Leading spaces: '+self.indent)


def blocks():
    items = []
    for i,entry in enumerate((HERE/'blocks.txt').read_text(encoding='utf8').strip().split('\n\n'),1):
        header,detail,prompt,rest = entry.split('\n',3)
        assert detail.startswith('> ') and detail.count('`') % 2 == 0, header
        sheet,title = header.removeprefix('@@ ').split(' | ')
        code,tests = rest.split('\n==\n')
        assert 'doAssert ' in tests and '\t' not in code and len(code.splitlines())>1, title
        assert all(line.rstrip()==line and len(line)<=50 for line in rest.splitlines()), title
        items.append(Block(i,int(sheet),title,prompt,code,tests,detail[2:]))
    return items


def kit(items):
    for b in items:
        for mode in ('answer','work'):
            yield f'blocks/{mode}/{b.name}.nim', b.source(mode=='answer')
    yield 'blocks/run.nim', '{.warning[UnusedImport]: off.}\n' + ''.join(f'import answer/{b.name}\n' for b in items)
