#!/usr/bin/env python3
"""onoff.py <repo> <off sweep workdir> <on sweep workdir>

The on/off scan of pass 610: every database of the probe, surelog and
uhdm2rtlil stages that differs between two sweeps of the same rows (off =
the pristine binary or the law switched off, on = the law), and for each
moved database the references whose target moved: a moved reference is
TOWARD golden when its new target is golden's, AWAY when its old target was
golden's, OTHER otherwise.  A pair uhdm-cmp does not read equal has no record
dump: it is listed as NOT_STRICT_COMPARABLE for a reading of the dumps.
"""
import glob, hashlib, os, re, subprocess, sys, tempfile

repo, off, on = sys.argv[1:4]
sys.path.insert(0, os.path.join(repo, 'scripts'))
import check_probe as cp  # noqa: E402
strict = os.path.join(repo, 'build', 'uhdm-strictcmp')


def md5(p):
    with open(p, 'rb') as f:
        return hashlib.md5(f.read()).hexdigest()


def rows():
    for p in sorted(glob.glob(os.path.join(on, 'probe', '*.uhdm'))):
        b = os.path.basename(p)
        o = os.path.join(off, 'probe', b)
        rel = b[:-5].replace('__', '/')
        yield 'probe ' + rel, o, p, lambda rel=rel: cp.vg.cache_load(cp.cache_dir(rel))
    for c in ('surelog', 'uhdm2rtlil'):
        for p in sorted(glob.glob(os.path.join(on, c, '*', '*', 'slang.uhdm'))):
            d = os.path.dirname(p)
            rel = os.path.relpath(d, os.path.join(on, c))
            o = os.path.join(off, c, rel, 'slang.uhdm')
            def g(d=d):
                with open(os.path.join(d, 'cmds.txt')) as f:
                    m = re.search(r'golden cache hit (\S+?)\)', f.readline())
                return (None, os.path.join(m.group(1), 'golden.uhdm')) if m else None
            yield c + ' ' + rel, o, p, g


def refs(golden, ours):
    with tempfile.TemporaryDirectory() as t:
        a, b = os.path.join(t, 'a'), os.path.join(t, 'b')
        subprocess.run([strict, '--dump-a', a, '--dump-b', b, golden, ours],
                       capture_output=True, timeout=600)
        if not os.path.exists(b):
            return None, None
        def rd(f):
            out = []
            for l in open(f):
                x = l.rstrip('\n').split('\t')
                if len(x) > 5 and x[-1]:
                    out.append((x[1], x[4], x[6] + ':' + x[7], x[-1]))
            return out
        return rd(a), rd(b)


moved = 0
total = 0
for name, o, p, gfun in rows():
    total += 1
    if not os.path.exists(o):
        print('NO_OFF', name)
        continue
    if md5(o) == md5(p):
        continue
    moved += 1
    hit = gfun()
    g = hit[1] if hit else None
    if not g or not os.path.exists(g):
        print('MOVED', name, 'NO_GOLDEN')
        continue
    ga, ob = refs(g, o)
    _, nb = refs(g, p)
    if ob is None or nb is None or len(ob) != len(nb) or len(ga) != len(nb):
        print('MOVED', name, 'NOT_STRICT_COMPARABLE')
        continue
    tw = aw = ot = 0
    for x, y, z in zip(ga, ob, nb):
        if y[3] == z[3]:
            continue
        if z[3] == x[3]:
            tw += 1
        elif y[3] == x[3]:
            aw += 1
            print('   AWAY', name, z[0], z[1], z[2], 'A=' + x[3], 'off=' + y[3], 'on=' + z[3])
        else:
            ot += 1
            print('   OTHER', name, z[0], z[1], z[2], 'A=' + x[3], 'off=' + y[3], 'on=' + z[3])
    print('MOVED', name, 'toward=%d away=%d other=%d' % (tw, aw, ot))
print('rows=%d moved=%d' % (total, moved))
