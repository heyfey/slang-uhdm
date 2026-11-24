#!/usr/bin/env python3
"""predict531.py: name the sources that hold the shapes of pass 531's laws.

Walks the Surelog suite, the uhdm2rtlil tests and tests/probe. Fenced test names are read
from tools/probe/r11u107repro/canaudit.sh inside this script, dropped by word boundary
BEFORE any file under them is opened, and never printed.
  PAT  a structured pattern `'{ m: IDENT ...}` in a module / interface / program with a `#(` list
  FL   a fixed-size local array `[IDENT...]` (non-literal) inside a task / function of a module
  MA   an instance array with a non-literal size form `name [EXPR] (`
Textual over-approximation: every hit is a candidate mover, checked by measurement."""
import os, re, sys
ROOT = '/home/heyfey/git-repos/slang-uhdm'
WT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
txt = open(os.path.join(WT, 'tools/probe/r11u107repro/canaudit.sh')).read()
m = re.search(r'^FENCED=["\']?([^"\'\n]*)', txt, re.M)
fenced = [f for f in re.split(r'[\s|,]+', m.group(1)) if f] if m else []
fre = re.compile(r'\b(' + '|'.join(map(re.escape, fenced)) + r')\b') if fenced else None
def ok(path):
    return not (fre and fre.search(path))
roots = [('surelog', os.path.join(ROOT, 'third_party/Surelog/tests')),
         ('surelog', os.path.join(ROOT, 'third_party/Surelog/third_party/tests')),
         ('uhdm2rtlil', os.path.join(ROOT, 'third_party/uhdm2rtlil/test')),
         ('probe', os.path.join(WT, 'tests/probe'))]
PAT = re.compile(r"'\{\s*\w+\s*:\s*[A-Za-z_]\w*\s*[,}]")
HDR = re.compile(r'\b(module|interface|program)\s+\w+[^;]*?#\s*\(', re.S)
FL = re.compile(r'\b(function|task)\b(.*?)\bend(function|task)\b', re.S)
FLDECL = re.compile(r'^\s*(?:automatic\s+|static\s+)?(?:int|integer|byte|shortint|longint|bit|logic|reg)\b[^;=()]*?\b\w+\s*\[\s*([A-Za-z_][^\]:]*)\]\s*[;\[=]', re.M)
MA = re.compile(r'^\s*\w+\s*(?:#\s*\([^;]*?\))?\s*\w+\s*\[\s*([^\]:\s][^\]:]*)\]\s*\(', re.M)
hits = {'PAT': set(), 'FL': set(), 'MA': set()}
for corpus, r in roots:
    if not os.path.isdir(r):
        continue
    for dp, dns, fns in os.walk(r):
        dns[:] = [d for d in dns if ok(os.path.join(dp, d))]
        if not ok(dp):
            continue
        for fn in fns:
            if not fn.endswith(('.sv', '.v', '.svh')):
                continue
            p = os.path.join(dp, fn)
            if not ok(p):
                continue
            try:
                s = open(p, errors='replace').read()
            except OSError:
                continue
            s = re.sub(r'//[^\n]*', '', s)
            rel = os.path.relpath(dp, r).split(os.sep)
            if corpus == 'probe':
                name = os.path.relpath(dp, r)
            else:
                name = rel[0]
            key = (corpus, name)
            for mod in re.finditer(r'\b(module|interface|program)\b(.*?)\bend(module|interface|program)\b', s, re.S):
                body = mod.group(0)
                hdr = body[:body.find(';')] if ';' in body else body
                if '#' in hdr and PAT.search(body):
                    hits['PAT'].add(key)
                for f in FL.finditer(body):
                    for d in FLDECL.finditer(f.group(2)):
                        if not re.fullmatch(r"\s*\d+\s*", d.group(1)):
                            hits['FL'].add(key)
                for a in MA.finditer(body):
                    if not re.fullmatch(r"\s*\d+\s*", a.group(1)) and not a.group(0).lstrip().startswith(('input', 'output', 'inout', 'logic', 'wire', 'reg', 'bit', 'int')):
                        hits['MA'].add(key)
for k, v in hits.items():
    for c, n in sorted(v):
        print(k, c, n)
