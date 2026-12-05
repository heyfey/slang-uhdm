# unbound_pkg_refs.py <dump>... : per uhdm-dump text, the number of ref_obj
# objects (printed in full) whose name reads a package symbol (`p::`, or `W`)
# and that carry no vpiActual: the kept trees.  A count from a dump, a guide
# only (the dump prints some shared objects twice).
import sys,re
def count(f):
    lines=open(f).read().split('\n'); n=0
    for i,l in enumerate(lines):
        m=re.match(r'^(\s*)\\_ref_obj: \(([^)]*)\)',l)
        if not m: continue
        ind=len(m.group(1)); name=m.group(2)
        if not ('p::' in name or re.search(r'(^|\.)W$',name)): continue
        # block: following lines with indentation > ind
        act=False; nm=None
        for j in range(i+1,len(lines)):
            s=lines[j]; k=len(s)-len(s.lstrip())
            if k<=ind: break
            if k==ind+2 and s.strip().startswith('|vpiActual:'): act=True
            if k==ind+2 and s.strip().startswith('|vpiName:'): nm=s.strip()
        if nm is None: continue   # a reference print, not the object
        if not act: n+=1
    return n
print(' '.join(str(count(f)) for f in sys.argv[1:]))
