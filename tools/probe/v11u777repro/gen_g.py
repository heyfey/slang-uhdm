#!/usr/bin/env python3
"""gen_g.py <out root>: the verifier's held-out grid G of pass 777 (law 1, the
receiver's actual on a method argument in an importer's copy).  One template
(the shape of the implementer's a01 with an int-key set beside it); a cell
adds one body line and, where it needs one, one declaration (package, class
or local).  <out root>/G/<cell>/dut.sv; for the cells in TWIN a twin without
the importing package under <out root>/H/<cell>/dut.sv."""
import os, sys

TPL = """package up;
{pkg}  class ph;
    typedef bit edges_t[ph];
    typedef bit iset_t[int];
    protected edges_t m_succ;
{cls}    extern function int walk(ph from, int fi);
  endclass
  function int ph::walk(ph from, int fi);
    edges_t visited;
    iset_t iv;
{loc}    int n = 0;
{body}
    return n;
  endfunction
{extra}endpackage
{imp}module top;
  up::ph o;
  initial begin
    o = new;
    $display(o.walk(o, 1){kref});
  end
endmodule
"""
IMP = """package ap;
  import up::*;
  int k;
endpackage
"""
FN = "    function int f(int x);\n      return x;\n    endfunction\n"
FN2 = "    function int f2(int a, int b);\n      return a + b;\n    endfunction\n"
FNG = "    function int g(ph x);\n      return 1;\n    endfunction\n"

