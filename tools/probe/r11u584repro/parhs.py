#!/usr/bin/env python3
# parhs.py <uhdm-dump text> <parameter name>: print the vpiRhs subtree of every
# param_assign whose Lhs names the parameter, tagged by listing (ALLPKG, TOPPKG,
# ALLMOD, TOPMOD); the weaklyReferenced tail is skipped.
import sys, re
lines = open(sys.argv[1]).read().split('\n')
name = sys.argv[2]
view = 'PRE'
out = []
i = 0
while i < len(lines):
    l = lines[i]
    if '|uhdmallPackages:' in l: view='ALLPKG'
    elif '|uhdmtopPackages:' in l: view='TOPPKG'
    elif '|uhdmallModules:' in l: view='ALLMOD'
    elif '|uhdmtopModules:' in l: view='TOPMOD'
    elif l.startswith('\\_weaklyReferenced'): view='WEAK'
    m = re.match(r'^(\s*)\\_param_assign:', l)
    if m and view != 'WEAK':
        ind = len(m.group(1))
        j = i+1
        block = []
        while j < len(lines):
            lj = lines[j]
            k = len(lj) - len(lj.lstrip(' '))
            if lj.strip()=='' or (k <= ind and not lj.startswith(' '*(ind+1))):
                break
            block.append(lj)
            j += 1
        txt='\n'.join(block)
        # Lhs name
        lm = re.search(r'\|vpiLhs:\n\s*\\_parameter: \(([^)]*)\)', txt)
        if lm and (lm.group(1).endswith('.'+name) or lm.group(1).endswith('::'+name)):
            # rhs subtree
            rs = txt.split('|vpiRhs:')[1].split('|vpiLhs:')[0] if '|vpiRhs:' in txt else '<no rhs>'
            rs = re.sub(r'file:[^,]*, ', '', rs)
            out.append('['+view+' '+lm.group(1)+']'+rs.rstrip())
        i = j
        continue
    i += 1
print('\n'.join(out))
