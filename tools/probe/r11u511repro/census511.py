#!/usr/bin/env python3
"""List rows (all four stages) whose sources mention `tagged`; fenced names dropped before any open."""
import os, re, csv, glob, sys
# census511.py <control sweep dir>: run from anywhere; corpora from MAIN
# (default: this checkout; MAIN=<checkout> for a worktree without the
# uhdm2rtlil corpus) and SVTESTS_ROOT.  Prints stage, row, mode, status, strict.
REPO=os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
MAIN=os.environ.get('MAIN', REPO)
SVT=os.environ.get('SVTESTS_ROOT', '')
CTL=sys.argv[1]
fl=[l for l in open(REPO+'/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
FENCED=set(re.findall(r'[A-Za-z0-9_]+', fl.split('=',1)[1]))
def fenced(s): return any(re.search(r'\b'+re.escape(f)+r'\b', s) for f in FENCED)
PAT=re.compile(rb'\btagged\b')
def hit(files):
    for f in files:
        if fenced(f): continue
        try:
            if PAT.search(open(f,'rb').read()): return True
        except OSError: pass
    return False
def srcs(d):
    out=[]
    for root,ds,fs in os.walk(d):
        ds[:]=[x for x in ds if not fenced(x)]
        out+= [os.path.join(root,f) for f in fs if f.endswith(('.v','.sv','.svh','.vh'))]
    return out
SL=MAIN+'/third_party/Surelog'
for r in csv.DictReader(open(CTL+'/surelog.csv')):
    n=r['name']
    if fenced(n): continue
    for root in (SL+'/tests', SL+'/third_party/tests'):
        d=os.path.join(root,n)
        if os.path.isdir(d):
            if hit(srcs(d)): print('surelog',n,r['mode'],r['status'],r['strict'],sep='\t')
            break
for r in csv.DictReader(open(CTL+'/uhdm2rtlil.csv')):
    n=r['name']
    if fenced(n): continue
    d=MAIN+'/third_party/uhdm2rtlil/test/'+n
    if os.path.isdir(d) and hit(srcs(d)): print('uhdm2rtlil',n,r['mode'],r['status'],r['strict'],sep='\t')
for r in csv.DictReader(open(CTL+'/svtests.csv')):
    c=r['case']
    if fenced(c): continue
    f=SVT+'/tests/'+c
    if hit([f]): print('svtests',c,'-',r['status'],r['strict'],sep='\t')
for r in csv.DictReader(open(CTL+'/probe.csv')):
    c=r['case']
    if fenced(c): continue
    for base in (REPO+'/tests/probe/', REPO+'/tools/probe/'):
        d=base+c
        if os.path.isdir(d):
            if hit(srcs(d)): print('probe',c,'-',r['status'],r['strict'],sep='\t')
            break
