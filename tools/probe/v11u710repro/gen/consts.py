#!/usr/bin/env python3
# consts.py <dump>: every fully printed constant: its context chain (relation names and
# parent headers), its value/size/type and whether it holds a vpiTypespec.
import sys,re
lines=open(sys.argv[1]).read().split('\n')
def ind(l): return len(l)-len(l.lstrip(' '))
stack=[]  # (indent, header)
out=[]
for i,l in enumerate(lines):
    s=l.strip()
    if not s: continue
    d=ind(l)
    while stack and stack[-1][0]>=d: stack.pop()
    if s.startswith('\\_'):
        stack.append((d,s))
        if s.startswith('\\_constant:'):
            # children
            j=i+1; body=[]
            while j<len(lines) and lines[j].strip() and ind(lines[j])>d:
                body.append(lines[j]); j+=1
            if not body or not any('vpiSize' in b or 'vpiConstType' in b for b in body): continue
            dd=[b.strip() for b in body if ind(b)==d+2]
            val=[b for b in dd if re.match(r'\|(BIN|UINT|INT|HEX|DEC|STRING|OCT|SCAL):',b)]
            size=[b for b in dd if b.startswith('|vpiSize')]
            ts='TS' if '|vpiTypespec:' in dd else 'noTS'
            par=''
            for k,b in enumerate(body):
                if b.strip()=='|vpiParent:' and ind(b)==d+2: par=body[k+1].strip(); break
            chain=' < '.join(h for _,h in stack[-4:-1][::-1])
            out.append(f"{s} {val} {size} {ts} par={par} || {chain}")
for o in out: print(o)
