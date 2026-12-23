#!/usr/bin/env python3
"""predict.py <root>... : list source files whose module/interface/program
header holds a non-ANSI port with an explicit name (`.X(expr)`), the shape the
three laws of pass 558 read.  Every path list goes through scripts/fence.py's
filter BEFORE a file is opened.  Prints `<path>\t<faces>` where faces are
bare / sel / concat / multi (several ports on one name)."""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', '..', '..', 'scripts'))
from fence import fenced  # noqa: E402

EXT = ('.sv', '.v', '.svh', '.vh')
HDR = re.compile(r'\b(module|macromodule|interface|program)\b\s+(?:automatic\s+|static\s+)?'
                 r'[\\A-Za-z_][^\s(#;]*\s*(#\s*\((?:[^()]|\([^()]*\))*\)\s*)?\(', re.S)
PORT = re.compile(r'\.\s*([\\A-Za-z_][^\s(]*)\s*\(\s*(\{[^}]*\}|[^()]*?)\s*\)', re.S)


def strip_comments(t):
    t = re.sub(r'/\*.*?\*/', ' ', t, flags=re.S)
    return re.sub(r'//[^\n]*', ' ', t)


def header_ports(t):
    for m in HDR.finditer(t):
        i = m.end()
        depth, j = 1, i
        while j < len(t) and depth:
            if t[j] == '(':
                depth += 1
            elif t[j] == ')':
                depth -= 1
            j += 1
        yield t[i:j - 1]


def main():
    paths = []
    for root in sys.argv[1:]:
        for d, _, fs in os.walk(root):
            for f in fs:
                if f.endswith(EXT):
                    p = os.path.join(d, f)
                    if not fenced(p):
                        paths.append(p)
    for p in sorted(paths):
        try:
            t = strip_comments(open(p, errors='replace').read())
        except OSError:
            continue
        faces = set()
        for h in header_ports(t):
            names = {}
            for pm in PORT.finditer(h):
                e = pm.group(2).strip()
                if not e:
                    continue
                if e.startswith('{'):
                    faces.add('concat')
                    ids = re.findall(r'[\\A-Za-z_][\w$]*', e)
                elif '[' in e:
                    faces.add('sel')
                    ids = [e.split('[')[0].strip()]
                else:
                    faces.add('bare')
                    ids = [e]
                for n in ids:
                    names[n] = names.get(n, 0) + 1
            if any(v > 1 for v in names.values()):
                faces.add('multi')
        if faces:
            print('%s\t%s' % (p, ','.join(sorted(faces))))


if __name__ == '__main__':
    main()
