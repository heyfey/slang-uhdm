#!/usr/bin/env python3
# offcheck.py <out tag> <jobs> <mode d|e> <ENV=1 ...> < list of case dirs
# For each case dir: run the pristine binary and the patched binary with the
# given environment (in the case's own directory, `dut.sv --single-unit
# --nobuiltin` as check_probe.py does, plus --elabuhdm for mode e) and compare
# the two databases byte for byte.  Each worker overwrites its own pair of
# output files.  Prints DIFF lines and a final count.
import os, sys, subprocess, multiprocessing, filecmp
S = os.environ['SCRATCH']
PRISTINE = os.environ['PRISTINE']
PATCHED = os.environ['PATCHED']
tag, jobs, mode = sys.argv[1], int(sys.argv[2]), sys.argv[3]
envs = dict(a.split('=', 1) for a in sys.argv[4:])
flags = ['dut.sv', '--single-unit', '--nobuiltin'] + (['--elabuhdm'] if mode == 'e' else [])
wd = os.path.join(S, 'off_' + tag)
os.makedirs(wd, exist_ok=True)


def one(d):
    me = multiprocessing.current_process().name.split('-')[-1]
    a = os.path.join(wd, f'w{me}.p.uhdm')
    b = os.path.join(wd, f'w{me}.u.uhdm')
    for f in (a, b):
        open(f, 'w').close()
    e2 = dict(os.environ)
    e2.update(envs)
    ra = subprocess.run([PRISTINE] + flags + ['-o', a], cwd=d, stdout=subprocess.DEVNULL,
                        stderr=subprocess.DEVNULL, timeout=600).returncode
    rb = subprocess.run([PATCHED] + flags + ['-o', b], cwd=d, env=e2, stdout=subprocess.DEVNULL,
                        stderr=subprocess.DEVNULL, timeout=600).returncode
    same = ra == rb and filecmp.cmp(a, b, shallow=False)
    return d, same, ra, rb, os.path.getsize(a) > 0


if __name__ == '__main__':
    cases = [l.strip() for l in sys.stdin if l.strip()]
    n = diff = nodb = 0
    with multiprocessing.Pool(jobs) as p:
        for d, same, ra, rb, has in p.imap_unordered(one, cases, chunksize=8):
            n += 1
            if not has:
                nodb += 1
            if not same:
                diff += 1
                print(f'DIFF {d} rc={ra}/{rb}', flush=True)
    print(f'cases={n} diff={diff} nodb={nodb} env={envs} mode={mode}', flush=True)
