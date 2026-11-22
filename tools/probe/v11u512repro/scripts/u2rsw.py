# 20 random uhdm2rtlil rows x 2 modes, replayed from the harness command lines in the same work directory (output deleted first): pristine, verified, R11U512_OFF=1, R11V512_OFF=1 vs the implementer's binary
import os,re,random,glob,shlex,subprocess,sys,hashlib
S='/tmp/claude-1000/-home-heyfey-git-repos-slang-uhdm/c0e9d6be-dba9-45c9-a681-e7a0c848a435/scratchpad/v512w'
W='/tmp/wt_v11u512'
sys.path.insert(0,'/home/heyfey/git-repos/slang-uhdm/scripts')
import verify_golden as vg
line=[l for l in open(W+'/tools/probe/r11u107repro/canaudit.sh') if l.startswith('FENCED=')][0]
fre=re.compile(r'\b('+'|'.join(map(re.escape,re.findall(r'[A-Za-z0-9_]+',line.split('=',1)[1])))+r')\b')
tests=vg.discover_uhdm2rtlil(None)
names=sorted(n for n in tests if not fre.search(n))
random.seed(512)
pick=random.sample(names,20)
cfgs=[('pris',os.environ['PRIS'],{}),('ver',S+'/v2.bin',{}),('off',S+'/v2.bin',{'R11U512_OFF':'1'}),('offv',S+'/v2.bin',{'R11V512_OFF':'1'}),('impl',os.environ['LAWBIN'],{})]
for n in pick:
    for mode in ('default','testflags'):
        c=glob.glob(f'/tmp/v11u512_v2/uhdm2rtlil/{mode}/{n}-*/cmds.txt')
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
        print(n,mode,' '.join(f'{k}={v}' for k,v in h.items()),'OK' if h['pris']==h['off'] and h['offv']==h['impl'] else 'BAD')