# cell: (body, dict of pkg/cls/loc/extra)
CELLS = {
    'g00_control':           ('    n++;', {}),
    # the argument's form; receiver iv (a local of the class's int-key set) or visited
    'g01_arg_property':      ('    if (iv.exists(m_cur)) n++;', dict(cls='    int m_cur;\n')),
    'g02_arg_base_property': ('    if (iv.exists(m_bp)) n++;', dict(pkg='  class base;\n    int m_bp;\n  endclass\n', base=True)),
    'g03_arg_pkg_var':       ('    if (iv.exists(gi)) n++;', dict(pkg='  int gi;\n')),
    'g04_arg_parameter':     ('    if (iv.exists(P)) n++;', dict(pkg='  parameter int P = 3;\n')),
    'g05_arg_enum_const':    ('    if (iv.exists(RED)) n++;', dict(pkg='  typedef enum {RED, GRN} col_t;\n')),
    'g06_arg_this':          ('    if (visited.exists(this)) n++;', {}),
    'g07_arg_null':          ('    if (visited.exists(null)) n++;', {}),
    'g08_arg_constant':      ('    if (iv.exists(3)) n++;', {}),
    'g09_arg_op':            ('    if (iv.exists(fi + 1)) n++;', {}),
    'g10_arg_select':        ('    if (iv.exists(la[fi])) n++;', dict(loc='    int la[4];\n')),
    'g11_arg_member':        ('    if (visited.exists(from.m_nxt)) n++;', dict(cls='    ph m_nxt;\n')),
    'g12_arg_call':          ('    if (iv.exists(f(fi))) n++;', dict(cls=FN)),
    'g13_arg_part_select':   ('    if (iv.exists(bv[3:0])) n++;', dict(loc='    bit [7:0] bv;\n')),
    'g14_arg_formal':        ('    if (iv.exists(fi)) n++;', {}),
    'g15_arg_local':         ('    if (iv.exists(ik)) n++;', dict(loc='    int ik;\n')),
    'g16_two_args_same':     ('    n += node.f2(ik, ik);', dict(cls=FN2, loc='    int ik;\n    ph node;\n')),
    'g17_user_fn_formal_recv': ('    n += from.f(fi);', dict(cls=FN)),
    'g18_user_fn_prop_recv': ('    n += m_nxt.f(fi);', dict(cls='    ph m_nxt;\n' + FN)),
    'g19_user_fn_this_recv': ('    n += this.f(fi);', dict(cls=FN)),
    'g20_first_ref':         ('    if (visited.first(key)) n++;', dict(loc='    ph key;\n')),
    'g21_next_ref':          ('    if (visited.next(key)) n++;', dict(loc='    ph key;\n')),
    'g22_last_ref':          ('    if (visited.last(key)) n++;', dict(loc='    ph key;\n')),
    'g23_prev_ref':          ('    if (visited.prev(key)) n++;', dict(loc='    ph key;\n')),
    'g24_void_cast':         ("    void'(visited.exists(from));", {}),
    'g25_in_return':         ('    if (fi == 2) return visited.exists(from);', {}),
    'g26_arg_of_call':       ('    n += f(visited.exists(from));', dict(cls=FN)),
    'g27_arg_prop_handle':   ('    if (visited.exists(m_nxt)) n++;', dict(cls='    ph m_nxt;\n')),
    'g28_push_back':         ('    lq.push_back(fi);', dict(loc='    int lq[$];\n')),
    'g29_insert':            ('    lq.insert(0, fi);', dict(loc='    int lq[$];\n')),
    'g30_str_substr_local':  ('    if (s.substr(ik, ik) == "/") n++;', dict(loc='    string s;\n    int ik;\n')),
    'g31_str_getc_formal':   ('    n += s.getc(fi);', dict(loc='    string s;\n')),
    'g32_str_compare_self':  ('    n += s.compare(s);', dict(loc='    string s;\n')),
    'g33_str_for_var':       ('    for (int i = 0; i < 3; i++) n += s.getc(i);', dict(loc='    string s;\n')),
    'g34_loop_var_exists':   ('    foreach (m_succ[succ]) if (!visited.exists(succ)) n++;', {}),
    'g35_user_fn_local_recv_loopvar': ('    foreach (m_succ[succ]) n += node.g(succ);', dict(cls=FNG, loc='    ph node;\n')),
    'g36_user_fn_formal_recv_loopvar': ('    foreach (m_succ[succ]) n += from.g(succ);', dict(cls=FNG)),
    'g37_for_var_exists':    ('    for (int i = 0; i < 3; i++) if (iv.exists(i)) n++;', {}),
    'g38_for_var_op':        ('    for (int i = 0; i < 3; i++) if (iv.exists(i + 1)) n++;', {}),
    'g39_size_noarg':        ('    n += iv.size();', {}),
    'g40_recv_plain_assoc':  ('    if (pv.exists(from)) n++;', dict(loc='    bit pv[ph];\n')),
    'g42_recv_property':     ('    if (m_iset.exists(fi)) n++;', dict(cls='    iset_t m_iset;\n')),
    'g43_recv_other_obj_prop': ('    if (from.m_succ.exists(from)) n++;', {}),
    'g44_recv_pkg_var':      ('    if (gset.exists(fi)) n++;', dict(pkg='  bit gset[int];\n')),
    'g45_loopvar_named_as_formal': ('    foreach (m_succ[from]) if (visited.exists(from)) n++;', {}),
    'g46_delete_formal':     ('    visited.delete(from);', {}),
    'g47_num_noarg':         ('    n += visited.num();', {}),
    'g49_str_atoi':          ('    n += s.atoi();', dict(loc='    string s;\n')),
    'g50_exists_and_op_same_name': ('    if (iv.exists(fi) && iv.exists(fi + 1)) n++;', {}),
    'g51_recv_queue_local_fn': ('    n += lq.size() + f(fi);', dict(cls=FN, loc='    int lq[$];\n')),
    'g52_arg_second_of_two':  ('    n += node.f2(1, fi);', dict(cls=FN2, loc='    ph node;\n')),
    'g53_user_fn_local_recv_formal': ('    n += node.f(fi);', dict(cls=FN, loc='    ph node;\n')),
    'g54_arg_local_named_like_recv_member': ('    if (visited.exists(node)) n++;', dict(loc='    ph node;\n')),
    'g55_recv_dyn_array_fn':  ('    n += da.size() + iv.exists(fi);', dict(loc='    int da[];\n')),
    'g56_recv_local_handle_assoc_member': ('    if (node.m_succ.exists(from)) n++;', dict(loc='    ph node;\n')),
    'g57_arg_cast':           ("    if (iv.exists(int'(fi))) n++;", {}),
    'g58_arg_pkg_scoped':     ('    if (iv.exists(up::gi)) n++;', dict(pkg='  int gi;\n')),
}
EXTRA_CELLS = {
    'x01_in_body': ('    n += ib(from);', dict(cls="""    function int ib(ph from);
      edges_t v;
      return v.exists(from);
    endfunction
""")),
    'x02_static_method': ('    n += sw(from);', dict(cls="    extern static function int sw(ph from);\n", extra="""  function int ph::sw(ph from);
    edges_t v;
    return v.exists(from);
  endfunction
""")),
    'x03_task_body': ('    n++;', dict(cls="    extern task tw(ph from, output int r);\n", extra="""  task ph::tw(ph from, output int r);
    edges_t v;
    r = v.exists(from);
  endtask
""")),
    'x04_pkg_function': ('    n += pw(from);', dict(extra="""  function automatic int pw(ph from);
    ph::edges_t v;
    return v.exists(from);
  endfunction
""")),
    'x07_ref_formal_recv': ('    n += sc(m_succ);', dict(cls="    extern function int sc(ref edges_t rs);\n", extra="""  function int ph::sc(ref edges_t rs);
    ph z;
    return rs.exists(z);
  endfunction
""")),
    'x08_static_fn_formal_recv': ('    n += sx(m_succ, from);', dict(cls="    extern static function int sx(edges_t rs, ph z);\n", extra="""  function int ph::sx(edges_t rs, ph z);
    return rs.exists(z);
  endfunction
""")),
}
TWIN = ['g00_control', 'g01_arg_property', 'g03_arg_pkg_var', 'g04_arg_parameter', 'g05_arg_enum_const',
        'g06_arg_this', 'g07_arg_null', 'g10_arg_select', 'g13_arg_part_select',
        'g16_two_args_same', 'g17_user_fn_formal_recv', 'g20_first_ref',
        'g36_user_fn_formal_recv_loopvar', 'g45_loopvar_named_as_formal', 'g14_arg_formal']

def write(root, grid, cell, text):
    d = os.path.join(root, grid, cell)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text)

def render(body, kw, imp=True):
    t = TPL.format(body=body, pkg=kw.get('pkg', ''), cls=kw.get('cls', ''),
                   loc=kw.get('loc', ''), extra=kw.get('extra', ''),
                   imp=IMP if imp else '', kref=', ap::k' if imp else '')
    if kw.get('base'):
        t = t.replace('  class ph;\n', '  class ph extends base;\n')
    return t

root = sys.argv[1]
for c, (b, kw) in CELLS.items():
    write(root, 'G', c, render(b, kw))
for c in TWIN:
    b, kw = CELLS[c]
    write(root, 'H', c, render(b, kw, imp=False))
for c, (b, kw) in EXTRA_CELLS.items():
    write(root, 'X', c, render(b, kw))
b, kw = CELLS['g34_loop_var_exists']
write(root, 'X', 'x05_module_importer',
      render(b, kw, imp=False).replace('module top;\n', 'module top;\n  import up::*;\n'))
b, kw = CELLS['g14_arg_formal']
write(root, 'X', 'x06_chain_importer', render(b, kw).replace(
    'module top;', 'package bp;\n  import ap::*;\n  import up::*;\n  int k2;\nendpackage\nmodule top;'))
