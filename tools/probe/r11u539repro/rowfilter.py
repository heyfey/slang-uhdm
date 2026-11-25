#!/usr/bin/env python3
"""rowfilter.py CSV OUT: write an anchored --filter regex of every CMP_NOTEQUAL or
STRICT_NOTEQUAL row name in a control csv; fenced names are dropped by word boundary
and never printed.  Prints only the count.  Run from the checkout root."""
import sys, re, csv
fl = [l for l in open('tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED = set(re.findall(r'[A-Za-z0-9_]+', fl.split('=', 1)[1]))
def fenced(n): return any(re.search(r'\b' + re.escape(f) + r'\b', n) for f in FENCED)
names = sorted({r['name'] for r in csv.DictReader(open(sys.argv[1]))
                if r['status'] in ('CMP_NOTEQUAL', 'STRICT_NOTEQUAL') and not fenced(r['name'])})
open(sys.argv[2], 'w').write('^(' + '|'.join(re.escape(n) for n in names) + ')$')
print(len(names))
