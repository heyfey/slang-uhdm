import sys,re
txt=open(sys.argv[1]).read()
m=re.search(r'LHS:\n(.*?)\nRHS:\n(.*)',txt,re.S)
if not m: print('-'); sys.exit()
L,R=m.group(1).split('\n'),m.group(2).split('\n')
kind=next((l.split(':')[0].strip() for l in L if re.match(r'\w+: ',l)),'?')
n=lambda s: re.sub(r', id:\d+','',s)
Ls,Rs=[n(x) for x in L],[n(x) for x in R]
ol=[x for x in Ls if x not in Rs and x.strip().startswith('|')]
orr=[x for x in Rs if x not in Ls and x.strip().startswith('|')]
if ol: print(kind+':'+ol[0].strip().split(':')[0]+':golden-only')
elif orr: print(kind+':'+orr[0].strip().split(':')[0]+':ours-only')
else: print(kind+':struct')
