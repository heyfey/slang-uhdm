#!/usr/bin/env python3
# genF.py <out dir>: the verifier's for-init grid of pass 825 (held out).
# Axes: the left side of the initializer (LV), the initializer form (INIT),
# where the loop stands (LOC), the step (STEP).  Three sub-grids:
#   A: LV x LOC, single initializer, step ++
#   B: LV x INIT (single / two with one path / declaration), in initial, step ++
#   C: LV x STEP (++ / += / =), in initial, single initializer
import os, sys
out = sys.argv[1]

PRE = '''package pk;
  int x;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } ps_t;
  ps_t ps;
  class B; int k; int kb; endclass
  class C extends B;
    static int sk;
    static ps_t ss;
    int kk;
    ps_t s;
    function void run(output int n);
      n = 0;
      @@CLASSLOOP@@
    endfunction
  endclass
endpackage
int ux;
interface ifc; int cnt; int arr [2]; modport mp(output cnt, output arr); endinterface
module leaf; int x; endmodule
module sub;
  int x; int arr [3]; logic [7:0] v;
  struct packed { logic [3:0] a; logic [3:0] b; } s;
  leaf w();
endmodule
module m(ifc ip, ifc.mp mp);
  import pk::*;
  sub u();
  sub ua [2] ();
  if (1) begin : g int x; end
  for (genvar gi = 0; gi < 2; gi++) begin : gg int x; end
  virtual ifc vif;
  C obj;
  struct packed { logic [3:0] a; logic [3:0] b; } ls;
  logic clk; int sig;
  clocking cb @(posedge clk); output sig; endclocking
  int a; int b; int y; int j2;
@@BODY@@
endmodule
module top;
  ifc i0();
  m um(i0, i0);
endmodule
'''

# name -> (lvalue, condition operand, class-only)
LV = [
    ('hx',      'u.x',            'u.x',   False),
    ('helem',   'u.arr[1]',       'u.arr[1]', False),
    ('hmemb',   'u.s.a',          'u.s.a', False),
    ('hslice',  'u.v[3:0]',       'u.v[3:0]', False),
    ('h2lvl',   'u.w.x',          'u.w.x', False),
    ('hinsta',  'ua[1].x',        'ua[1].x', False),
    ('genif',   'g.x',            'g.x', False),
    ('genfor',  'gg[0].x',        'gg[0].x', False),
    ('ifport',  'ip.cnt',         'ip.cnt', False),
    ('ifelem',  'ip.arr[0]',      'ip.arr[0]', False),
    ('modport', 'mp.cnt',         'mp.cnt', False),
    ('vif',     'vif.cnt',        'vif.cnt', False),
    ('objk',    'obj.kk',         'obj.kk', False),
    ('objs',    'obj.s.a',        'obj.s.a', False),
    ('statk',   'C::sk',          'C::sk', False),
    ('statsa',  'C::ss.a',        'C::ss.a', False),
    ('pkx',     'pk::x',          'pk::x', False),
    ('pksa',    'pk::ps.a',       'pk::ps.a', False),
    ('unit',    '$unit::ux',      '$unit::ux', False),
    ('root',    '$root.top.um.u.x', '$root.top.um.u.x', False),
    ('rootif',  '$root.top.i0.cnt', '$root.top.i0.cnt', False),
    ('localsa', 'ls.a',           'ls.a', False),
    ('concat',  '{a, b}',         'a', False),
    ('this',    'this.kk',        'this.kk', True),
    ('thisb',   'this.kb',        'this.kb', True),
    ('thiss',   'this.s.a',       'this.s.a', True),
    ('super',   'super.k',        'super.k', True),
    ('implk',   'kk',             'kk', True),
]

def loop(lv, cv, init='single', step='pp'):
    st = {'pp': f'{cv}++', 'pe': f'{cv} += 1', 'as': f'{cv} = {cv} + 1'}[step]
    if lv.startswith('{'):
        st = {'pp': 'a++', 'pe': 'a += 1', 'as': 'a = a + 1'}[step]
    if init == 'single':
        ini = f'{lv} = 0'
    elif init == 'two':
        ini = f'j2 = 0, {lv} = 0' if True else ''
    elif init == 'decl':
        ini = f'int i = {cv}'
        return f'for ({ini}; i < 2; i++) y = y + 1;'
    return f'for ({ini}; {cv} < 2; {st}) y = y + 1;'

def classloop(lv, cv, init='single', step='pp'):
    s = loop(lv, cv, init, step).replace('y = y + 1', 'n++')
    if init == 'two':
        s = s.replace('j2 = 0', 'n = 0')
    return s

LOCS = ['initial', 'always_comb', 'func', 'task', 'classm', 'genini', 'nested']

def body(loc, lp):
    if loc == 'initial':
        return f'  initial begin y = 0; {lp} end'
    if loc == 'always_comb':
        return f'  always_comb begin y = 0; {lp} end'
    if loc == 'func':
        return f'  function automatic void f(); {lp} endfunction\n  initial f();'
    if loc == 'task':
        return f'  task automatic t(); {lp} endtask\n  initial t();'
    if loc == 'classm':
        return ('  class M; int y; function void run(); ' + lp +
                ' endfunction endclass\n  initial begin M h = new; h.run(); end')
    if loc == 'genini':
        return f'  if (1) begin : gi0 initial begin {lp} end end'
    if loc == 'nested':
        return f'  initial for (int jj = 0; jj < 2; jj++) begin {lp} end'

def write(name, cls_lp, bod):
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    src = PRE.replace('@@CLASSLOOP@@', cls_lp or '').replace('@@BODY@@', bod)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(src)

for nm, lv, cv, cls in LV:
    if cls:
        for init in ('single', 'two', 'decl'):
            for step in ('pp', 'pe', 'as'):
                if init != 'single' and step != 'pp':
                    continue
                write(f'K_{nm}_{init}_{step}', classloop(lv, cv, init, step),
                      '  initial begin obj = new; obj.run(y); end')
        continue
    for loc in LOCS:
        write(f'A_{nm}_{loc}', '', body(loc, loop(lv, cv)))
    for init in ('two', 'decl'):
        write(f'B_{nm}_{init}', '', body('initial', loop(lv, cv, init)))
    for step in ('pe', 'as'):
        write(f'C_{nm}_{step}', '', body('initial', loop(lv, cv, 'single', step)))
