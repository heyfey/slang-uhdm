#!/usr/bin/env python3
# pa.py DUMP LHSNAME: for each param_assign whose Lhs is a parameter named LHSNAME,
# print the parent inst, the Rhs kind and its decompile/value lines.
import sys,re
lines=open(sys.argv[1]).read().split('\n'); name=sys.argv[2]
i=0;out=[]
while i<len(lines):
    l=lines[i]
    m=re.match(r'^(\s*)\\_param_assign:',l)
    if m:
        ind=len(m.group(1)); j=i+1; blk=[]
        while j<len(lines) and (lines[j].strip()=='' or len(lines[j])-len(lines[j].lstrip())>ind): blk.append(lines[j]); j+=1
        txt='\n'.join(blk)
        lhs=re.search(r'\|vpiLhs:\n\s*\\_(\w+): \(([^)]*)\)',txt)
        if lhs and lhs.group(2).split('.')[-1]==name:
            par=re.search(r'\|vpiParent:\n\s*\\_(\w+): ([^,]*)',txt)
            rhs=re.search(r'\|vpiRhs:\n\s*\\_(\w+):',txt)
            vals=[x.strip() for x in blk if re.search(r'\|(vpiDecompile|UINT|INT|BIN|HEX|DEC|vpiSize):',x)][:4]
            print(f"{lhs.group(2)} in {par.group(2) if par else '?'}: rhs={rhs.group(1) if rhs else '?'} {' '.join(vals)}")
        i=j; continue
    i+=1
