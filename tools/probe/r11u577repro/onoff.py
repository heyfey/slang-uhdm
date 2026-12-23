#!/usr/bin/env python3
"""onoff.py — where a pass-577 law fires: run slang-uhdm (never Surelog) on
every row of the surelog and uhdm2rtlil corpora (default and testflags modes,
the harness's own argument translation) and on every probe case, once with
the binary as is and once with R11U577_OFF set, and print the rows whose
databases differ; for each such row, run once more per law switch and name the
laws whose switch alone gives different bytes (the database of the law-on run
of a differing row is kept as <workdir>/<hash>/on.uhdm, with key.txt).  With
--pristine <binary> (the base's build) every row also runs that binary, and a
row whose switched-off bytes differ from it is printed OFFDIFF (the switch-off
identity).  Fenced tests are dropped before anything runs.

    SLANG_UHDM=<frozen binary> onoff.py --workdir <dir> [--jobs N] [--pristine <binary>]
        [--corpus surelog,uhdm2rtlil,probe]
"""
import argparse
import hashlib
import os
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
sys.path.insert(0, os.path.join(ROOT, 'scripts'))
import verify_golden as vg  # noqa: E402
from fence import fenced  # noqa: E402
import check_probe as cp  # noqa: E402


def md5(path):
    if not os.path.exists(path):
        return 'NONE'
    with open(path, 'rb') as f:
        return hashlib.md5(f.read()).hexdigest()


def jobs_of(corpora):
    out = []
    if 'surelog' in corpora or 'uhdm2rtlil' in corpora:
        disc = []
        if 'surelog' in corpora:
            disc += [('surelog', n, d, p) for n, (d, p) in vg.discover_surelog(None).items()]
        if 'uhdm2rtlil' in corpora:
            disc += [('uhdm2rtlil', n, d, p) for n, (d, p) in vg.discover_uhdm2rtlil(None).items()]
        for corpus, name, dirpath, parts in disc:
            if fenced(name) or fenced(dirpath) or name in vg.DEFERRED_TESTS:
                continue
            sources, _ = vg.split_sources(parts)
            loc, sl_only = vg.location_args(parts)
            su_mode = ['--sverilog'] if '-sverilog' in sl_only else []
            su = su_mode + [vg.LOCATION_RENAME.get(a, a) for a in loc] + list(sources) + ['--single-unit']
            out.append((f'{corpus}/default/{name}', dirpath, su))
            su_args, blocking, nodb, nobuiltin = vg.translate(parts)
            if not blocking and not nodb:
                if nobuiltin:
                    su_args.append('--nobuiltin')
                out.append((f'{corpus}/testflags/{name}', dirpath, su_args))
    if 'probe' in corpora:
        for rel in cp.cases(None):
            if fenced(rel):
                continue
            out.append((f'probe/{rel}', os.path.join(cp.ROOT, rel), list(cp.SU_ARGS)))
    return out


SWITCHES = ['R11U577_TPRELAYREFS_OFF', 'R11U577_VSTRAILSEL_OFF',
            'R11U577_CASTORPHANOPS_OFF', 'R11U577_IPSWIDTHBARE_OFF', 'R11U577_SYSCALLCA_OFF',
            'R11U577_LVMIDSELTRAIL_OFF', 'R11V577_IPSOPBASE_OFF',
            'R11V577_TPRELAYINST_OFF']


def run(job, binary, workdir, timeout, a_off, pristine=None):
    key, cwd, args = job
    w = os.path.join(workdir, hashlib.sha1(key.encode()).hexdigest()[:16])
    os.makedirs(w, exist_ok=True)
    res = {}

    def one(tag, env, b=binary):
        o = os.path.join(w, tag + '.uhdm')
        if os.path.exists(o):
            os.unlink(o)
        subprocess.run([b] + args + ['-o', o], cwd=cwd, env=env, capture_output=True,
                       timeout=timeout)
        res[tag] = md5(o)
    try:
        one('on', dict(os.environ))
        one('off', dict(os.environ, **{v: "1" for v in a_off.split(',')}))
        if pristine:
            one('pristine', dict(os.environ), pristine)
        if res['on'] != res['off']:
            for sw in SWITCHES:
                one(sw, dict(os.environ, **{sw: "1"}))
    except subprocess.TimeoutExpired:
        return key, 'TIMEOUT', ''
    for f in os.listdir(w):
        if f.endswith('.uhdm') and not (f == 'on.uhdm' and res['on'] != res['off']):
            os.unlink(os.path.join(w, f))
    offdiff = bool(pristine) and res['off'] != res['pristine']
    if res['on'] == res['off']:
        os.rmdir(w) if not os.listdir(w) else None
        return key, 'OFFDIFF' if offdiff else 'same', ''
    with open(os.path.join(w, 'key.txt'), 'w') as f:
        f.write(key + '\n')
    fired = [sw for sw in SWITCHES if res.get(sw) != res['on']]
    return key, 'DIFF', ' '.join(fired) + (' OFFDIFF' if offdiff else '')


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workdir', required=True)
    ap.add_argument('--jobs', type=int, default=2)
    ap.add_argument('--timeout', type=int, default=600)
    ap.add_argument('--corpus', default='surelog,uhdm2rtlil,probe')
    ap.add_argument('--off', default='R11U577_OFF', help='the switches set for the off run (comma-separated)')
    ap.add_argument('--pristine', default=None, help='the base binary: compare the off run with it')
    a = ap.parse_args()
    binary = os.environ.get('SLANG_UHDM')
    if not binary:
        sys.exit('SLANG_UHDM must name the binary')
    js = jobs_of(a.corpus.split(','))
    os.makedirs(a.workdir, exist_ok=True)
    n = {'same': 0, 'DIFF': 0, 'TIMEOUT': 0, 'OFFDIFF': 0}
    with ThreadPoolExecutor(a.jobs) as ex:
        for key, st, fired in ex.map(lambda j: run(j, binary, a.workdir, a.timeout, a.off, a.pristine), js):
            n[st] += 1
            if st != 'same':
                print(f'{st} {key} {fired}', flush=True)
    print('rows=%d same=%d DIFF=%d TIMEOUT=%d OFFDIFF=%d' % (len(js), n['same'], n['DIFF'], n['TIMEOUT'], n['OFFDIFF']))


if __name__ == '__main__':
    main()
