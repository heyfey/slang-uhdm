#!/usr/bin/env python3
# pad.py DUMP...: names (object header names, vpiName, vpiFullName) holding a
# padded bracket: "[ ", " ]", two spaces, a tab or a newline inside brackets,
# or a comment.  Prints count per dump; -v lists them.
import sys, re
hdr = re.compile(r'^ *\\_[A-Za-z_]+: \((.*)\)(, line:.*)?$')
fld = re.compile(r'^ *\|vpi(?:Name|FullName):(.*)$')
bad = re.compile(r'\[ |\s\]|  |\t|/\*|//')
for p in [a for a in sys.argv[1:] if a != '-v']:
    hits = []
    for l in open(p, errors='replace'):
        l = l.rstrip('\n')
        m = hdr.match(l) or fld.match(l)
        if not m: continue
        n = m.group(1)
        if '[' in n and bad.search(n): hits.append(n)
    print(p, len(hits))
    if '-v' in sys.argv:
        for h in sorted(set(hits)): print('   ', repr(h))
