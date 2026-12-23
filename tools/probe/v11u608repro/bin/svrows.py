#!/usr/bin/env python3
# svrows.py <repo> <svtests> <cwd> <nsample> <seed>: sv-tests rows of results/golden_svtests.csv as id \t cwd \t json(args)
# (the harness's own slang command, -o left out): every uvm-tier row and a seeded sample of nsample others
import sys, os, json, csv, random
repo, svt, cwd, n, seed = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), int(sys.argv[5])
sys.path.insert(0, os.path.join(repo, 'scripts', 'svtests')); sys.path.insert(0, os.path.join(repo, 'scripts'))
import svtests_matrix as m
from fence import fenced
tests = os.path.join(svt, 'tests'); third = os.path.join(svt, 'third_party')
libs = json.load(open(os.path.join(svt, 'conf', 'runners', 'libs.json')))
uvm, oth = [], []
for r in csv.DictReader(open(os.path.join(repo, 'results', 'golden_svtests.csv'))):
    rel = r['case']
    if r['status'] in ('BOTH_REJECT', 'SURELOG_ONLY') or fenced(rel):
        continue
    sv = os.path.join(tests, rel)
    p = m.parse_metadata(sv); m.apply_libs(p, libs, third)
    if any(fenced(f) for f in p['files']):
        continue
    _, sverilog = m.surelog_cmd(p, '/x')
    args = m.slang_cmd(p, sverilog, 'X')[1:-2]
    (uvm if m.tier_of(p, svt) == 'uvm' else oth).append((rel, args))
random.Random(seed).shuffle(oth)
for rel, a in uvm + sorted(oth[:n]):
    print(f'svtests/{rel}\t{cwd}\t{json.dumps(a)}')
