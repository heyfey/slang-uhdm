#!/usr/bin/env python3
"""Per-law scan of pass 574.
Phase 1 (every row, fence-filtered): base (PRISTINE), on, alloff (R11U574_OFF=1),
allsw (the eleven switches set).  A row is DIFF when on != base.  OFFDIFF when
alloff != base, SWDIFF when allsw != base.
Phase 2 (DIFF rows only): each switch alone; the law reaches the row when
on != that-switch-off.  Keeps the .uhdm files of DIFF rows.
usage: SLANG_UHDM=<verified> PRISTINE=<base> [V0=<implementer binary>] perlaw.py --workdir D --root <checkout> [--jobs N] [--only-keys file]
"""
import argparse, hashlib, os, subprocess, sys
from concurrent.futures import ThreadPoolExecutor

SW = ['PPALLACTUALS', 'PKGENUMCLONE', 'GATETERMPARENT', 'PORTSUKW', 'IFACEFIRSTSEL',
      'ELSEARMSPAN', 'LETELABCLONE', 'PSBOUNDBS', 'IPSFIRSTOPND', 'DEFGENPSBOUND',
      'ANSIPORTFULL']
EXTRA = [s.strip() for s in os.environ.get('EXTRA_SW', '').split(',') if s.strip()]


def md5(p):
    if not os.path.exists(p):
        return 'NONE'
    with open(p, 'rb') as f:
        return hashlib.md5(f.read()).hexdigest()


def one(b, args, cwd, env, o, timeout):
    if os.path.exists(o):
        os.unlink(o)
    try:
        subprocess.run([b] + args + ['-o', o], cwd=cwd, env=env, capture_output=True, timeout=timeout)
    except subprocess.TimeoutExpired:
        return 'TIMEOUT'
    return md5(o)


def run(job, binary, pristine, wd, timeout):
    key, cwd, args = job
    w = os.path.join(wd, hashlib.sha1(key.encode()).hexdigest()[:16])
    os.makedirs(w, exist_ok=True)
    with open(os.path.join(w, 'key'), 'w') as f:
        f.write(key + '\n')
    E = dict(os.environ)
    allsw = dict(E, **{f'R11U574_{s}_OFF': '1' for s in SW + EXTRA})
    r = {}
    r['base'] = one(pristine, args, cwd, E, os.path.join(w, 'base.uhdm'), timeout)
    r['on'] = one(binary, args, cwd, E, os.path.join(w, 'on.uhdm'), timeout)
    r['alloff'] = one(binary, args, cwd, dict(E, R11U574_OFF='1'), os.path.join(w, 'alloff.uhdm'), timeout)
    r['allsw'] = one(binary, args, cwd, allsw, os.path.join(w, 'allsw.uhdm'), timeout)
    v0 = os.environ.get('V0')
    if v0:
        r['v0'] = one(v0, args, cwd, E, os.path.join(w, 'v0.uhdm'), timeout)
    tags = []
    if v0 and r['v0'] != r['on']:
        tags.append('V0DIFF')
    if r['alloff'] != r['base']:
        tags.append('OFFDIFF')
    if r['allsw'] != r['base']:
        tags.append('SWDIFF')
    reach = []
    if r['on'] != r['base'] or (v0 and r['v0'] != r['base']):
        for s in SW + EXTRA:
            h = one(binary, args, cwd, dict(E, **{f'R11U574_{s}_OFF': '1'}), os.path.join(w, f'x_{s}.uhdm'), timeout)
            if h != r['on']:
                reach.append(s)
            else:
                os.unlink(os.path.join(w, f'x_{s}.uhdm')) if os.path.exists(os.path.join(w, f'x_{s}.uhdm')) else None
        for t in ('alloff', 'allsw'):
            if os.path.exists(os.path.join(w, t + '.uhdm')):
                os.unlink(os.path.join(w, t + '.uhdm'))
        return key, 'DIFF', tags, reach, w
    for t in ('base', 'on', 'alloff', 'allsw', 'v0'):
        p = os.path.join(w, t + '.uhdm')
        if os.path.exists(p):
            os.unlink(p)
    if 'TIMEOUT' in r.values():
        tags.append('TIMEOUT')
    return key, 'same', tags, reach, w


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--workdir', required=True)
    ap.add_argument('--root', required=True)
    ap.add_argument('--jobs', type=int, default=4)
    ap.add_argument('--timeout', type=int, default=1200)
    ap.add_argument('--corpus', default='surelog,uhdm2rtlil,probe')
    ap.add_argument('--only-keys')
    a = ap.parse_args()
    sys.path.insert(0, os.path.join(a.root, 'tools/probe/r11u574repro'))
    sys.path.insert(0, os.path.join(a.root, 'scripts'))
    import onoff
    js = onoff.jobs_of(a.corpus.split(','))
    if a.only_keys:
        keep = set(l.strip() for l in open(a.only_keys) if l.strip())
        js = [j for j in js if j[0] in keep]
    binary = os.environ['SLANG_UHDM']
    pristine = os.environ['PRISTINE']
    os.makedirs(a.workdir, exist_ok=True)
    n = {}
    with ThreadPoolExecutor(a.jobs) as ex:
        for key, st, tags, reach, w in ex.map(lambda j: run(j, binary, pristine, a.workdir, a.timeout), js):
            n[st] = n.get(st, 0) + 1
            for t in tags:
                n[t] = n.get(t, 0) + 1
            if st != 'same' or tags:
                print(f'{st} {key} tags={",".join(tags) or "-"} reach={",".join(reach) or "-"} dir={w}', flush=True)
    print('rows=%d ' % len(js) + ' '.join(f'{k}={v}' for k, v in sorted(n.items())), flush=True)


if __name__ == '__main__':
    main()
