import os, re, sys
# rvspan.py <grid out dir> <cells dir>: per cell, the written return type range per function line, and the return var span in g/p/n dumps
gd, cd = sys.argv[1], sys.argv[2]
def rvs(dump):
    if not os.path.exists(dump): return None
    L = open(dump).read().split("\n"); r=[]
    for i,l in enumerate(L):
        if l.strip()=="|vpiReturn:" and i+1<len(L):
            m = re.search(r"\\_(\w+): (\(.*?\))?,? ?line:(\d+):(\d+), endln:(\d+):(\d+)", L[i+1])
            if m: r.append("%s@%s:%s-%s:%s" % (m.group(1).replace("_var","").replace("_typespec","ts"), m.group(3),m.group(4),m.group(5),m.group(6)))
            else: r.append(L[i+1].strip()[:40])
    return sorted(set(r))
for c in sorted(os.listdir(gd)):
    cell = c.split("_",1)[1]
    src = open(os.path.join(cd, cell, "dut.sv")).read().split("\n")
    wr=[]
    for ln,l in enumerate(src,1):
        m = re.search(r"function (.*?)\s*(\bf\d|c\d::f\d)\(", l)
        if m:
            s=m.start(1)+1; t=m.group(1).rstrip()
            if "//" in l[m.start(1):]: pass
            wr.append("%d:%d-%d:%d" % (ln, s, ln, s+len(t)) if t else "%d:none"%ln)
        elif re.search(r"function (.*)$", l) and "(" not in l.split("function",1)[1]:
            m=re.search(r"function (.*)$", l); s=m.start(1)+1; t=m.group(1)
            t2=t.split("//")[0].rstrip()
            wr.append("%d:%d-%d:%d(nl)" % (ln, s, ln, s+len(t2)))
    g,p,n = [rvs(os.path.join(gd,c,x+".dump")) for x in "gpn"]
    tag = "G=P=N" if g==p==n else ("G=N" if g==n else ("G=P" if g==p else "ALLDIFF"))
    print(cell, "written=",",".join(wr), "g=",g, "" if g==p else "p=%s"%p, "" if g==n else "n=%s"%n, tag)
