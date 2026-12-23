import os,re,random,glob,shlex,subprocess,sys,hashlib
S='/tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v511'
W='/tmp/wt_v11u511'
sys.path.insert(0,'/home/heyfey/git-repos/slang-uhdm/scripts')
import verify_golden as vg
line=[l for l in open(W+'/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
fre=re.compile(r'\b('+'|'.join(map(re.escape,re.findall(r'[A-Za-z0-9_]+',line.split('=',1)[1])))+r')\b')
tests=vg.discover_uhdm2rtlil(None)
names=sorted(n for n in tests if not fre.search(n))
random.seed(5112)
pick=random.sample(names,19)+['tagged_union_matches']
NINE='R11U511_TAGGEDTS_OFF R11U511_ANYPAT_OFF R11U511_TAGCONST_OFF R11U511_PATVARNOBIND_OFF R11U511_MATCHCOND_OFF R11U511_COMPAND_OFF R11U511_PATCASEITEMS_OFF R11U511_TAGVALNAME_OFF R11U511_CAPATCONST_OFF'.split()
cfgs=[('pris',os.environ['PRIS'],{}),('law',S+'/law_v4.bin',{}),('off',S+'/law_v4.bin',{'R11U511_OFF':'1'}),('nine',S+'/law_v4.bin',{k:'1' for k in NINE})]
for n in pick:
    for mode in ('default','testflags'):
        c=glob.glob(f'/tmp/v11u511_u2r_v2/{mode}/{n}-*/cmds.txt')
        c=[x for x in c if os.path.basename(os.path.dirname(x)).rsplit('-',1)[0]==n]
        if not c: print(n,mode,'NOCMD'); continue
        sl=[l for l in open(c[0]) if l.startswith('slang:')]
        if not sl: print(n,mode,'NOSLANG'); continue
        argv=shlex.split(sl[0].split(':',1)[1])
        out=argv[argv.index('-o')+1]
        h={}
        for tag,b,env in cfgs:
            try: os.unlink(out)
            except FileNotFoundError: pass
            e=dict(os.environ); e.update(env)
            subprocess.run([b]+argv[1:],cwd=tests[n][0],env=e,capture_output=True,timeout=300)
            h[tag]=hashlib.md5(open(out,'rb').read()).hexdigest()[:8] if os.path.exists(out) else 'none'
        print(n,mode,' '.join(f'{k}={v}' for k,v in h.items()),'OK' if h['pris']==h['off']==h['nine'] else 'BAD', 'law==pris' if h['law']==h['pris'] else 'law!=pris')
