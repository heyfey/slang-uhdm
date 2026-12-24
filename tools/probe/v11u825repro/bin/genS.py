#!/usr/bin/env python3
# genS.py <out dir>: the verifier's grid of a system call given a TYPE (pass 825, held out).
#   T: CALL x TYPE at one site (a typed localparam's initializer read by a port)
#   U: CALL x SITE for three types (a 2-D keyword vector with a second argument,
#      a signed keyword vector, a typedef of a struct)
import os, sys
out = sys.argv[1]

PRE = '''package pk;
  typedef logic [7:0] pt_t;
endpackage
class Kc; int k; endclass
module top #(parameter type TP = logic [2:0]) (output logic [31:0] o, output logic [31:0] o2);
  typedef logic [5:0] tv_t;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } ts_t;
  typedef enum logic [2:0] { E0, E1 } te_t;
  typedef logic [3:0] tu_t [2];
  logic [4:0] v;
@@BODY@@
endmodule
'''

CALLS = ['$size', '$high', '$low', '$left', '$right', '$increment', '$dimensions',
         '$unpacked_dimensions', '$bits', '$typename', '$isunbounded']
TYPES = [
    ('kv',   'logic [3:0]'),
    ('kv2',  'logic [3:0][7:0]'),
    ('kv2d', 'logic [3:0][7:0], 2'),
    ('ks',   'logic signed [3:0]'),
    ('kbit', 'bit [2:0]'),
    ('kreg', 'reg [1:0]'),
    ('kl',   'logic'),
    ('int',  'int'),
    ('byte', 'byte'),
    ('integer', 'integer'),
    ('intu', 'int unsigned'),
    ('str',  'string'),
    ('tdv',  'tv_t'),
    ('tds',  'ts_t'),
    ('tde',  'te_t'),
    ('tdu',  'tu_t'),
    ('pkt',  'pk::pt_t'),
    ('tp',   'TP'),
    ('tref', 'type(v)'),
    ('cls',  'Kc'),
]
SITES = ['fconst', 'lpu', 'lpt', 'ppd', 'ovr', 'rng', 'ca', 'alw', 'fret', 'fasg', 'task', 'gen', 'enum', 'darg', 'dim']

def body(site, e):
    if site == 'lpu':
        return f'  localparam P = {e};\n  assign o = P;'
    if site == 'lpt':
        if e.startswith('$typename'):
            return f'  localparam string P = {e};\n  initial $display(P);'
        return f'  localparam int P = {e};\n  assign o = P;'
    if site == 'fconst':
        return (f'  function automatic int f(); return {e}; endfunction\n'
                '  localparam int P = f();\n  assign o = P;')
    if site == 'ppd':   # parameter port default of a child
        return ('  sub #() u(o);\n', f'module sub #(parameter int Q = {e}) (output logic [31:0] q); assign q = Q; endmodule\n')
    if site == 'ovr':
        return ('  sub #(.Q(' + e + ')) u(o);\n', 'module sub #(parameter int Q = 1) (output logic [31:0] q); assign q = Q; endmodule\n')
    if site == 'rng':
        return f'  logic [{e}:0] w;\n  assign o = $bits(w);'
    if site == 'ca':
        return f'  assign o = {e};'
    if site == 'alw':
        return f'  always_comb o = {e};'
    if site == 'fret':
        return (f'  function automatic int f(); int r; r = {e}; return {e}; endfunction\n'
                '  assign o = f();')
    if site == 'fasg':
        return (f'  function automatic int f(); f = {e}; endfunction\n'
                '  assign o = f();')
    if site == 'task':
        return f'  task automatic t(output int r); r = {e}; endtask\n  initial t(o);'
    if site == 'gen':
        return f'  if ({e} > 1) begin : g assign o = 1; end else begin : h assign o = 0; end'
    if site == 'enum':
        return f'  enum int {{ A0 = {e}, A1 }} ev;\n  assign o = ev;'
    if site == 'darg':
        return (f'  function automatic int f(int a = {e}); return a; endfunction\n'
                '  assign o = f();')
    if site == 'dim':
        return f'  logic [1:0] arr [{e}];\n  assign o = $size(arr);'

def write(name, b):
    tail = ''
    if isinstance(b, tuple):
        b, tail = b
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(PRE.replace('@@BODY@@', b) + tail)

def cn(c):
    return c.strip('$')

for c in CALLS:
    for tn, t in TYPES:
        if tn == 'kv2d' and c in ('$bits', '$typename', '$isunbounded', '$dimensions', '$unpacked_dimensions'):
            continue
        write(f'T_{cn(c)}_{tn}', body('lpt', f'{c}({t})'))
for c in CALLS:
    for tn, t in (('kv2d', 'logic [3:0][7:0], 2'), ('ks', 'logic signed [3:0]'), ('tds', 'ts_t')):
        if tn == 'kv2d' and c in ('$bits', '$typename', '$isunbounded', '$dimensions', '$unpacked_dimensions'):
            continue
        for s in SITES:
            if s == 'lpt' and tn != 'kv2d':
                continue
            write(f'U_{cn(c)}_{tn}_{s}', body(s, f'{c}({t})'))
