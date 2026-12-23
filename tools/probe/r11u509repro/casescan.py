import re,sys
fen=open('./tools/probe/r11u107repro/canaudit.sh').read()
FEN=re.search(r'FENCED=["\']?([^"\'\n]*)',fen).group(1).replace('|',' ').split()
FRE=[re.compile(r'\b'+re.escape(n)+r'\b') for n in FEN]
A=re.compile(r'^\s*case[xz]?\s*\((?=.*\b[A-Za-z_]\w*\s*\()',re.M)
B=re.compile(r'^\s*(?:[A-Za-z_][\w:]*)\s*\([^;]*\)\s*(?:,[^:]*)?:\s*(?:begin|assign)\b',re.M)
for p in (l.strip() for l in sys.stdin):
    if not p or any(r.search(p) for r in FRE): continue
    try: t=open(p,errors='replace').read()
    except Exception: continue
    t=re.sub(r'//[^\n]*','',t)
    if 'function' not in t: continue
    if A.search(t) or B.search(t): print(p)
