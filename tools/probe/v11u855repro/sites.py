#!/usr/bin/env python3
"""sites.py <grid dir> <run dir default view> <run dir elaborated view>:
read the site grid of verifier pass 855 (grid.py) against golden.

For every cell <lit>_<site> and every target line, the constant whose
location is the literal's (line and column) is read from the dumps of golden
(g.dump), the base (p.dump) and the patched binary (n.dump), per section of
the dump (D = uhdmallModules, the definition; T = uhdmtopModules, the
elaborated tree), as `<value> <size> <decompile>` (the distinct encodings,
`|`-joined).  Prints one tab-separated line per (view, literal, target,
site, section):

    view lit target site sec golden base patched gEQn pEQn

and, with --pairs, the disagreement table: for every (view, literal, target,
section) and every pair of sites, the rows where OUR encodings at the two
sites differ or GOLDEN's do, with golden's reading (boundary: golden differs
too; gap: golden is the same at both)."""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import grid  # noqa: E402

TG = {'n1': 't1', 'n2': 't2', 'n6': 't6', 'n9': 't9', 'v1': 't1', 'v2': 't2', 'v3': 't3',
      'v4': 't4', 'v5': 't5', 'v6': 't6', 'v7': 't7', 'v8': 't8', 'v9': 't9'}


def targets(src):
    """(line, col, target name) of every literal at a target in a cell."""
    res = []
    for i, l in enumerate(src.splitlines(), 1):
        m = re.match(r'^\s*(?:assign\s+)?(?:.*\s)?([nv]\d)\s*=\s*(.*);\s*$', l)
        if m:
            col = l.rindex('= ') + 3
            res.append((i, col, m.group(1)))
    return res


VAL = re.compile(r'^\|(UINT|INT|BIN|HEX|OCT|DEC|STRING|REAL|SCAL|TIME):(.*)$')


def consts(dump):
    """{(sec, line, col): set of 'value size decompile'}"""
    out = {}
    sec = '?'
    lines = dump.splitlines()
    i = 0
    while i < len(lines):
        l = lines[i]
        if l.startswith('|uhdmallModules'):
            sec = 'D'
        elif l.startswith('|uhdmtopModules'):
            sec = 'T'
        elif l.startswith('\\_weaklyReferenced'):
            sec = 'W'
        m = re.match(r'^(\s*)\\_constant: .*line:(\d+):(\d+)', l)
        if m:
            ind = len(m.group(1)) + 2
            f = {}
            j = i + 1
            while j < len(lines):
                k = lines[j]
                kind = len(k) - len(k.lstrip(' '))
                if kind < ind:
                    break
                if kind == ind:
                    s = k.strip()
                    if s.startswith('|vpiSize:'):
                        f['size'] = s[9:]
                    elif s.startswith('|vpiDecompile:'):
                        f['dec'] = s[14:]
                    elif VAL.match(s):
                        f['val'] = s[1:]
                j += 1
            key = (sec, int(m.group(2)), int(m.group(3)))
            out.setdefault(key, set()).add('%s %s %s' % (f.get('val', '-'), f.get('size', '-'),
                                                         f.get('dec', '-')))
        i += 1
    return out


def read(run, cell):
    r = {}
    for b in 'gpn':
        f = os.path.join(run, 'G_' + cell, b + '.dump')
        r[b] = consts(open(f).read()) if os.path.exists(f) else None
    return r


def main():
    gdir, runs = sys.argv[1], {'d': sys.argv[2], 'e': sys.argv[3]}
    pairs = '--pairs' in sys.argv
    rows = {}
    for lid, lit in grid.LITS:
        for site in grid.SITES:
            cell = '%s_%s' % (lid, site)
            src = open(os.path.join(gdir, cell, 'dut.sv')).read()
            for view, run in runs.items():
                r = read(run, cell)
                if r['g'] is None:
                    continue
                for (ln, col, nm) in targets(src):
                    # section A: every encoding the constant at the target
                    # has in the database (D and T together; a shared
                    # object printed once more without its fields, `- - -`,
                    # is left out)
                    for sec in 'DTA':
                        enc = {}
                        for b in 'gpn':
                            if r[b] is None:
                                v = None
                            elif sec == 'A':
                                v = (r[b].get(('D', ln, col), set()) |
                                     r[b].get(('T', ln, col), set())) - {'- - -'}
                            else:
                                v = r[b].get((sec, ln, col))
                            enc[b] = '|'.join(sorted(v)) if v else '(none)'
                        if sec == 'A' or not pairs:
                            rows[(view, lid, nm[0] + TG[nm], site, sec)] = enc
    if not pairs:
        for k, e in sorted(rows.items()):
            print('\t'.join(list(k) + [e['g'], e['p'], e['n'],
                                       'eq' if e['g'] == e['n'] else 'NE',
                                       'eq' if e['g'] == e['p'] else 'NE']))
        return
    # disagreement table between sites of the same family (net targets:
    # nda and ca; variable targets: var and ca), same literal, target, view,
    # section
    fam = {}
    for (view, lid, tgt, site, sec), e in rows.items():
        kind = 'n' if tgt[0] == 'n' else 'v'
        fam.setdefault((view, lid, tgt[1:], sec), {})[(kind, site)] = e
    for key in sorted(fam):
        d = fam[key]
        ks = sorted(d)
        for a in range(len(ks)):
            for b in range(a + 1, len(ks)):
                ea, eb = d[ks[a]], d[ks[b]]
                if ea['n'] == eb['n'] and ea['g'] == eb['g']:
                    continue
                gsame = ea['g'] == eb['g']
                print('\t'.join(list(key) + ['%s%s' % ks[a], '%s%s' % ks[b],
                                             'golden:' + ('same' if gsame else 'DIFF'),
                                             'ours:' + ('same' if ea['n'] == eb['n'] else 'DIFF'),
                                             ea['g'], eb['g'], ea['n'], eb['n']]))


if __name__ == '__main__':
    main()
