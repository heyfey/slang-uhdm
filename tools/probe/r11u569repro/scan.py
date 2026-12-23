#!/usr/bin/env python3
"""scan.py <root>... : prints files (one per line) holding the shapes of pass
569: (T) a module-body vector typedef with a non-literal packed bound used as
a member type of a struct/union declared in the same module body; (U) a named
union typedef in a module body with a non-literal packed member bound.
Textual heuristic (comments stripped, module bodies split on
module/interface/program ... end*); a candidate list, not a verdict.  Pipe
the input list through scripts/fence.py first."""
import re, sys
TD = re.compile(r'typedef\s+(?:logic|bit|reg)\s*(?:signed|unsigned)?\s*((?:\[[^\]]*\]\s*)+)(\w+)\s*;')
AGG = re.compile(r'typedef\s+(struct|union)\b[^{]*\{(.*?)\}\s*(\w+)\s*;', re.S)
ANON = re.compile(r'\b(struct|union)\b[^{;]*\{(.*?)\}', re.S)
BODY = re.compile(r'\b(module|interface|program)\b(.*?)\bend(module|interface|program)\b', re.S)
def strip(t):
    t = re.sub(r'/\*.*?\*/', ' ', t, flags=re.S)
    return re.sub(r'//[^\n]*', ' ', t)
def nonlit(dims):
    return re.search(r'[A-Za-z_]', re.sub(r"\d+'[sS]?[bodhBODH][0-9a-fA-FxXzZ_]+", '', dims)) is not None
for f in sys.stdin.read().split():
    try:
        t = strip(open(f, errors='replace').read())
    except OSError:
        continue
    tags = set()
    for b in BODY.finditer(t):
        body = b.group(2)
        # drop nested function/task bodies and generate blocks roughly
        names = {m.group(2) for m in TD.finditer(body) if nonlit(m.group(1))}
        for a in ANON.finditer(body):
            mem = a.group(2)
            if any(re.search(r'(^|[;{\s])' + re.escape(n) + r'\s+\w', mem) for n in names):
                tags.add('T')
        for a in AGG.finditer(body):
            if a.group(1) == 'union' and re.search(r'\[[^\]]*[A-Za-z_][^\]]*\]', a.group(2)):
                tags.add('U')
    if tags:
        print(''.join(sorted(tags)), f)
