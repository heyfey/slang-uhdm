import sys,re
# print def-view (allModules) gen_region begin stmt kinds from a dump
def regions(path):
    out=[]; lines=open(path).read().split('\n'); view=None
    for i,l in enumerate(lines):
        if l.startswith('|uhdmallModules'): view='D'
        elif l.startswith('|uhdmtopModules'): view='E'
        elif l.startswith('\\_weaklyReferenced'): view=None
        m=re.match(r'^( *)\\_gen_region:',l)
        if m and view:
            ind=len(m.group(1)); items=[]
            # begin at ind+2, its stmts at ind+4 '\_'
            for l2 in lines[i+1:]:
                m2=re.match(r'^( *)[\\|]',l2)
                if not m2 or len(m2.group(1))<=ind: break
                if len(m2.group(1))==ind+4 and l2.strip().startswith('\\_'):
                    k=l2.strip()[2:].split(':')[0]; ln=re.search(r'line:(\d+)',l2)
                    items.append(k+('@'+ln.group(1) if ln else ''))
                if len(m2.group(1))==ind+2 and l2.strip().startswith('\\_') and 'gen_region' not in l2 and 'module_inst' not in l2:
                    items.append('['+l2.strip()[2:].split(':')[0]+']')
            out.append(view+':'+' '.join(items))
    return out
for c in sys.argv[1:]:
    print(c.split('/')[-1], 'G', regions(c+'/golden.dump'))
    print(c.split('/')[-1], 'O', regions(c+'/ours.dump'))
