# stamps.py WORKDIR...: per grid workdir, the golden-only ref_typespec blocks under an operation in dump.diff (golden <), and the other diff lines.
import sys,re,os
# for a grid workdir: golden-only ref_typespec blocks under an operation (removed in diff), and remaining diff lines
for w in sys.argv[1:]:
    d=os.path.join(w,'dump.diff')
    if not os.path.exists(d): print(os.path.basename(w),'n/a'); continue
    L=open(d).read().split('\n')
    stamps=[];rest=0;i=0
    while i<len(L):
        l=L[i]
        if l.startswith('< ') and l.strip()=='< |vpiTypespec:'.strip() or (l.startswith('<') and l[1:].strip()=='|vpiTypespec:'):
            if i+3<len(L) and 'ref_typespec' in L[i+1] and '_operation' in L[i+3]:
                m=re.search(r'line:(\d+:\d+)',L[i+3]); stamps.append(m.group(1) if m else '?'); i+=7; continue
        if l[:1] in '<>': rest+=1
        i+=1
    print(os.path.basename(w),'stamps=%d'%len(stamps),','.join(stamps),'other_diff_lines=%d'%rest)
