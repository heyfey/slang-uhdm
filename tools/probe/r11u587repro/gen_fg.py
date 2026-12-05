#!/usr/bin/env python3
"""Generate grid FG: a foreach over a module-level packed name.
Axes: home (variable, input port, net, output port, input wire port) x
declared type form. Usage: gen_fg.py <outdir>"""
import os, sys
out = sys.argv[1]
TYPES = {
    # key: (preamble, module params, declared type, element select suffix)
    'vec':    ('', '', 'logic [3:0]', ''),
    'vec2':   ('', '', 'logic [3:0][3:0]', '[0]'),
    'td':     ('typedef logic [3:0] T;\n', '', 'T', ''),
    'tdpk':   ('typedef logic [3:0] T;\n', '', 'T [3:0]', '[0]'),
    'tdpk2':  ('typedef logic [3:0] T;\n', '', 'T [1:0][1:0]', '[0][0]'),
    'tp':     ('', ' #(parameter type T = logic [3:0])', 'T', ''),
    'tppk':   ('', ' #(parameter type T = logic [3:0])', 'T [3:0]', '[0]'),
    'stpk':   ('typedef struct packed {logic [1:0] a; logic [1:0] b;} S;\n', '', 'S [3:0]', '[0]'),
    'enpk':   ('typedef enum logic [3:0] {EA, EB} E;\n', '', 'E [3:0]', '[0]'),
    'bitpk':  ('typedef bit [3:0] T;\n', '', 'T [3:0]', '[0]'),
    'tdtd':   ('typedef logic [3:0] T0;\ntypedef T0 [1:0] T;\n', '', 'T [1:0]', '[0][0]'),
}
HOMES = ['var', 'inport', 'net', 'outport', 'inwire']
for tk, (pre, par, ty, sel) in TYPES.items():
    for h in HOMES:
        d = os.path.join(out, f'{h}_{tk}')
        os.makedirs(d, exist_ok=True)
        body = []
        if h == 'var':
            hdr = f'module dut{par} (input logic [15:0] x, output logic y);'
            body.append(f'  {ty} d;')
            body.append('  assign d = x;')
        elif h == 'net':
            hdr = f'module dut{par} (input logic [15:0] x, output logic y);'
            body.append(f'  wire {ty} d = x;')
        elif h == 'inport':
            hdr = f'module dut{par} (input {ty} d, output logic y);'
        elif h == 'inwire':
            hdr = f'module dut{par} (input wire {ty} d, output logic y);'
        else:
            hdr = f'module dut{par} (input logic [15:0] x, output {ty} d, output logic y);'
            body.append('  assign d = x;')
        y = 'y = y ^ d[i]' + sel + (';' if sel else ';')
        if not sel:
            y = 'y = y ^ d[i];'
        else:
            y = f'y = y ^ d[i]{sel[3:] if False else ""}[0];' if tk in ('stpk',) else f'y = y ^ d[i]{sel[3:]}[0];'
        src = pre + hdr + '\n' + '\n'.join(body) + ('\n' if body else '') + \
            '  always_comb begin\n    y = 1\'b0;\n    foreach (d[i]) ' + y + '\n  end\nendmodule\n'
        open(os.path.join(d, 'dut.sv'), 'w').write(src)
