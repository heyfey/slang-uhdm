#!/usr/bin/env python3
# ytab2.py <grid dir> <verdict txt>: matrix decl x (td,form) of golden's binding
# form of dv (L listing pk::/px::, C bare copy at the typedef, D object at the
# declaration, u $unit name at the typedef, - no ref) with a mark:
#  '+' base wrong, patched right; '!' base right, patched wrong; '*' both wrong
#  (binding of dv only; whole-cell verdict in the second file).
import sys, os, re, subprocess
B = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'binds.py')
def binds(f):
    return subprocess.run(['python3', B, f], capture_output=True, text=True).stdout.splitlines()
SEC = {'uhdmallModules': 'm', 'uhdmtopModules': 't', 'uhdmallPackages': 'k', 'uhdmtopPackages': 'K', 'uhdmallInterfaces': 'i', 'uhdmallClasses': 'c'}
def form(act, tdl, u):
    m = re.search(r'\((.*?)\), line:(\d+):', act or '')
    if not m: return '?'
    nm, ln = m.group(1), int(m.group(2))
    if ln != tdl: return 'D'
    if u: return 'u'
    return 'L' if '::' in nm else 'C'
rows = {}; cols = []
for c in sorted(os.listdir(sys.argv[1])):
    d = os.path.join(sys.argv[1], c)
    if not os.path.exists(os.path.join(d, 'g.dump')): continue
    decl, td, fm = c[2:].split('_')
    u = fm == 'U'
    tdl = 1 if u else 2
    G, P, N = (binds(os.path.join(d, x + '.dump')) for x in 'gpn')
    gf = ''.join(sorted(set(form(l.split(' -> ')[1], tdl, u) for l in G))) or '-'
    mk = ''
    if P != G and N == G: mk = '+'
    elif P == G and N != G: mk = '!'
    elif P != G and N != G: mk = '*' if P == N else '~'
    rows.setdefault(decl, {})[(td, fm)] = gf + mk
    if (td, fm) not in cols: cols.append((td, fm))
tds = []
for td, fm in cols:
    if td not in tds: tds.append(td)
fms = ['Q', 'W', 'N', 'X', 'U']
print('%-7s' % 'decl' + ''.join(' %-17s' % td for td in tds))
print('%-7s' % '' + ''.join(' %-17s' % ' '.join(f[0] for f in fms) for td in tds))
for decl in ['port','var','net','param','ret','formal','flocal','blocal','cprop','member','genfor','genif','iface','pkgvar']:
    if decl not in rows: continue
    r = rows[decl]
    print('%-7s' % decl + ''.join(' %-17s' % ' '.join('%-3s' % r.get((td, f), '.') for f in fms) for td in tds))
