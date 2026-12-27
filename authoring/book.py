"""Single source for the listings, comparisons, exercises and test inputs."""
from dataclasses import dataclass
from json import dumps, loads
from pathlib import Path
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent
NAME = 'nim-v7'
VERSION = '2.4.2'

TASKS = {
    'Write and read Nim': [1, 2, 22, 15],
    'Model and share state': [3, 10, 21],
    'Process collections': [4, 5, 6, 20, 11],
    'Check incoming values': [7, 8, 9, 19, 23],
    'Reuse behavior': [12, 13, 14],
    'Work with the system': [16, 24, 17, 18],
    'Put the parts together': [25, 26, 27],
}


def change(code, old, new):
    lines = code.splitlines()
    i, = [i for i, line in enumerate(lines) if line.strip() == old]
    lines[i] = lines[i].replace(old, new)
    return '\n'.join(lines)


def files(code):
    # A module example starts with its imported file and ends with main.nim.
    parts = re.split(r'^-- (\w+\.nim)\n', code, flags=re.M)
    if len(parts) == 1:
        return {'main.nim': code + '\n'}
    assert parts[0] == '' and parts[-2] == 'main.nim'
    return {k: v.rstrip() + '\n' for k, v in zip(parts[1::2], parts[2::2])}


@dataclass
class Lesson:
    n: int
    chapter: int
    title: str
    terms: list
    related: int
    code: str
    output: str
    notes: list
    rule: str
    old: str
    new: str
    after: str
    why: str
    error: list
    session: dict

    def runs(self, kind):
        if not self.session or kind == 'rejected':
            return []
        s = self.session
        result = self.output if kind == 'examples' else self.after
        cases = [dict(args=s['args'], stdin=s['stdin'], stdout=result, stderr=s.get('stderr',''), status=0)]
        if kind == 'examples':
            cases.append(s['probe'])
        return cases

    def console_rows(self, kind, probe=False):
        run = self.runs(kind)[int(probe)]
        if kind == 'examples':
            yield 'Arguments', dumps(run['args'], ensure_ascii=False)
            yield 'stdin', dumps(run['stdin'], ensure_ascii=False)
        yield 'stdout', run['stdout'] or '(empty)'
        yield 'stderr', run['stderr'] or '(empty)'
        yield 'Exit', str(run['status'])

    def variants(self):
        yield 'examples', files(self.code), self.output, ''
        yield 'edits', files(change(self.code, self.old, self.new)), self.after, ''
        if self.error:
            good, bad, message, _ = self.error
            yield 'rejected', files(change(self.code, good, bad)), '', message


CHECKS = '''var failed = false
template checkCase(label: string; actual, expected: untyped) =
  block:
    let got = actual
    if got != expected:
      var shown: string
      shown.addQuoted(got)
      echo label, shown
      failed = true

'''


@dataclass
class Exercise:
    n: int
    title: str
    related: int
    contract: str
    header: str
    solution: str
    miss: str
    tests: list
    why: str
    trap: str
    helper: str
    hint: str

    def failures(self):
        for i, (call, expected, *wrong) in enumerate(self.tests, 1):
            if wrong:
                yield i, call, expected, wrong[0]

    def variants(self):
        checks = (self.helper + '\n\n' if self.helper else '') + CHECKS
        failures = []
        for i, (call, expected, *wrong) in enumerate(self.tests, 1):
            label = f'case {i}: {call}\n  expected {expected}\n  received '
            checks += f'checkCase({dumps(label, ensure_ascii=False)},\n          {call}, {expected})\n'
            if wrong:
                assert len(wrong) == 1 and wrong[0] != expected
                failures.append(label + wrong[0])
        checks += '\nif failed: quit(QuitFailure)\n'
        assert failures and len(self.tests) == 4
        for name, body, output in [('work', '  {.error: "Write the body".}', ''),
                                   ('answer', self.solution, ''),
                                   ('miss', self.miss, '\n'.join(failures))]:
            source = f'# {self.contract}\n{self.header}\n{body}\n\n{checks}'
            yield name, {name + '.nim': source}, output, 'Write the body' if name == 'work' else ''


def read_book():
    chapters, lessons, exercises = [], [], []
    sessions = loads((HERE / 'sessions.json').read_text(encoding='utf8'))
    for path in sorted(HERE.glob('[0-9]*.txt')):
        chunks = re.split('^# ', path.read_text(encoding='utf8'), flags=re.M)
        for chapter in chunks[1:]:
            name, *records = chapter.strip().split('\n@@ ')
            chapters.append(name)
            assert len(records) == 6, name
            for record in records:
                head, body = record.strip().split('\n', 1)
                title, terms, link = head.split(' | ')
                code, rest = body.split('\n== ')
                output, a, b, rule, edit, *error = rest.splitlines()
                notes = [line.split(' | ') for line in (a, b)]
                for snippet, text in notes:
                    assert snippet in code, (title, snippet)
                old, new, after, why = edit.split(' | ')
                problem = error[0].removeprefix('! ').split(' | ') if error else []
                assert len(problem) in (0, 4) and len(error) <= 1, title
                item = Lesson(len(lessons)+1, len(chapters), title, terms.split(', '),
                              int(link), code, output.replace('\\n', '\n'), notes, rule,
                              old, new, after.replace('\\n', '\n'), why, problem,
                              sessions.pop(str(len(lessons)+1), {}))
                list(item.variants())
                lessons.append(item)
    assert not sessions, sessions
    practice = HERE / 'practice.txt'
    if practice.exists():
        for record in re.split('^@@ ', practice.read_text(encoding='utf8'), flags=re.M)[1:]:
            head, contract, hint, body = record.strip().split('\n', 3)
            assert hint.startswith('Hint: '), head
            title, link = head.split(' | ')
            program, cases = body.split('\n==\n')
            header, solution, miss, *extra = program.split('\n--\n')
            *calls, why, trap = cases.splitlines()
            exercises.append(Exercise(len(exercises)+1, title, int(link), contract,
                                      header, solution, miss,
                                      [c.split(' | ') for c in calls], why, trap, ''.join(extra), hint[6:]))
    return chapters, lessons, exercises


def decisions(lessons):
    rows = []
    for line in (HERE / 'choose.txt').read_text(encoding='utf8').splitlines():
        if not line:
            continue
        title, a, b = line.split(' | ')
        pair = []
        for option in (a, b):
            n, text = option.split(' ', 1)
            assert 1 <= int(n) <= len(lessons)
            pair.append((int(n), text))
        rows.append((title, pair))
    assert len(rows)*2 == len(lessons)
    return [rows[i:i+3] for i in range(0, len(rows), 3)]
