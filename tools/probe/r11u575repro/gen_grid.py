#!/usr/bin/env python3
"""gen_grid.py <out dir> — writes the pass-575 golden grid (one dut.sv per cell).

Axes: the reader of a value inside a constant function (for stop condition,
for initializer, for step, while, do-while, repeat count, if, case
expression, ternary condition) x what it reads (module parameter, module
localparam, package parameter, formal, literal, a parameter an instance
overrides; for a package function its own package's parameter and another
package's) x the function's home (module, package, interface) x the context
that calls it (a typed localparam initializer `localparam int Q = f(2)`, the
law-519 context; a continuous assignment `assign y = f(2)`, the law-497
context of d01 / c08).
"""
import os, sys

READERS = {
    'fs': ("for (int i = 0; i < {R}; i++) r = r + x;", ''),
    'fi': ("for (int i = {R}; i > 0; i--) r = r + x;", ''),
    'fp': ("for (int i = 0; i < 8; i = i + {R}) r = r + x;", ''),
    'wh': ("while (k < {R}) begin k = k + 1; r = r + x; end", 'k'),
    'dw': ("do begin k = k + 1; r = r + x; end while (k < {R});", 'k'),
    'rp': ("repeat ({R}) r = r + x;", ''),
    'if': ("if ({R} > 2) r = 5; else r = 6;", ''),
    'cs': ("case ({R}) 4: r = 5; 5: r = 7; endcase", ''),
    'tn': ("r = ({R} > 2) ? 5 : 6;", ''),
}

def body(reader, R, ind='  '):
    stmt, k = READERS[reader]
    s = [f"{ind}function automatic int f(int x);",
         f"{ind}  int r;"]
    if k:
        s.append(f"{ind}  int k;")
        s.append(f"{ind}  k = 0;")
    s.append(f"{ind}  r = 0;")
    s.append(f"{ind}  " + stmt.format(R=R))
    s.append(f"{ind}  return r;")
    s.append(f"{ind}endfunction")
    return "\n".join(s)

def use(ctx):
    return "  localparam int Q = f(2);" if ctx == 'P' else "  assign y = f(2);"

def use_q(ctx, q):
    return f"  localparam int Q = {q}f(2);" if ctx == 'P' else f"  assign y = {q}f(2);"

def module_home(reader, read, ctx):
    R = {'mp': 'N', 'lp': 'L', 'pp': 'p::K', 'fm': 'x + 2', 'lt': '4', 'ov': 'N'}[read]
    if read == 'fm':
        R = 'x + 2'
    pkg = "package p;\n  localparam int K = 4;\nendpackage\n" if read == 'pp' else ''
    hdr = "module {name} #(parameter int N = 4)(output int y);\n  localparam int L = 4;\n"
    mod = pkg + hdr.format(name='sub' if read == 'ov' else 'dut') + body(reader, R) + "\n" + use(ctx) + "\n"
    if ctx == 'P':
        mod += "  assign y = 0;\n"
    mod += "endmodule\n"
    if read == 'ov':
        mod += "module dut(output int y);\n  sub #(.N(5)) u(y);\nendmodule\n"
    return mod

def package_home(reader, read, ctx):
    R = {'op': 'K', 'xp': 'q::K2', 'lt': '4'}[read]
    s = ''
    if read == 'xp':
        s += "package q;\n  localparam int K2 = 4;\nendpackage\n"
    s += "package p;\n  localparam int K = 4;\n" + body(reader, R) + "\nendpackage\n"
    s += "module dut(output int y);\n" + use_q(ctx, 'p::') + "\n"
    if ctx == 'P':
        s += "  assign y = 0;\n"
    s += "endmodule\n"
    return s

def iface_home(reader, read, ctx):
    R = {'mp': 'N', 'lp': 'L'}[read]
    s = "interface ifc #(parameter int N = 4)();\n  localparam int L = 4;\n  int y;\n"
    s += body(reader, R) + "\n" + use(ctx) + "\nendinterface\n"
    s += "module dut();\n  ifc u();\nendmodule\n"
    return s

def main():
    out = sys.argv[1]
    cells = {}
    for ctx in ('P', 'C'):
        reads = ('mp', 'lp', 'pp', 'fm', 'lt', 'ov') if ctx == 'P' else ('mp', 'lp', 'pp', 'ov')
        for rd in READERS:
            for r in reads:
                cells[f"{ctx}M/{ctx.lower()}m_{rd}_{r}"] = module_home(rd, r, ctx)
            for r in ('op', 'xp') + (('lt',) if ctx == 'P' else ()):
                cells[f"{ctx}K/{ctx.lower()}k_{rd}_{r}"] = package_home(rd, r, ctx)
            for r in ('mp', 'lp'):
                cells[f"{ctx}I/{ctx.lower()}i_{rd}_{r}"] = iface_home(rd, r, ctx)
    for name, text in cells.items():
        d = os.path.join(out, name)
        os.makedirs(d, exist_ok=True)
        with open(os.path.join(d, 'dut.sv'), 'w') as fh:
            fh.write(f"// pass 575 grid cell {name} (tools/probe/r11u575repro/gen_grid.py)\n" + text)
    print(len(cells))

if __name__ == '__main__':
    main()
