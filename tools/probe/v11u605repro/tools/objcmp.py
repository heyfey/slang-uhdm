#!/usr/bin/env python3
"""objcmp.py <golden.dump> <pristine.dump> <patched.dump> [--list]

Reference and object comparison of three uhdm-dump outputs (before the
weaklyReferenced tail), keyed by content, never by position.

Reference: every ref_obj / ref_var / method_func_call / func_call; key =
(own header without file:, parent header); value = sorted multiset of the
actual header (or '-').
Object: every header line; key = (header without file:, parent header);
counted as a multiset.

Prints one summary line:
  refs=<n> wrongP=<n> wrongQ=<n> introduced=<n> fixed=<n> moved_other=<n>
  objAddedBad=<n> objRemovedBad=<n>
introduced = reference right on pristine, wrong on patched;
moved_other = wrong on both, different on each;
objAddedBad = objects the patch added beyond golden's count;
objRemovedBad = objects the patch removed below golden's count.
--list prints each offending key."""
import re, sys
from collections import Counter, defaultdict

FILE = re.compile(r'file:[^,]*, ')
HDR = re.compile(r'^(\s*)\\_([A-Za-z_]+): (.*)$')
REFK = {'ref_obj', 'ref_var', 'method_func_call', 'func_call', 'method_task_call', 'task_call'}


def parse(path):
    lines = []
    for l in open(path, errors='replace'):
        if l.startswith('\\_weaklyReferenced'):
            break
        lines.append(l.rstrip('\n'))
    refs = defaultdict(list)
    objs = Counter()
    n = len(lines)
    for i, l in enumerate(lines):
        m = HDR.match(l)
        if not m:
            continue
        # a header that is the value of an attribute line (|vpiActual:, |vpiParent:)
        # is a pointer, not an object print: skip those.
        if i > 0 and lines[i - 1].strip() in ('|vpiParent:', '|vpiActual:'):
            continue
        ind = len(m.group(1))
        hdr = m.group(2) + ': ' + FILE.sub('', m.group(3))
        par, act = '?', '-'
        j = i + 1
        while j < n:
            s = lines[j]
            lead = len(s) - len(s.lstrip(' '))
            if lead <= ind:
                break
            if lead == ind + 2:
                st = s.strip()
                if st == '|vpiParent:' and j + 1 < n:
                    par = FILE.sub('', lines[j + 1].strip())
                elif st == '|vpiActual:' and j + 1 < n:
                    act = FILE.sub('', lines[j + 1].strip())
            j += 1
        objs[(hdr, par)] += 1
        if m.group(2) in REFK:
            refs[(hdr, par)].append(act)
    return refs, objs


def main():
    a = [x for x in sys.argv[1:] if not x.startswith('--')]
    lst = '--list' in sys.argv
    (gr, go), (pr, po), (qr, qo) = parse(a[0]), parse(a[1]), parse(a[2])
    keys = set(gr) | set(pr) | set(qr)
    wp = wq = intro = fixed = other = 0
    out = []
    for k in sorted(keys):
        g, p, q = sorted(gr.get(k, [])), sorted(pr.get(k, [])), sorted(qr.get(k, []))
        if p != g:
            wp += 1
        if q != g:
            wq += 1
        if p == g and q != g:
            intro += 1
            out.append(f'INTRO {k[0]} (parent {k[1]}) golden={g} pristine={p} patched={q}')
        elif p != g and q == g:
            fixed += 1
            if lst:
                out.append(f'FIXED {k[0]} (parent {k[1]}) golden={g} pristine={p}')
        elif p != g and q != g and p != q:
            other += 1
            out.append(f'MOVED {k[0]} (parent {k[1]}) golden={g} pristine={p} patched={q}')
        elif lst and q != g:
            out.append(f'STILL {k[0]} (parent {k[1]}) golden={g} ours={q}')
    ab = rb = 0
    for k in set(po) | set(qo):
        dq = qo[k] - po[k]
        if dq > 0 and qo[k] > go[k]:
            ab += 1
            out.append(f'OBJADD {k[0]} (parent {k[1]}) golden={go[k]} pristine={po[k]} patched={qo[k]}')
        if dq < 0 and qo[k] < go[k]:
            rb += 1
            out.append(f'OBJDEL {k[0]} (parent {k[1]}) golden={go[k]} pristine={po[k]} patched={qo[k]}')
    print(f'refs={len(keys)} wrongP={wp} wrongQ={wq} introduced={intro} fixed={fixed} '
          f'moved_other={other} objAddedBad={ab} objRemovedBad={rb}')
    for o in out:
        print('  ' + o)


main()
