#!/usr/bin/env python3
"""judge583.py <cell work dir> : the references under constants (reference
name, constant location, the actual typespec's header) as a multiset in
golden (surelog.dump), the base binary's output (slang.dump) and the pass's
(pat.dump): what the pass ADDS, how much of that golden lacks (BAD: a wrong
stamp), what of golden's is still missing.  The reading of the landing check
(briefs refs583.py), on the dumps grid583.sh keeps."""
import collections, os, re, sys


def refs(fn):
    L = open(fn, errors='replace').read().split('\n')
    out = collections.Counter()
    for i, l in enumerate(L):
        if '\\_ref_typespec: ' in l and i + 2 < len(L) and '_constant: ' in L[i + 2]:
            name = l.split('_ref_typespec: ', 1)[1].strip()
            const = L[i + 2].split('_constant: , ', 1)[-1].strip()
            act = ''
            for j in range(i + 3, min(i + 7, len(L))):
                if 'vpiActual' in L[j]:
                    act = re.sub(r'file:\S+, ', '', L[j + 1].strip().lstrip('\\_'))
                    break
            out[(name, const, act)] += 1
    return out


d = sys.argv[1]
g, p, l = (refs(os.path.join(d, f)) for f in ('surelog.dump', 'slang.dump', 'pat.dump'))
added = l - p
removed = p - l
bad = added - g
miss = g - l
s = 'added=%d bad=%d removed=%d golden-missing=%d' % (
    sum(added.values()), sum(bad.values()), sum(removed.values()), sum(miss.values()))
if bad:
    s += ' BAD:' + ';'.join('%s@%s->%s' % k for k in bad)
print(s)
