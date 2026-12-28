#!/usr/bin/env python3
"""The search of pass 853 (item 6): the sites of the exporter's sources where
an access assumes what the line does not test.

  A  `<v>.integer()` / `.real()` / `.shortReal()` / `.elements()` / `.str()`
     on a ConstantValue whose alternative no test of the same receiver
     (`isInteger()`, `isReal()`, `isShortReal()`, `isUnpacked()`,
     `isString()`, `bad()`, ...) precedes within the window.
  B  an overloaded `&&` / `||` (slang's logic_t operators: both operands are
     evaluated, no short-circuit) whose right operand is an SVInt or logic_t
     comparison: the guard on its left does not guard it.
  C  `.at(` on a container.

    scan_get.py <repository root> [--window N]

One line per site: <class> <file>:<line> <receiver> | <text>. The README of
the pass reads every line.
"""
import os
import re
import sys

ACC = re.compile(r'([A-Za-z_][\w]*(?:(?:\.|->)[A-Za-z_]\w*(?:\(\))?)*)\s*\.\s*(integer|real|shortReal|elements|str)\(\)')
GUARD = {'integer': ('isInteger', 'integer'), 'real': ('isReal', 'real'),
         'shortReal': ('isShortReal', 'shortReal'), 'elements': ('isUnpacked', 'elements', 'size'),
         'str': ('isString', 'str')}
# a comparison of SVInts or logic_t values, right of && or || with no (bool) cast
CMP = re.compile(r'(&&|\|\|)\s*(?!\(bool\))(?!!)[^;&|()]*\.(integer\(\)|getLiteralValue\(\))[^;&|]*?(==|!=|<=|>=|<|>)[^=]')


def scan(path, window):
    lines = open(path, errors='replace').read().split('\n')
    out = []
    for i, l in enumerate(lines):
        code = l.split('//', 1)[0]
        for m in ACC.finditer(code):
            recv, what = m.group(1), m.group(2)
            if recv.endswith('getValue()') or recv.endswith('getConstant()') or recv in ('ps', 'p'):
                pass
            names = GUARD[what]
            ctx = '\n'.join(lines[max(0, i - window):i + 1])
            ok = any(re.search(re.escape(recv) + r'\s*\.\s*' + g + r'\(\)', ctx[:ctx.rfind(m.group(0))] if g == what else ctx)
                     for g in names if g != what)
            if not ok:
                out.append(('A', i + 1, recv + '.' + what, l.strip()))
        if CMP.search(code):
            out.append(('B', i + 1, '', l.strip()))
        if '.at(' in code:
            out.append(('C', i + 1, '', l.strip()))
    return out


def main():
    root = sys.argv[1]
    window = int(sys.argv[3]) if len(sys.argv) > 3 and sys.argv[2] == '--window' else 40
    files = [os.path.join('src', f) for f in sorted(os.listdir(os.path.join(root, 'src')))
             if f.endswith(('.cpp', '.h'))] + ['uhdm_main.cpp']
    for f in files:
        for cls, n, recv, text in scan(os.path.join(root, f), window):
            print('%s %s:%d %s | %s' % (cls, f, n, recv, text[:160]))


if __name__ == '__main__':
    main()
