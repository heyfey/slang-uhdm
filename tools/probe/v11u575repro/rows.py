#!/usr/bin/env python3
"""rows.py <workdir> <key>... — key 'surelog/default/Name', 'uhdm2rtlil/default/name'
or 'probe/<rel>'; writes P.uhdm (PRIS) and N.uhdm (PAT) per row and prints the
golden path found in GATE (an earlier gate work dir)."""
import glob, os, subprocess, sys
WT = os.environ['ROOT']
sys.path.insert(0, os.path.join(WT, 'tools/probe/r11u575repro'))
sys.path.insert(0, os.path.join(WT, 'scripts'))
import onoff  # noqa
from fence import fenced  # noqa
W = sys.argv[1]
keys = [k for k in sys.argv[2:] if not fenced(k)]
corp = set(k.split('/')[0] for k in keys)
jobs = {j[0]: j for j in onoff.jobs_of(corp)}
for k in keys:
    key, cwd, args = jobs[k]
    w = os.path.join(W, k.replace('/', '_'))
    os.makedirs(w, exist_ok=True)
    for t, b in (('P', os.environ['PRIS']), ('N', os.environ['PAT'])):
        subprocess.run([b] + args + ['-o', os.path.join(w, t + '.uhdm')], cwd=cwd,
                       capture_output=True, timeout=1800)
    c, m, n = k.split('/', 2) if not k.startswith('probe/') else ('probe', '', k[6:])
    pat = (os.path.join(os.environ['GATE'], c, m, n.replace('/', '_') + '-*', 'cmds.txt') if c != 'probe'
           else os.path.join(os.environ['GATE'], 'probe', '*', 'cmds.txt'))
    g = None
    for f in glob.glob(pat):
        t = open(f).read()
        if c == 'probe' and n not in t:
            continue
        line = t.split('\n')[0]
        if 'golden cache hit' in line:
            g = os.path.join(line.split('hit ')[1].rstrip(')'), 'golden.uhdm')
        break
    print(k, g, flush=True)
