#!/usr/bin/env python3
# grid.py <casesroot> <outdir> name=bin [name=bin ...]  (J=<jobs>, default 2)
# For every <casesroot>/**/dut.sv: golden (Surelog, cached in outdir by source hash),
# each binary's db, verdict EQ / SNE(strict field) / NE(cmp head), and dumps.
import sys, os, glob, subprocess, hashlib, shutil
from concurrent.futures import ThreadPoolExecutor
WT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
UB = WT + '/third_party/Surelog/build/third_party/UHDM/bin'
SL = WT + '/third_party/Surelog/build/bin/surelog'
STRICT = WT + '/build/uhdm-strictcmp'
root, out = sys.argv[1], sys.argv[2]
bins = [a.split('=', 1) for a in sys.argv[3:]]
def dump(p, o):
    t = subprocess.run([UB + '/uhdm-dump', p], capture_output=True, text=True).stdout
    import re
    t = re.sub(r'file:[^,\n]*/', 'file:', t)
    t = re.sub(r'vpiDefFile:.*', 'vpiDefFile:X', t)
    open(o, 'w').write('\n'.join(t.splitlines()[1:]) + '\n')
def one(src):
    rel = os.path.relpath(os.path.dirname(src), root)
    w = os.path.join(out, rel)
    os.makedirs(w, exist_ok=True)
    text = open(src, 'rb').read()
    h = hashlib.sha1(text).hexdigest()[:12]
    gd = os.path.join(w, 'gold')
    g = os.path.join(gd, h + '.uhdm')
    if not os.path.exists(g):
        shutil.rmtree(gd, ignore_errors=True); os.makedirs(gd)
        open(os.path.join(gd, 'dut.sv'), 'wb').write(text)
        subprocess.run([SL, '-parse', '-nobuiltin', '-nocache', '-sv', 'dut.sv', '-mt', '0', '-mp', '0', '-o', 'o'], cwd=gd, capture_output=True)
        got = glob.glob(gd + '/o/**/*.uhdm', recursive=True)
        if not got: return rel, ['SURELOG_FAIL'] * len(bins)
        shutil.move(got[0], g)
        dump(g, os.path.join(w, 'g.dump'))
    res = []
    for name, b in bins:
        o = os.path.join(w, name + '.uhdm')
        if os.path.exists(o): os.unlink(o)
        shutil.copy(os.path.join(gd, 'dut.sv'), os.path.join(w, 'dut.sv'))
        subprocess.run([b, 'dut.sv', '--single-unit', '--nobuiltin', '-o', o], cwd=gd, capture_output=True)
        if not os.path.exists(o): res.append('SLANG_FAIL'); continue
        dump(o, os.path.join(w, name + '.dump'))
        c = subprocess.run([UB + '/uhdm-cmp', g, o], capture_output=True, text=True)
        open(os.path.join(w, name + '.cmp'), 'w').write(c.stdout + c.stderr)
        if c.returncode != 0:
            res.append('NE'); continue
        s = subprocess.run([STRICT, g, o], capture_output=True, text=True)
        open(os.path.join(w, name + '.strict'), 'w').write(s.stdout)
        if s.stdout.startswith('STRICT_EQUAL'): res.append('EQ')
        else:
            f = [l for l in s.stdout.splitlines() if l.startswith('STRICT_NOTEQUAL')]
            res.append('SNE:' + (f[0].split(' ', 1)[1] if f else '?'))
    return rel, res
srcs = sorted(glob.glob(os.path.join(root, '**', 'dut.sv'), recursive=True))
with ThreadPoolExecutor(int(os.environ.get('J', '2'))) as ex:
    for rel, res in ex.map(one, srcs):
        print(rel.ljust(40), ' '.join(f'{n}={r}' for (n, _), r in zip(bins, res)))
