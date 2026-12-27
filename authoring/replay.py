"""Run original, boundary and edited invocations in an extracted Nim example kit."""
from pathlib import Path
from tempfile import TemporaryDirectory
import argparse
import json
import os
import subprocess


def check_runs(exe, cwd, cases):
    for i, case in enumerate(cases, 1):
        result = subprocess.run([str(exe), *case['args']], cwd=cwd, input=case['stdin'],
                                capture_output=True, text=True, encoding='utf8', timeout=15)
        for key, got in [('status', result.returncode), ('stdout', result.stdout), ('stderr', result.stderr)]:
            want = case[key]
            if key != 'status' and want:
                want += '\n'
            if got != want:
                raise ValueError(f'run {i}, {key}: expected {want!r}, received {got!r}')


def main():
    root = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(description=__doc__)
    available = sorted(int(p.parent.name) for p in root.glob('examples/*/cases.json'))
    parser.add_argument('number', type=int, choices=available, help='example number')
    number = parser.parse_args().number
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        for kind in ['examples', 'edits']:
            src = root / kind / f'{number:03}'
            cases = json.loads((src/'cases.json').read_text(encoding='utf8'))
            exe = folder / (kind + ('.exe' if os.name == 'nt' else ''))
            subprocess.run(['nim', 'c', '--hints:off', f'--nimcache:{folder / kind}',
                            f'-o:{exe}', 'main.nim'], cwd=src, check=True)
            try:
                check_runs(exe, folder, cases)
            except ValueError as error:
                raise SystemExit(f'{kind}/{number}: {error}') from error
            print(f'{kind}/{number}: {len(cases)} passed')


if __name__ == '__main__':
    main()
