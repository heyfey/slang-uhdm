#!/usr/bin/env python3
"""census.py <repo> <list of probe rels> <slang-uhdm bin> <workdir> [jobs]
Prints, per case, every `actual` record pair of uhdm-strictcmp (A golden, B ours)."""
import sys, os, subprocess, concurrent.futures
repo, lst, binp, work = sys.argv[1:5]
jobs = int(sys.argv[5]) if len(sys.argv) > 5 else 2
sys.path.insert(0, os.path.join(repo, 'scripts'))
import check_probe as cp
os.makedirs(work, exist_ok=True)
rels = [l.strip() for l in open(lst) if l.strip()]
strict = os.path.join(repo, 'build', 'uhdm-strictcmp')

def one(rel):
    g, _ = cp.golden(rel, work, 120)
    if not g:
        return rel, ['NOGOLDEN']
    out = os.path.join(work, rel.replace('/', '__') + '.uhdm')
    if os.path.exists(out):
        os.unlink(out)
    subprocess.run([binp] + cp.SU_ARGS + ['-o', out], cwd=os.path.join(cp.ROOT, rel),
                   capture_output=True, timeout=120)
    if not os.path.exists(out):
        return rel, ['NOUHDM']
    r = subprocess.run([strict, '--max', '400', g, out], capture_output=True, text=True, timeout=300)
    lines = r.stdout.splitlines()
    res = []
    i = 0
    while i < len(lines):
        if lines[i].startswith('#') and lines[i].rstrip().endswith(' actual'):
            a = lines[i + 1].split('\t'); b = lines[i + 2].split('\t')
            res.append('\t'.join([a[1], a[4], a[6] + ':' + a[7], 'A=' + a[-1], 'B=' + b[-1]]))
            i += 3
        else:
            i += 1
    res.append('TAIL ' + (lines[-1] if lines else ''))
    return rel, res

with concurrent.futures.ThreadPoolExecutor(jobs) as p:
    for rel, res in p.map(one, rels):
        for r in res:
            print(rel + '\t' + r)
