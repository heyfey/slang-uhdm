#!/usr/bin/env python3
"""gen.py <out dir>: the verifier grid of pass 824: never-instantiated
definitions with interface ports, by kind, port form, parameters, reader and
context.  One directory per cell with dut.sv and TOP."""
import os, sys

out = sys.argv[1]

IFC = """interface sub;
  logic q;
endinterface

interface ifc #(parameter int W = 4, parameter int N = 2);
  typedef logic [W-1:0] t;
  logic [W-1:0] d;
  logic v;
  logic clk;
  sub s ();
  modport mon(input d, input v, input clk);
endinterface

interface nif (ifc.mon x);
  logic v;
  logic [3:0] d;
  logic clk;
  assign v = x.v;
endinterface
"""

# port form -> (ANSI port text, M (how the port is read), leaf port text,
#               non-ANSI: (name, body declaration) or None)
PORTS = {
    'mp':      ('ifc.mon m', 'm', 'ifc.mon m', None),
    'plain':   ('ifc m', 'm', 'ifc m', None),
    'arr':     ('ifc.mon m [2]', 'm[0]', 'ifc.mon m [2]', None),
    'gen':     ('interface m', 'm', 'interface m', None),
    'genmp':   ('interface.mon m', 'm', 'interface.mon m', None),
    'nested':  ('nif m', 'm', 'nif m', None),
    'two':     ('ifc.mon m, sub n, output logic o2', 'm', 'ifc.mon m', None),
    'nonansi': (None, 'm', 'ifc.mon m', 'ifc.mon m;'),
    'nonansid': (None, 'm', 'ifc m', 'ifc m;'),
}

PARAMS = {
    'none': ('', ''),
    'uval': ('parameter int P', '.P(1)'),
    'utype': ('parameter type T', '.T(logic)'),
    'uarr': ('parameter int A [2]', ".A('{1, 2})"),
    'def': ('parameter int P = 8', ''),
    'rdport': ('parameter int W2 = $bits(m.d)', ''),
}

def reader(r, M):
    """-> (extra ANSI ports, extra non-ANSI port names, body declarations, body)"""
    if r == 'ca':
        return '', '', '', f'  assign o = {M}.v;\n'
    if r == 'alw':
        return '', '', '', f'  always_comb o = {M}.v;\n'
    if r == 'alff':
        return '', '', '', f'  always_ff @(posedge {M}.clk) o <= {M}.v;\n'
    if r == 'genif':
        return '', '', '', (f'  if ({M}.W > 2) begin : g\n    assign o = {M}.v;\n'
                            f'  end else begin : h\n    assign o = 1\'b0;\n  end\n')
    if r == 'genfor':
        return '', '', '', (f'  for (genvar i = 0; i < {M}.N; i++) begin : g\n'
                            f'    logic x;\n    assign x = {M}.d[i];\n  end\n'
                            f'  assign o = {M}.v;\n')
    if r == 'porttype':
        return (f', output logic [$bits({M}.d)-1:0] q', ', q',
                f'  output logic [$bits({M}.d)-1:0] q;\n',
                f'  assign q = {M}.d;\n  assign o = {M}.v;\n')
    if r == 'vartype':
        return '', '', '', (f'  logic [$bits({M}.d)-1:0] x;\n  assign x = {M}.d;\n'
                            f'  assign o = x[0];\n')
    if r == 'func':
        return '', '', '', (f'  function automatic logic f();\n    return {M}.v;\n'
                            f'  endfunction\n  assign o = f();\n')
    if r == 'sub':
        return '', '', '', '  leaf u (.m(m), .o(o));\n'
    if r == 'assert':
        return '', '', '', (f'  assert property (@(posedge {M}.clk) {M}.v |-> {M}.v);\n'
                            f'  assign o = {M}.v;\n')
    if r == 'tdef':
        return '', '', '', (f'  typedef {M}.t lt;\n  lt x;\n  assign x = {M}.d;\n'
                            f'  assign o = x[0];\n')
    if r == 'hier2':
        return '', '', '', f'  assign o = {M}.s.q;\n'
    if r == 'lparam':
        return '', '', '', f'  localparam int L = {M}.W;\n  assign o = {M}.d[L-1];\n'
    if r == 'none':
        return '', '', '', "  assign o = 1'b0;\n"
    if r == 'mpexpr':
        return '', '', '', f"  modport x(output o, input .pe({M}.v));\n  assign o = {M}.v;\n"
    raise KeyError(r)

