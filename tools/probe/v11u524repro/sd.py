import sys, os, subprocess
sys.path.insert(0, '/home/heyfey/git-repos/slang-uhdm/scripts')
import check_probe as cp, verify_golden as vg
cp.ROOT = os.environ['W'] + '/gridroot'
for rel in sys.argv[1:]:
    g = vg.cache_load(cp.cache_dir(rel))[1]
    print('=====', rel, g)
    for tag in ('pris', 'law1'):
        o = f'/tmp/v11u524_drive/{tag}/p/' + rel.replace('/', '__') + '.uhdm'
        c = subprocess.run([os.environ['UHDM_CMP'], g, o], capture_output=True, text=True)
        s = subprocess.run([os.environ['STRICT_CMP'], '--max', '4', g, o], capture_output=True, text=True)
        print('--', tag, 'cmp rc', c.returncode, (c.stdout.strip().splitlines() or [''])[0][:200])
        print('\n'.join(s.stdout.strip().splitlines()[:14]))
