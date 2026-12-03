#!/usr/bin/env python3
"""The fence filter: drops every line that names a fenced test (tests/FENCED.md),
by word boundary, and never prints a fenced name. Use it wherever a list of
tests, rows or paths is built from a corpus tree or a sweep csv, BEFORE any
file is opened and before anything is printed:

    cut -d, -f1 /tmp/sweep/surelog.csv | python3 scripts/fence.py > names.txt
    python3 scripts/fence.py --count < some_list.txt      # how many lines it would drop

As a module: `from fence import fenced` (fenced(text) -> bool). The names are
read from the FENCED= line of tools/probe/r11u107repro/canaudit.sh, the one
place that spells them for machines.
"""
import os
import re
import sys

_SRC = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                    'tools', 'probe', 'r11u107repro', 'canaudit.sh')
with open(_SRC) as _f:
    _LINE = next(l for l in _f if l.startswith('FENCED='))
_NAMES = sorted(set(re.findall(r'[A-Za-z0-9_]+', _LINE.split('=', 1)[1])), key=len, reverse=True)
_RX = re.compile(r'(?<![A-Za-z0-9_])(' + '|'.join(re.escape(n) for n in _NAMES) + r')(?![A-Za-z0-9_])')


def fenced(text):
    """True when `text` names a fenced test."""
    return bool(_RX.search(text))


if __name__ == '__main__':
    dropped = 0
    for line in sys.stdin:
        if fenced(line):
            dropped += 1
        elif '--count' not in sys.argv[1:]:
            sys.stdout.write(line)
    if '--count' in sys.argv[1:]:
        print(dropped)
