#!/usr/bin/env python3
"""scan.py — the size scan of pass 592: for every case directory (a dut.sv),
golden v1.94 (the cache for a tests/probe case when it holds one, else
Surelog run here, never stored) against one or more binaries of ours.
Prints, per case, the verdict of each binary (uhdm-cmp + strict comparator)
and every constant whose (value, size) differs at one (listing, parent kind,
span) between golden and any binary (sizes.py).  Fenced tests are dropped
before anything runs.  Direction: golden first.

    scan.py --workdir <dir> --bin pristine=<binary> --bin new=<binary>[,VAR=1...]
            [--jobs 2] <case dir>... | -   (- reads case dirs from stdin)
"""
import argparse
import hashlib
import glob
import os
import shutil
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(HERE)))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
sys.path.insert(0, HERE)
import check_probe as cp  # noqa: E402
import verify_golden as vg  # noqa: E402
from fence import fenced  # noqa: E402
import sizes  # noqa: E402

DUMP = os.path.join(os.path.dirname(vg.UHDM_CMP), 'uhdm-dump')
STRICT = os.path.join(ROOT, 'build', 'uhdm-strictcmp')


def golden(case, w):
    rel = os.path.relpath(case, cp.ROOT)
    if not rel.startswith('..'):
        hit = vg.cache_load(cp.cache_dir(rel))
        if hit and hit[1]:
            return hit[1]
    g = os.path.join(w, 'gold')
    shutil.rmtree(g, ignore_errors=True)
    os.makedirs(g)
    subprocess.run([vg.SURELOG] + cp.SL_ARGS + ['-o', g], cwd=case, capture_output=True, timeout=300)
    got = glob.glob(os.path.join(g, '**', '*.uhdm'), recursive=True)
    return got[0] if got else None


def dump(u, out):
    with open(out, 'w') as f:
        subprocess.run([DUMP, u], stdout=f, stderr=subprocess.DEVNULL, timeout=300)
    return out


def verdict(g, o):
    if not os.path.isfile(o) or os.path.getsize(o) == 0:
        return 'SLANG_FAIL'
    c = subprocess.run([vg.UHDM_CMP, g, o], capture_output=True, timeout=300)
    if c.returncode != 0:
        return 'CMP_NE'
    s = subprocess.run([STRICT, g, o], capture_output=True, text=True, timeout=300)
    return 'EQUAL' if 'STRICT_EQUAL' in s.stdout else 'STRICT_NE'


def one(case, bins, wd):
    w = os.path.join(wd, case.strip('/').replace('/', '__')[-150:])
    os.makedirs(w, exist_ok=True)
    g = golden(case, w)
    if not g:
        return case, ['NO_GOLDEN'], []
    dumps = [dump(g, os.path.join(w, 'g.dump'))]
    verds = []
    for tag, b, env in bins:
        o = os.path.join(w, tag + '.uhdm')
        if os.path.exists(o):
            os.unlink(o)
        subprocess.run([b] + cp.SU_ARGS + ['-o', o], cwd=case, env=dict(os.environ, **env),
                       capture_output=True, timeout=300)
        md = hashlib.md5(open(o, 'rb').read()).hexdigest()[:10] if os.path.exists(o) else '-'
        verds.append(tag + '=' + verdict(g, o) + '@' + md)
        dumps.append(dump(o, os.path.join(w, tag + '.dump')) if os.path.exists(o) else None)
    ds = [sizes.consts(d) if d else {} for d in dumps]
    keys = sorted(set().union(*[set(d) for d in ds]))
    rows = []
    for k in keys:
        vs = [d.get(k, {}) for d in ds]
        if all(v == vs[0] for v in vs[1:]):
            continue
        rows.append(' '.join(k) + ' | ' + ' || '.join(
            ','.join(f'{a}/{s}' + (f'x{n}' if n > 1 else '') for (a, s), n in sorted(v.items())) or '-'
            for v in vs))
    shutil.rmtree(w, ignore_errors=True)
    return case, verds, rows


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workdir', required=True)
    ap.add_argument('--jobs', type=int, default=2)
    ap.add_argument('--bin', action='append', required=True)
    ap.add_argument('cases', nargs='+')
    a = ap.parse_args()
    bins = []
    for spec in a.bin:
        tag, rest = spec.split('=', 1)
        parts = rest.split(',')
        bins.append((tag, parts[0], dict(p.split('=', 1) for p in parts[1:])))
    cases = [l.strip() for l in sys.stdin] if a.cases == ['-'] else a.cases
    cases = [os.path.abspath(c[:-7] if c.endswith('/dut.sv') else c) for c in cases if c and not fenced(c)]
    os.makedirs(a.workdir, exist_ok=True)
    with ThreadPoolExecutor(a.jobs) as ex:
        for case, verds, rows in ex.map(lambda c: one(c, bins, a.workdir), cases):
            print('##', os.path.relpath(case, ROOT), ' '.join(verds), flush=True)
            for r in rows:
                print('   ', r, flush=True)


if __name__ == '__main__':
    main()
