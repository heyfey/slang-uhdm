#!/usr/bin/env python3
"""Grid UU of pass 853: every unbased unsized literal ('0 '1 'x 'z) at every
non-integral target in every context. Writes cases/UU/<lit>_<target>_<ctx>/dut.sv
under the directory given (default: this script's directory).

    gen_uu.py [<pass dir>]
"""
import os
import sys

LITS = {'u0': "'0", 'u1': "'1", 'ux': "'x", 'uz': "'z"}
# target name -> (declaration prefix of the type, extra items before the module)
TARGETS = {
    'real': ('real', ''),
    'sreal': ('shortreal', ''),
    'rtime': ('realtime', ''),
    'str': ('string', ''),
    'ev': ('event', ''),
    'cls': ('C', 'class C; endclass\n'),
    'ch': ('chandle', ''),
    'ua': ('int', ''),       # unpacked array: int a[2]
    'us': ('s_t', 'typedef struct { int x; int y; } s_t;\n'),
    'aa': ('int', ''),       # associative array: int a[int]
    'q': ('int', ''),        # queue: int a[$]
}
DIM = {'ua': '[2]', 'aa': '[int]', 'q': '[$]'}


def decl(t, name):
    return '%s %s%s' % (TARGETS[t][0], name, DIM.get(t, ''))


def body(t, ctx, L):
    d = decl(t, 'a')
    if ctx == 'ca':
        return 'module top;\n  %s;\n  assign a = %s;\nendmodule\n' % (d, L)
    if ctx == 'vi':
        return 'module top;\n  %s = %s;\nendmodule\n' % (d, L)
    if ctx == 'pa':
        return 'module top;\n  %s;\n  initial a = %s;\nendmodule\n' % (d, L)
    if ctx == 'port':
        return ('module sub(input %s);\nendmodule\nmodule top;\n  sub u(.p(%s));\nendmodule\n'
                % (decl(t, 'p'), L))
    if ctx == 'param':
        return 'module top;\n  parameter %s = %s;\nendmodule\n' % (decl(t, 'P'), L)
    if ctx == 'farg':
        return ('module top;\n  function automatic int f(%s);\n    return 1;\n  endfunction\n'
                '  int y;\n  initial y = f(%s);\nendmodule\n' % (decl(t, 'x'), L))
    if ctx == 'ret':
        if t in DIM or t == 'us':   # an unpacked return type needs a typedef
            return None
        return ('module top;\n  function automatic %s f();\n    return %s;\n  endfunction\n'
                '  %s;\n  initial a = f();\nendmodule\n' % (TARGETS[t][0], L, d))
    if ctx == 'cond':
        return ('module top;\n  logic c;\n  %s;\n  %s;\n  initial a = c ? %s : b;\nendmodule\n'
                % (d, decl(t, 'b'), L))
    if ctx == 'cmp':
        return 'module top;\n  %s;\n  logic y;\n  assign y = (a == %s);\nendmodule\n' % (d, L)
    raise ValueError(ctx)


CTXS = ['ca', 'vi', 'pa', 'port', 'param', 'farg', 'ret', 'cond', 'cmp']


def main():
    root = sys.argv[1] if len(sys.argv) > 1 else os.path.dirname(os.path.abspath(__file__))
    n = 0
    for lk, L in LITS.items():
        for t, (_, pre) in TARGETS.items():
            for ctx in CTXS:
                b = body(t, ctx, L)
                if b is None:
                    continue
                d = os.path.join(root, 'cases', 'UU', '%s_%s_%s' % (lk, t, ctx))
                os.makedirs(d, exist_ok=True)
                with open(os.path.join(d, 'dut.sv'), 'w') as f:
                    f.write(pre + b)
                n += 1
    print(n, 'cells')


if __name__ == '__main__':
    main()
