"""Build and execute each program separately, including every single-line edit."""
from concurrent.futures import ThreadPoolExecutor
from hashlib import sha256
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import shutil
import subprocess
import threading
from book import ROOT, VERSION, read_book
from replay import check_runs

CACHE = ROOT / '.checks'
FLAGS = ['--hints:off', '--colors:off', '--parallelBuild:1', '--mm:orc',
         '--threads:on', '--skipUserCfg:on', '--skipParentCfg:on']


def run(args, cwd):
    return subprocess.run(args, cwd=cwd, capture_output=True, text=True, encoding='utf8',
                          errors='replace', timeout=90, stdin=subprocess.DEVNULL)


def check(job):
    version, label, sources, output, rejection, sessions = job
    fingerprint = repr((version, FLAGS, label, sources, output, rejection))
    if sessions:
        fingerprint += repr(sessions)
    marker = CACHE / sha256(fingerprint.encode()).hexdigest()
    if marker.exists():
        return True
    cache = CACHE / threading.current_thread().name
    cache.mkdir(exist_ok=True)
    with TemporaryDirectory(dir=CACHE) as tmp:
        folder = Path(tmp)
        for name, code in sources.items():
            (cache / name).write_text(code, encoding='utf8', newline='\n')
        exe = folder / ('run.exe' if os.name == 'nt' else 'run')
        main = 'main.nim' if 'main.nim' in sources else next(iter(sources))
        cmd = ['nim', 'c', *FLAGS, f'--nimcache:{cache / "objects"}', f'-o:{exe}', main]
        build = run(cmd, cache)
        for name in sources:
            (cache / name).unlink()
        if rejection:
            if build.returncode == 0 or rejection.lower() not in build.stderr.lower():
                print(f'{label}: expected rejection {rejection!r}\n{build.stderr}', flush=True)
                return False
        elif build.returncode:
            print(f'{label}: compile failed\n{build.stderr}', flush=True)
            return False
        elif sessions:
            try:
                check_runs(exe, tmp, sessions)
            except ValueError as error:
                print(f'{label}: {error}', flush=True)
                return False
        else:
            result = run([str(exe)], tmp)
            status = 1 if label.startswith('miss/') else 0
            if result.returncode != status or result.stderr or result.stdout != (output + '\n' if output else ''):
                print(f'{label}: expected {status}, {output!r}; got {result.returncode}, {result.stdout!r}\n{result.stderr}', flush=True)
                return False
    marker.touch()
    return True


def verify():
    version = run(['nim', '--version'], ROOT).stdout
    if f'Version {VERSION} ' not in version:
        raise SystemExit(f'Expected Nim {VERSION}, found {version}')
    CACHE.mkdir(exist_ok=True)
    compiler = (version, shutil.which('nim'), run(['gcc', '--version'], ROOT).stdout)
    _, lessons, exercises = read_book()
    jobs = [(compiler, f'{kind}/{item.n:03}', sources, output, rejection,
             item.runs(kind) if kind in ('examples', 'edits') else [])
            for item in lessons + exercises for kind, sources, output, rejection in item.variants()]
    print(version.splitlines()[0], '·', len(jobs), 'checks', flush=True)
    with ThreadPoolExecutor(max_workers=int(os.environ.get('NIM_JOBS', 2)), thread_name_prefix='verify') as pool:
        ok = 0
        for i, passed in enumerate(pool.map(check, jobs), 1):
            ok += passed
            if i % 30 == 0:
                print(f'{i} checked, {ok} passed', flush=True)
    print(f'{ok}/{len(jobs)} passed; {sum(len(job[-1]) for job in jobs)} command-line invocations in suite')
    if ok != len(jobs):
        raise SystemExit(1)


if __name__ == '__main__':
    verify()
