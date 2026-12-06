#!/usr/bin/env python3
"""dumpdiff.py <uhdm dir of a check_probe run> <out dir> <case>...

For each probe case: dump golden (the cached Surelog database) and ours (the
check_probe workdir's <case>.uhdm) with uhdm-dump and write <out>/<case>.diff
(LHS `-` golden, RHS `+` ours) and the golden dump <out>/<case>.g."""
import os
import subprocess
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..', 'scripts'))
import check_probe as cp  # noqa: E402
import verify_golden as vg  # noqa: E402

DUMP = os.path.join(os.path.dirname(vg.UHDM_CMP), 'uhdm-dump')


def dump(p):
    out = subprocess.run([DUMP, p], capture_output=True, text=True).stdout
    return '\n'.join(out.splitlines()[1:]) + '\n'


def main():
    wd, od = sys.argv[1], sys.argv[2]
    os.makedirs(od, exist_ok=True)
    for rel in sys.argv[3:]:
        hit = vg.cache_load(cp.cache_dir(rel))
        if not hit or not hit[1]:
            print('NOGOLDEN', rel)
            continue
        flat = rel.replace('/', '__')
        ours = os.path.join(wd, flat + '.uhdm')
        g, o = os.path.join(od, flat + '.g'), os.path.join(od, flat + '.o')
        with open(g, 'w') as f:
            f.write(dump(hit[1]))
        with open(o, 'w') as f:
            f.write(dump(ours) if os.path.exists(ours) else '')
        d = subprocess.run(['diff', '-u', g, o], capture_output=True, text=True).stdout
        with open(os.path.join(od, flat + '.diff'), 'w') as f:
            f.write(d)
        if not os.environ.get("KEEP"):
            os.unlink(o)


if __name__ == '__main__':
    main()
