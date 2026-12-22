#!/usr/bin/env python3
"""gen_k.py <out root>: grids K (law 1 at its edges: call kinds, receiver kinds,
name collisions) and L (law 2: loop variables shadowed by locals, formals,
properties; law 3: for-header variables as direct arguments) of the verifier of
pass 777, on gen_g.py's template.  <out root>/{K,L}/<cell>/dut.sv; twins
without the importing package for the L cells under <out root>/M/."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util
spec = importlib.util.spec_from_file_location('gg', os.path.join(os.path.dirname(os.path.abspath(__file__)), 'gen_g.py'))
src = open(spec.origin).read().split("\nroot = sys.argv[1]")[0]
ns = {}
exec(src, ns)
render, write, FN, FN2, FNG = ns['render'], ns['write'], ns['FN'], ns['FN2'], ns['FNG']

K = {
    'k01_class_task_named_first': ('    if (visited.first(key)) n++;',
        dict(cls='    task first(output ph k);\n      k = null;\n    endtask\n', loc='    ph key;\n')),
    'k02_class_fn_named_exists': ('    if (visited.exists(from)) n++;',
        dict(cls='    function int exists(ph x);\n      return 0;\n    endfunction\n')),
    'k03_enum_recv_next': ('    c = c.next(fi);',
        dict(pkg='  typedef enum {RED, GRN, BLU} col_t;\n', loc='    col_t c;\n')),
    'k04_struct_member_recv': ('    if (s.m.exists(fi)) n++;',
        dict(cls='    typedef struct { bit m[int]; } st_t;\n', loc='    st_t s;\n')),
    'k05_randomize_arg': ("    void'(node.randomize(m_cur));",
        dict(cls='    rand int m_cur;\n', loc='    ph node;\n')),
    'k06_chained_handle_fn': ('    n += node.m_nxt.f(fi);',
        dict(cls='    ph m_nxt;\n' + FN, loc='    ph node;\n')),
    'k07_other_class_task_in_task': ('    n++;',
        dict(pkg='  class oth;\n    task t(int x);\n    endtask\n  endclass\n',
             cls='    extern task tw(int fi);\n',
             extra='  task ph::tw(int fi);\n    oth o2;\n    o2.t(fi);\n  endtask\n')),
    'k08_find_with': ('    r = lq.find(x) with (x == fi);', dict(loc='    int lq[$];\n    int r[$];\n')),
    'k09_arg_is_receiver_handle': ('    n += node.g(node);', dict(cls=FNG, loc='    ph node;\n')),
    'k11_super_call': ('    n += super.f(fi);',
        dict(pkg='  class base;\n    function int f(int x);\n      return x;\n    endfunction\n  endclass\n', base=True)),
    'k14_output_formal_arg': ('    n += node.h(key);',
        dict(cls='    function int h(output ph k);\n      k = null;\n      return 1;\n    endfunction\n',
             loc='    ph node;\n    ph key;\n')),
    'k20_loop_over_receiver': ('    foreach (visited[q]) if (visited.exists(q)) n++;', {}),
    'k21_this_property_recv': ('    if (this.m_iset.exists(fi)) n++;', dict(cls='    iset_t m_iset;\n')),
    'k22_pkg_typedef_recv': ('    if (pv.exists(fi)) n++;', dict(pkg='  typedef bit pset_t[int];\n', loc='    pset_t pv;\n')),
    'k23_class_scope_static_call': ('    n += ph::sf(fi);', dict(cls='    static function int sf(int x);\n      return x;\n    endfunction\n')),
    'k24_arg_function_name': ('    if (iv.exists(walk)) n++;', {}),
    'k25_for_var_user_fn_local_recv': ('    for (int i = 0; i < 3; i++) n += node.f(i);', dict(cls=FN, loc='    ph node;\n')),
    'k26_for_var_user_fn_formal_recv': ('    for (int i = 0; i < 3; i++) n += from.f(i);', dict(cls=FN)),
    'k27_for_var_two_loops': ('    for (int i = 0; i < 3; i++) for (int j = 0; j < 2; j++) if (iv.exists(j)) n += s.getc(i);',
        dict(loc='    string s;\n')),
    'k28_for_var_str_twice_same_call': ('    for (int i = 0; i < 3; i++) if (s.substr(i, i) == "/") n++;', dict(loc='    string s;\n')),
    'k29_for_var_exists_then_op': ('    for (int i = 0; i < 3; i++) if (iv.exists(i) && la[i + 1] > 0) n++;', dict(loc='    int la[5];\n')),
    'k30_indexed_part_select': ('    if (iv.exists(bv[fi +: 2])) n++;', dict(loc='    bit [7:0] bv;\n')),
    'k31_var_select': ('    if (iv.exists(md[fi][0])) n++;', dict(loc='    int md[2][2];\n')),
    'k32_bit_select_packed': ('    if (iv.exists(bv[fi])) n++;', dict(loc='    bit [7:0] bv;\n')),
    'k33_part_select_const': ('    if (iv.exists(bv[3:0])) n++;', dict(loc='    bit [7:0] bv;\n')),
    'k34_part_select_other_name': ('    if (iv.exists(m_bv[3:0])) n++;', dict(cls='    bit [7:0] m_bv;\n')),
}
L = {
    'l01_shadow_local_handle': ('    foreach (m_succ[succ]) if (succ != null) n++;', dict(loc='    ph succ;\n')),
    'l02_shadow_local_int': ('    foreach (iv[q]) if (q > 0) n++;', dict(loc='    int q;\n')),
    'l03_shadow_formal': ('    foreach (m_succ[from]) if (from != null) n++;', {}),
    'l04_shadow_property': ('    foreach (m_succ[m_nxt]) if (m_nxt != null) n++;', dict(cls='    ph m_nxt;\n')),
    'l05_shadow_local_dotted': ('    foreach (from.m_succ[succ]) if (succ != null) n++;', dict(loc='    ph succ;\n')),
    'l06_shadow_local_two_dims': ('    foreach (md[i, j]) n += md[i][j];', dict(loc='    int md[2][2];\n    int i;\n')),
    'l07_shadow_local_typedef_int': ('    foreach (iv[q]) if (q > 0) n++;', dict(pkg='  typedef int idx_t;\n', loc='    idx_t q;\n')),
    'l08_shadow_block_local': ('    begin\n      ph succ;\n      foreach (m_succ[succ]) if (succ != null) n++;\n    end', {}),
    'l09_shadow_local_string_key': ('    foreach (ss[k]) if (k == "a") n++;', dict(cls='    typedef bit sset_t[string];\n', loc='    sset_t ss;\n    string k;\n')),
    'l10_shadow_local_method_on_var': ('    foreach (m_succ[succ]) n += succ.g(succ);', dict(cls=FNG, loc='    ph succ;\n')),
    'l11_shadow_local_class_other_type': ('    foreach (m_succ[succ]) if (succ != null) n++;',
        dict(pkg='  class oth;\n  endclass\n', loc='    ph succ;\n    oth o2;\n')),
    'l12_noshadow_control': ('    foreach (m_succ[succ]) if (succ != null) n++;', {}),
    'l13_shadow_local_elem_loop': ('    foreach (la[i]) n += la[i];', dict(loc='    int la[4];\n    int i;\n')),
}
root = sys.argv[1]
for c, (b, kw) in K.items():
    write(root, 'K', c, render(b, kw))
for c, (b, kw) in L.items():
    write(root, 'L', c, render(b, kw))
    write(root, 'M', c, render(b, kw, imp=False))
