#!/usr/bin/env python3
"""swoff.py OUT : configs x inputs -> md5 of the database; same work path, old output deleted."""
import os, sys, subprocess, hashlib, random
sys.path.insert(0, '/home/heyfey/git-repos/slang-uhdm/scripts')
import verify_golden as vg
W = os.environ['W']; PRIS = os.environ['PRIS']; PAT = os.environ['PATBIN']
SW = ['R11U523_ARRELEMPKAGG_OFF', 'R11U523_ARRELEMPKVEC_OFF', 'R11U523_ARRPKENUMVAR_OFF',
      'R11U523_IFCPKAGG_OFF', 'R11U523_GENVECTD_OFF', 'R11U523_GENCAVARKIND_OFF', 'R11U523_PKGPATSUBST_OFF'] + os.environ.get('EXTRA_SW', '').split()
SW = [s for s in SW if s]
cfgs = [('pristine', PRIS, {}), ('patched', PAT, {}), ('OFF', PAT, {'R11U523_OFF': '1'}),
        ('ALLSW', PAT, {s: '1' for s in SW})] + [(s, PAT, {s: '1'}) for s in SW]
inputs = []
for l in open(os.path.join(W, 'rand_probe.txt')):
    p = l.strip(); inputs.append(('probe:' + p, os.path.dirname(os.path.join('/tmp/wt_v11u523', p)), ['dut.sv', '--single-unit', '--nobuiltin']))
for n in open(os.path.join(W, 'rand_u2r.txt')):
    n = n.strip()
    t = vg.discover_uhdm2rtlil('^' + n + '$')
    if n not in t: continue
    d, parts = t[n]
    for mode in ('default', 'testflags'):
        sl = parts if mode == 'testflags' else [p for p in parts]
        su, *_ = vg.translate(sl)
        inputs.append((f'u2r:{n}', d, su + ['--nobuiltin']))
        break
out = open(sys.argv[1], 'w')
o = os.path.join(W, 'swoff.uhdm')
for name, d, args in inputs:
    row = [name]
    for cn, b, env in cfgs:
        if os.path.exists(o): os.unlink(o)
        e = dict(os.environ); [e.pop(k, None) for k in list(e) if k.startswith('R11U523') or k.startswith('R11V523')]; e.update(env)
        subprocess.run([b] + args + ['-o', o], cwd=d, env=e, capture_output=True, timeout=600)
        h = hashlib.md5(open(o, 'rb').read()).hexdigest()[:8] if os.path.isfile(o) else 'NONE'
        row.append(h)
    out.write(','.join(row) + '\n'); out.flush()
print('header: name,' + ','.join(c[0] for c in cfgs))
