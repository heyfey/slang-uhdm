#!/usr/bin/env python3
"""On/off byte scan: run SLANG_UHDM twice per row (env OFFVAR=1 and without),
over the probe set and the surelog / uhdm2rtlil suites in both modes; print
name,mode,SAME|DIFF|REJECT. No golden is read. Fenced and deferred rows skipped.
usage: scan.py <repo> <workroot> <out.csv> <jobs> [OFFVAR]"""
import concurrent.futures, hashlib, os, subprocess, sys
REPO, WR, OUT, JOBS = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4])
OFFVAR = sys.argv[5] if len(sys.argv) > 5 else 'R11U572_OFF'
sys.path.insert(0, os.path.join(REPO, 'scripts'))
import verify_golden as vg  # noqa
import check_probe as cpb  # noqa
from fence import fenced  # noqa
BIN = vg.SLANG_UHDM

def md5(p):
    with open(p, 'rb') as f:
        return hashlib.md5(f.read()).hexdigest()

def run2(tag, cwd, args):
    w = os.path.join(WR, tag)
    os.makedirs(w, exist_ok=True)
    res = []
    for k, env in (('on', dict(os.environ)), ('off', dict(os.environ, **{OFFVAR: '1'}))):
        o = os.path.join(w, k + '.uhdm')
        if os.path.exists(o):
            os.unlink(o)
        try:
            subprocess.run([BIN] + args + ['-o', o], cwd=cwd, env=env, capture_output=True, timeout=600)
        except subprocess.TimeoutExpired:
            return 'TIMEOUT'
        res.append(md5(o) if os.path.isfile(o) and os.path.getsize(o) else None)
    if res[0] is None and res[1] is None:
        st = 'REJECT'
    elif res[0] == res[1]:
        st = 'SAME'
    else:
        st = 'DIFF'
    if st == 'SAME':
        for k in ('on', 'off'):
            try: os.unlink(os.path.join(w, k + '.uhdm'))
            except FileNotFoundError: pass
    return st

jobs = []
for rel in cpb.cases(None):
    if fenced(rel):
        continue
    jobs.append(('probe', rel, 'probe', os.path.join(cpb.ROOT, rel), cpb.SU_ARGS))
for corpus, disc in (('surelog', vg.discover_surelog), ('uhdm2rtlil', vg.discover_uhdm2rtlil)):
    for name, (d, parts) in disc(None).items():
        if fenced(name) or fenced(d) or name in vg.DEFERRED_TESTS:
            continue
        sources, _ = vg.split_sources(parts)
        loc, sl_only = vg.location_args(parts)
        su_mode = ['--sverilog'] if '-sverilog' in sl_only else []
        su = su_mode + [vg.LOCATION_RENAME.get(a, a) for a in loc] + list(sources) + ['--single-unit']
        tagb = corpus + '/' + name + '-' + hashlib.sha1(d.encode()).hexdigest()[:8]
        jobs.append((corpus, name, 'default', d, su))
        su_args, blocking, nodb, nobuiltin = vg.translate(parts)
        if not blocking and not nodb:
            if nobuiltin:
                su_args.append('--nobuiltin')
            jobs.append((corpus, name, 'testflags', d, su_args))

import re
FLT=os.environ.get('SCANFILTER')
if FLT:
    jobs=[j for j in jobs if re.search(FLT, j[1])]

def one(j):
    corpus, name, mode, d, args = j
    tag = corpus + '/' + mode + '/' + name.replace('/', '__') + '-' + hashlib.sha1(d.encode()).hexdigest()[:8]
    return corpus, name, mode, run2(tag, d, args)

print(f'{len(jobs)} runs; binary {BIN}', flush=True)
rows = []
with concurrent.futures.ThreadPoolExecutor(max_workers=JOBS) as pool:
    for i, r in enumerate(pool.map(one, jobs), 1):
        rows.append(r)
        if i % 500 == 0:
            print(f'  {i}/{len(jobs)}', flush=True)
with open(OUT, 'w') as f:
    for r in rows:
        f.write(','.join(r) + '\n')
print('done', flush=True)
