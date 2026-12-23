#!/usr/bin/env python3
"""closer.py <golden.uhdm> <pristine.uhdm> <patched.uhdm> — dumps the three
(uhdm-dump, first line dropped), and prints the diff lines of golden-vs-patched
that are NOT in golden-vs-pristine (new wrong lines) and the count of each
diff.  Env UHDM_DUMP."""
import collections, difflib, os, subprocess, sys

def dump(p):
    o = subprocess.run([os.environ['UHDM_DUMP'], p], capture_output=True, text=True).stdout
    return o.split('\n')[1:]

g, p, n = (dump(x) for x in sys.argv[1:4])

def d(a, b):
    c = collections.Counter()
    for l in difflib.unified_diff(a, b, lineterm='', n=0):
        if l.startswith(('---', '+++', '@@')):
            continue
        c[l] += 1
    return c

dp, dn = d(g, p), d(g, n)
new = dn - dp
gone = dp - dn
print(f'diff_pristine={sum(dp.values())} diff_patched={sum(dn.values())} new={sum(new.values())} fixed={sum(gone.values())}')
for l, k in list(new.items())[:int(os.environ.get('SHOW', '12'))]:
    print('  NEW', k, l[:160])
if os.environ.get('SHOWFIXED'):
    for l, k in list(gone.items())[:12]:
        print('  FIXED', k, l[:160])
