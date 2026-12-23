#!/usr/bin/env python3
"""onoff.py — where a pass-579 law fires: run slang-uhdm (never Surelog) on
every row of the surelog and uhdm2rtlil corpora (default and testflags modes,
the harness's own argument translation) and on every probe case, once with
the binary as is and once with R11U579_OFF=1, and print the rows whose
databases differ, each with the law switches that move it.  With PRISTINE=<base binary> it also prints every row whose
switched-off database differs from the base binary's (OFFDIFF).  Fenced tests are dropped before anything runs.

    SLANG_UHDM=<frozen binary> onoff.py --workdir <dir> [--jobs N] [--corpus surelog,uhdm2rtlil,probe]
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


LAWS = ['R11U579_ELEMSELVAL_OFF', 'R11U579_MEMBERPS_OFF', 'R11U579_MEMBERBS_OFF',
        'R11U579_BITCALLWORD_OFF', 'R11V579_CALLWORDNARROW_OFF']


def run(job, binary, workdir, timeout):
    key, cwd, args = job
    w = os.path.join(workdir, hashlib.sha1(key.encode()).hexdigest()[:16])
    os.makedirs(w, exist_ok=True)
    res = []
    runs = [('on', binary, dict(os.environ)), ('off', binary, dict(os.environ, R11U579_OFF='1'))]
    pristine = os.environ.get('PRISTINE')
    if pristine:
        runs.append(('base', pristine, dict(os.environ)))
    for tag, b, env in runs:
        o = os.path.join(w, tag + '.uhdm')
        if os.path.exists(o):
            os.unlink(o)
        try:
            subprocess.run([b] + args + ['-o', o], cwd=cwd, env=env, capture_output=True,
                           timeout=timeout)
        except subprocess.TimeoutExpired:
            return key, 'TIMEOUT'
        res.append(md5(o))
    for tag, _, _ in runs:
        try:
            os.unlink(os.path.join(w, tag + '.uhdm'))
        except FileNotFoundError:
            pass
    if len(res) == 3 and res[1] != res[2]:
        return key, 'OFFDIFF'
    if res[0] == res[1]:
        return key, 'same'
    # attribute: which law's own switch gives the switched-off bytes back
    laws = []
    for sw in LAWS:
        o = os.path.join(w, 'law.uhdm')
        try:
            subprocess.run([binary] + args + ['-o', o], cwd=cwd,
                           env=dict(os.environ, **{sw: '1'}), capture_output=True,
                           timeout=timeout)
        except subprocess.TimeoutExpired:
            laws.append(sw + ':TIMEOUT')
            continue
        if md5(o) != res[0]:
            # '=off': this switch alone gives the switched-off bytes (v11u579)
            laws.append(sw + ('=off' if md5(o) == res[1] else ''))
        os.unlink(o) if os.path.exists(o) else None
    return key, 'DIFF ' + ','.join(laws)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workdir', required=True)
    ap.add_argument('--jobs', type=int, default=2)
    ap.add_argument('--timeout', type=int, default=600)
    ap.add_argument('--corpus', default='surelog,uhdm2rtlil,probe')
    a = ap.parse_args()
    binary = os.environ.get('SLANG_UHDM')
    if not binary:
        sys.exit('SLANG_UHDM must name the binary')
    js = jobs_of(a.corpus.split(','))
    os.makedirs(a.workdir, exist_ok=True)
    n = {'same': 0, 'DIFF': 0, 'OFFDIFF': 0, 'TIMEOUT': 0}
    with ThreadPoolExecutor(a.jobs) as ex:
        for key, st in ex.map(lambda j: run(j, binary, a.workdir, a.timeout), js):
            n[st.split()[0]] += 1
            if st != 'same':
                print(f'{st} {key}', flush=True)
    print('rows=%d same=%d DIFF=%d OFFDIFF=%d TIMEOUT=%d' % (len(js), n['same'], n['DIFF'], n['OFFDIFF'], n['TIMEOUT']))


if __name__ == '__main__':
    main()
