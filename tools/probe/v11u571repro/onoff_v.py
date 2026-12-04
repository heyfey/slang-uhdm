#!/usr/bin/env python3
"""onoff_v.py — the verifier's on/off scan of pass 571: r11u571repro/onoff.py
with the switch named on the command line (default R11V571_OFF, i.e. where
the verifier fixes change the bytes; R11U571_OFF drops the whole pass).

    SLANG_UHDM=<frozen binary> onoff_v.py --workdir <dir> [--off VAR] [--jobs N] [--corpus ...]
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(os.path.dirname(HERE), 'r11u571repro'))
import onoff  # noqa: E402

OFF = 'R11V571_OFF'
if '--off' in sys.argv:
    i = sys.argv.index('--off')
    OFF = sys.argv[i + 1]
    del sys.argv[i:i + 2]

def run(job, binary, workdir, timeout):
    import hashlib
    import subprocess
    key, cwd, args = job
    w = os.path.join(workdir, hashlib.sha1(key.encode()).hexdigest()[:16])
    os.makedirs(w, exist_ok=True)
    res = []
    for tag, env in (('on', dict(os.environ)), ('off', dict(os.environ, **{OFF: '1'}))):
        o = os.path.join(w, tag + '.uhdm')
        if os.path.exists(o):
            os.unlink(o)
        try:
            subprocess.run([binary] + args + ['-o', o], cwd=cwd, env=env, capture_output=True,
                           timeout=timeout)
        except subprocess.TimeoutExpired:
            return key, 'TIMEOUT'
        res.append(onoff.md5(o))
    for tag in ('on', 'off'):
        try:
            os.unlink(os.path.join(w, tag + '.uhdm'))
        except FileNotFoundError:
            pass
    return key, 'same' if res[0] == res[1] else 'DIFF'


onoff.run = run
if __name__ == '__main__':
    onoff.main()
