#!/usr/bin/env python3
# regscan.py [files...|-] : textual approximation of § genRegionEveryItem509's predicate.
# Prints "<file> TAKES <items>" for a module whose explicit generate region has a
# contributing item the v1.87 path drops.  Paths matching a fenced name (word boundary) are dropped
# BEFORE the file is opened.
import re, sys
fen = open('./tools/probe/r11u107repro/canaudit.sh').read()
FEN = re.search(r'FENCED=["\']?([^"\'\n]*)', fen).group(1).replace('|', ' ').split()
FRE = [re.compile(r'\b' + re.escape(n) + r'\b') for n in FEN]
def fenced(p): return any(r.search(p) for r in FRE)
OPEN = {'begin': 'end', 'case': 'endcase', 'casez': 'endcase', 'casex': 'endcase', 'function': 'endfunction',
        'task': 'endtask', 'fork': 'join', 'generate': 'endgenerate'}
CLOSE = {'end', 'endcase', 'endfunction', 'endtask', 'join', 'join_any', 'join_none'}
DATA = {'logic', 'reg', 'bit', 'int', 'integer', 'byte', 'shortint', 'longint', 'var', 'real'}
NET = {'wire', 'tri', 'wand', 'wor', 'supply0', 'supply1', 'uwire', 'tri0', 'tri1'}
def classify(tok, nxt, nxt2):
    if tok == 'assign': return 'CA'
    if tok == 'if': return 'IF'
    if tok in ('case', 'casez', 'casex'): return 'CASE'
    if tok == 'for': return 'LOOP'
    if tok == 'genvar': return 'GENVAR'
    if tok.startswith('always') or tok in ('initial', 'final'): return 'PROC'
    if tok == 'begin': return 'NBLOCK' if nxt == ':' else 'BLOCK'
    if tok in ('localparam', 'parameter'): return 'PARAM'
    if tok in DATA: return 'DATA'
    if tok in NET: return 'NET'
    if re.match(r'[A-Za-z_]\w*$', tok) and (nxt == '#' or re.match(r'[A-Za-z_]\w*$', nxt or '')): return 'INST?'
    return 'OTHER:' + tok
CONTRIB = {'CA', 'IF', 'CASE', 'PROC', 'BLOCK', 'NBLOCK', 'PARAM', 'DATA', 'INST?'}
def scan(text):
    text = re.sub(r'//[^\n]*', ' ', re.sub(r'/\*.*?\*/', ' ', text, flags=re.S))
    toks = re.findall(r"[A-Za-z_$][\w$]*|'[^\s;]*|\S", text)
    out = []; i = 0; mod = None; kind = None
    while i < len(toks):
        t = toks[i]
        if t in ('module', 'interface', 'program') and kind is None: kind = t
        if t in ('endmodule', 'endinterface', 'endprogram'): kind = None
        if t == 'generate':
            j = i + 1; items = []; depth = 0; start = True; prev = None; par = 0
            while j < len(toks) and not (toks[j] == 'endgenerate' and depth == 0):
                tj = toks[j]
                if tj in '([{': par += 1
                elif tj in ')]}': par -= 1
                if par > 0 or tj in ')]}': prev = tj; j += 1; continue
                if depth == 0 and start and tj not in (';',) and prev != 'else':
                    items.append(classify(tj, toks[j+1] if j+1 < len(toks) else None, None)); start = False
                if tj in OPEN and tj != 'generate': depth += 1
                elif tj in CLOSE:
                    depth -= 1
                    if depth == 0:
                        # an `end` closing an if arm may be followed by else
                        start = not (j+1 < len(toks) and toks[j+1] == 'else')
                elif tj == ';' and depth == 0:
                    start = True
                if tj == 'else' and depth == 0: start = False
                prev = tj; j += 1
            take = False
            for k, it in enumerate(items):
                if it not in CONTRIB: continue
                if k == 0 and it in ('IF', 'CASE', 'NBLOCK'): continue
                take = True
            if kind == 'module' and take: out.append(' '.join(items))
            i = j
        i += 1
    return out
paths = sys.argv[1:] if sys.argv[1:] != ['-'] else [l.strip() for l in sys.stdin if l.strip()]
for p in paths:
    if fenced(p): continue
    try: txt = open(p, errors='replace').read()
    except Exception: continue
    for r in scan(txt): print(p, 'TAKES', r)
