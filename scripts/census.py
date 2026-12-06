#!/usr/bin/env python3
"""First-divergence census of a sweep: which difference stands first in every
row of the Surelog suite and of uhdm2rtlil that is not equal, tallied into
heads and ranked by rows (converge-group skill, step 1).

For every CMP_NOTEQUAL row uhdm-cmp compares golden against ours and the head
is reduced to (golden kind, our kind, first field one block has and the other
lacks, which side has it). For every STRICT_NOTEQUAL row the head is the first
differing field of the csv's strict column. One head across many rows is one
law; a head with one test is one face.

    census.py SWEEP_DIR [--out FILE.md] [--exclude FILE] [--jobs N]

SWEEP_DIR is the --workdir of a tests/sweep.sh run (its surelog.csv,
uhdm2rtlil.csv and row directories). --exclude names a file of test names to
leave out (rows a pass in flight already claims). Fenced tests are left out
by scripts/fence.py and never printed. uhdm-cmp resolves as in verify_golden.py.
"""
import argparse
import collections
import csv
import glob
import os
import re
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import verify_golden as vg  # noqa: E402
from fence import fenced  # noqa: E402


def kind_of(block):
    return next((l.split(':')[0].strip() for l in block if re.match(r'\s*\w+: ', l)), '?')


def cmp_head(golden, ours):
    out = subprocess.run([vg.UHDM_CMP, golden, ours], capture_output=True, text=True, timeout=1200)
    txt = out.stdout + out.stderr
    if out.returncode == 0:
        return ('EQUAL', '', '', '')
    m = re.search(r'LHS:\n(.*?)\nRHS:[ \t]*(.*)', txt, re.S)
    if not m:
        return ('?', '?', txt[:60].replace('\n', ' '), '')
    lhs, rhs = m.group(1).split('\n'), m.group(2).split('\n')
    kl = kind_of(lhs)
    if rhs and rhs[0].startswith('<null>'):
        par = next((lhs[i + 1].strip()[2:].split(':')[0] for i, l in enumerate(lhs[:-1])
                    if l.strip() == '|vpiParent:'), '?')
        return (kl, '<null>', 'under ' + par, 'golden-only')
    kr = kind_of(rhs)
    # Ids and directories are not differences: the cache serves a golden that
    # another checkout built, so the same source stands under two paths.
    norm = lambda s: re.sub(r'((?:file|vpiDefFile|vpiFile):)\S*/', r'\1',  # noqa: E731
                            re.sub(r', id:\d+', '', s))
    ls, rs = [norm(x) for x in lhs[:4000]], [norm(x) for x in rhs[:4000]]
    sl, sr = set(ls), set(rs)
    only_l = [x for x in ls if x not in sr and x.strip().startswith('|')]
    only_r = [x for x in rs if x not in sl and x.strip().startswith('|')]
    if only_l:
        return (kl, kr, only_l[0].strip().split(':')[0], 'golden-only')
    if only_r:
        return (kl, kr, only_r[0].strip().split(':')[0], 'ours-only')
    return (kl, kr, 'struct/order', '')


def golden_of(rowdir):
    built = glob.glob(rowdir + '/slpp_*/**/*.uhdm', recursive=True)
    if built:
        return built[0]
    cmds = os.path.join(rowdir, 'cmds.txt')
    m = re.search(r'golden cache hit (\S+)\)', open(cmds).read()) if os.path.exists(cmds) else None
    return m.group(1) + '/golden.uhdm' if m else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('sweep')
    ap.add_argument('--out', default=None)
    ap.add_argument('--exclude', default=None)
    ap.add_argument('--jobs', type=int, default=vg.default_jobs())
    a = ap.parse_args()
    excl = set(open(a.exclude).read().split()) if a.exclude else set()
    jobs = []
    for stage in ('surelog', 'uhdm2rtlil'):
        path = os.path.join(a.sweep, stage + '.csv')
        if not os.path.exists(path):
            continue
        for r in csv.DictReader(open(path)):
            if r['status'] not in ('CMP_NOTEQUAL', 'STRICT_NOTEQUAL'):
                continue
            if fenced(r['name']) or r['name'] in excl:
                continue
            if r['status'] == 'STRICT_NOTEQUAL':
                field = re.sub(r'\(.*', '', r['strict'].replace('differ:', ''))
                jobs.append((stage, r['status'], r['name'], r['mode'], None, None, field))
                continue
            ds = [d for d in glob.glob(f"{a.sweep}/{stage}/{r['mode']}/{glob.escape(r['name'])}-*")
                  if re.fullmatch(re.escape(r['name']) + r'-[0-9a-f]+', os.path.basename(d))]
            g = golden_of(ds[0]) if ds else None
            o = os.path.join(ds[0], 'slang.uhdm') if ds else None
            if g and os.path.exists(g) and os.path.exists(o):
                jobs.append((stage, r['status'], r['name'], r['mode'], g, o, ''))

    def run(j):
        if j[1] == 'STRICT_NOTEQUAL':
            return ('-', '-', j[6], 'strict')
        try:
            return cmp_head(j[4], j[5])
        except Exception as e:  # a timeout or a crashed comparator is a head of its own
            return ('ERR', '', str(e)[:40], '')
    with ThreadPoolExecutor(a.jobs) as ex:
        heads = list(ex.map(run, jobs))
    rows = [j[:4] + h for j, h in zip(jobs, heads)]
    grp = collections.defaultdict(list)
    for r in rows:
        grp[r[4:8]].append(r)
    ab = {'surelog': 's', 'uhdm2rtlil': 'u'}
    md = [f'rows: {len(rows)} ({dict(collections.Counter(r[1] for r in rows))}); heads: {len(grp)}', '',
          '| rank | golden kind | our kind | first differing field | side | rows | tests | surelog / uhdm2rtlil | rows (stage:test/mode) |',
          '|---|---|---|---|---|---|---|---|---|']
    for i, (k, rs) in enumerate(sorted(grp.items(), key=lambda kv: (-len(kv[1]), kv[0])), 1):
        rs.sort(key=lambda r: (r[2].lower(), r[3]))
        tests = len(set((r[0], r[2]) for r in rs))
        sure = sum(r[0] == 'surelog' for r in rs)
        field = k[2].replace('|', '\\|')
        md.append(f'| {i} | {k[0]} | {k[1]} | `{field}` | {k[3]} | {len(rs)} | {tests} | {sure} / {len(rs) - sure} | ' +
                  ', '.join(f'{ab[r[0]]}:{r[2]}/{r[3][0]}' for r in rs) + ' |')
    text = '\n'.join(md) + '\n'
    if a.out:
        open(a.out, 'w').write(text)
        print(f'census: {len(rows)} rows, {len(grp)} heads -> {a.out}')
    else:
        sys.stdout.write(text)


if __name__ == '__main__':
    main()