def dut(kind, port, par, rd, ctx, ifcov=''):
    pa, M, leafp, nonansi = PORTS[port]
    pdecl, pover = PARAMS[par]
    xa, xn, xd, body = reader(rd, M)
    kw = {'module': 'module', 'interface': 'interface', 'program': 'program'}[kind]
    end = 'end' + kw
    ps = f' #({pdecl})' if pdecl else ''
    oport = 'output logic o'
    if kind == 'interface':
        oport = None  # an interface keeps o as a member
    if nonansi is None:
        plist = pa + (', ' + oport if oport else '') + xa
        hdr = f'{kw} D{ps} ({plist});\n'
        decls = '' if oport else '  logic o;\n'
    else:
        names = 'm' + (', o' if oport else '') + xn
        hdr = f'{kw} D{ps} ({names});\n'
        decls = f'  {nonansi}\n' + ('  output logic o;\n' if oport else '  logic o;\n') + xd
    two = "  assign o2 = n.q;\n" if port == 'two' else ''
    src = IFC
    if rd != 'hier2':
        src = src.replace('  sub s ();\n', '')
    if port != 'nested':
        src = src[:src.index('interface nif')]
    if port != 'two' and rd != 'hier2':
        src = src[src.index('interface ifc'):]
    if rd == 'sub':
        src += f'\nmodule leaf ({leafp}, output logic o);\n  assign o = {PORTS[port][1]}.v;\nendmodule\n'
    src += '\n' + hdr + decls + body + two + end + '\n'
    conn = '.m(i), .o(o)' if kind != 'interface' else '.m(i)'
    if port == 'arr':
        conn = conn.replace('.m(i)', '.m(ia)')
    if port == 'nested':
        conn = conn.replace('.m(i)', '.m(ni)')
    if port == 'two':
        conn += ', .n(sb), .o2(o2)'
    if rd == 'porttype' and kind != 'interface':
        conn += ', .q()'
    inst = f'D{(" #(" + pover + ")") if pover else ""} u ({conn});'
    extra = ''
    if port == 'arr':
        extra += '  ifc ia [2] ();\n'
    if port == 'nested':
        extra += '  nif ni (i);\n'
    if port == 'two':
        extra += '  sub sb ();\n'
    topb = f'  ifc{ifcov} i ();\n{extra}  logic o, o2;\n'
    pre = ''
    if ctx == 'if0':
        topb += f'  if (0) begin : g\n    {inst}\n  end\n'
    elif ctx == 'innever':
        pre = f'\nmodule wrap (ifc.mon w, output logic o);\n  ifc i ();\n{extra}  logic o2;\n  {inst}\nendmodule\n'
    elif ctx == 'innever_noport':
        pre = f'\nmodule wrap;\n  ifc i ();\n{extra}  logic o, o2;\n  {inst}\nendmodule\n'
    elif ctx == 'bind':
        topb += f'  bind top D{(" #(" + pover + ")") if pover else ""} ub ({conn});\n'
    src += pre + '\nmodule top;\n' + topb + 'endmodule\n'
    return src

cells = {}
CTX = os.environ.get('CTX', 'if0')
READERS_A = ['ca', 'alw', 'alff', 'genif', 'genfor', 'porttype', 'vartype', 'func',
             'sub', 'assert', 'tdef', 'hier2', 'lparam', 'none']
for X in ['if0', 'never']:
    for rd in READERS_A:
        for par in PARAMS:
            port = 'plain' if rd == 'hier2' else 'mp'
            cells[f'A{X}/{rd}_{par}'] = dut('module', port, par, rd, X)
    for port in PORTS:
        for rd in ['ca', 'porttype', 'genif', 'sub', 'tdef', 'func', 'none']:
            for par in ['none', 'uval', 'utype']:
                cells[f'B{X}/{port}_{rd}_{par}'] = dut('module', port, par, rd, X)
    for kind in ['interface', 'program']:
        rds = ['ca', 'porttype', 'genif', 'func', 'none'] + (['mpexpr', 'alw'] if kind == 'interface' else [])
        for rd in rds:
            for par in ['none', 'uval', 'def']:
                for port in ['mp', 'plain']:
                    if kind == 'interface' and rd == 'porttype':
                        continue
                    cells[f'D{X}/{kind}_{port}_{rd}_{par}'] = dut(kind, port, par, rd, X)
    for rd in ['ca', 'genif', 'genfor', 'porttype', 'lparam', 'none']:
        for par in ['none', 'uval']:
            cells[f'E{X}/ov_{rd}_{par}'] = dut('module', 'mp', par, rd, X, ' #(.W(8))')
for ctx in ['innever', 'innever_noport', 'bind']:
    for par in ['none', 'uval', 'utype', 'uarr', 'def']:
        for rd in ['ca', 'porttype', 'genfor', 'none']:
            cells[f'C/{ctx}_{rd}_{par}'] = dut('module', 'mp', par, rd, ctx)
for name, src in cells.items():
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)
    with open(os.path.join(d, 'TOP'), 'w') as f:
        f.write('top\n')
print(len(cells))
