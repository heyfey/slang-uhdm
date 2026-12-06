#!/usr/bin/env python3
"""sect.py <out dir>... — per cell, the typed constants that lie in the
FIRST package of the file (its line range), counted per listing of the
dump: D = package definition listing (uhdmallPackages), E = package
elaborated listing (uhdmtopPackages), I = under an instance's param_assign
(uhdmallModules and uhdmtopModules: the imported copies), O = elsewhere.
Printed for golden (g), the base (p) and the pass's binary (n); the judge
of a stamp is stamps2.py, this is the overview per listing."""
import os, re, sys, collections
idre = re.compile(r', id:\d+')
fre = re.compile(r'((?:file|vpiDefFile|vpiFile):)\S*/')
loc = re.compile(r'line:(\d+):\d+, endln:(\d+):')


def typed(f):
    L = [fre.sub(r'\1', idre.sub('', l.rstrip('\n'))) for l in open(f, errors='replace')]
    pk = None
    for l in L:
        m = re.match(r'\\_package: (\S+) .*line:(\d+):\d+, endln:(\d+):', l)
        if m:
            pk = (int(m.group(2)), int(m.group(3)))
            break
    sec = 'O'
    c = collections.Counter()
    stack = []  # (indent, line) of the open objects
    for i, l in enumerate(L):
        d0 = len(l) - len(l.lstrip())
        while stack and stack[-1][0] >= d0:
            stack.pop()
        if l.lstrip().startswith('\\_'):
            stack.append((d0, l.strip()))
        if l.startswith('|uhdm'):
            sec = {'|uhdmallPackages:': 'D', '|uhdmtopPackages:': 'E', '|uhdmallModules:': 'I',
                   '|uhdmtopModules:': 'I'}.get(l.strip(), 'O')
            continue
        s = l.strip()
        if not s.startswith('\\_constant:'):
            continue
        m = loc.search(s)
        if not m or not pk or not (pk[0] <= int(m.group(1)) <= pk[1]):
            continue
        d = len(l) - len(l.lstrip())
        ref = None
        j = i + 1
        while j < len(L):
            t = L[j]
            dm = len(t) - len(t.lstrip())
            if dm <= d:
                break
            if dm == d + 2 and t.strip() == '|vpiTypespec:' and j + 1 < len(L):
                ref = L[j + 1].strip()
            j += 1
        if ref:
            if sec == 'I' and not any(t.startswith('\\_param_assign:') for _, t in stack[:-1]):
                sec2 = 'X'
            else:
                sec2 = sec
            c[(sec2, s, ref)] += 1
    return c


def summ(c):
    r = collections.Counter()
    for (sec, s, ref), v in c.items():
        r[sec] += v
    return '%d/%d/%d' % (r['D'], r['E'], r['I'])
# I counts only constants under an instance's param_assign (the imported
# copies and the instance's own parameters); X (not printed) the rest


for H in sys.argv[1:]:
    for cell in sorted(os.listdir(H)):
        d = os.path.join(H, cell)
        try:
            g, p, n = [typed(f'{d}/{x}.dump') for x in 'gpn']
        except FileNotFoundError:
            continue
        print(f'{cell:28s} g D/E/I={summ(g):9s} p={summ(p):9s} n={summ(n):9s}')
