#!/usr/bin/env python3
"""mkgrid.py <out root>: the verifier's held-out grid of pass 647 (families VA, VP, VK)."""
import os, sys
root = sys.argv[1]

def w(grid, name, text):
    d = os.path.join(root, grid, name)
    os.makedirs(d, exist_ok=True)
    with open(os.path.join(d, 'dut.sv'), 'w') as f:
        f.write(text.lstrip('\n'))

# ---------------------------------------------------------------- VA: index form and position
TY = '''
typedef struct packed { logic [5:0] lo; logic [5:0] hi; } pr_t;
typedef struct packed { logic [1:0] tag; pr_t [3:0] ent; } bk_t;
'''
TY3 = TY + '''typedef struct packed { logic sel; bk_t [1:0] blk; } top_t;
'''
def gen_ca(idx, tail='.lo[5:0]', ty=TY, port='input bk_t x', path=None, extra=''):
    p = path if path else f'x.ent[{idx}]{tail}'
    return ty + f'''
module m #(parameter int K = 2) ({port}, input logic v, output logic [1:0][5:0] y);
{extra}  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = {p};
  end
endmodule
module dut ({port}, input logic v, output logic [1:0][5:0] y);
  m u (.*);
endmodule
'''
A = {
 'a01_unary': gen_ca('-d+4'),           # binary at top (unary inside)
 'a01b_unary_only': gen_ca('-(2-d)'),
 'a02_paren': gen_ca('(d-2)'),
 'a03_nested': gen_ca('d-2+1'),
 'a04_func': gen_ca('fi(d)', extra='  function automatic int fi(int q); return q-2; endfunction\n'),
 'a05_sysfn': gen_ca('$clog2(d)'),
 'a06_cond': gen_ca('d==2 ? 0 : 1'),
 'a07_param_only': gen_ca('K-1'),
 'a08_lit_only': gen_ca('2-1'),
 'a09_genvar_param': gen_ca('d+K-4'),
 'a10_shift': gen_ca('(d-2)<<1'),
 'a11_mod': gen_ca('d%2'),
 'a12_div': gen_ca('d/2'),
 'a13_xor': gen_ca('d^2'),
 'a14_and': gen_ca('d&1'),
 'a15_mul': gen_ca('d*1-2'),
 'a16_whole': gen_ca('d-2', tail='.lo'),
 'a17_bitsel': gen_ca('d-2', tail='.lo[3]'),
 'a18_ipsdown': gen_ca('d-2', tail='.lo[5-:3]'),
 'a19_ipsup': gen_ca('d-2', tail='.hi[0+:6]'),
 'a20_second_mid': gen_ca(None, ty=TY3, port='input top_t x', path='x.blk[1].ent[d-2].lo[5:0]'),
 'a21_first_mid_of3': gen_ca(None, ty=TY3, port='input top_t x', path='x.blk[d-2].ent[1].lo[5:0]'),
 'a22_both_mid_of3': gen_ca(None, ty=TY3, port='input top_t x', path='x.blk[d-2].ent[d-1].lo[5:0]'),
}
# the path on the LEFT side
A['a23_lhs'] = TY + '''
module m (input logic [5:0] z, output bk_t q);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign q.ent[d-2].lo[5:0] = z;
  end
endmodule
module dut (input logic [5:0] z, output bk_t q);
  m u (.*);
endmodule
'''
# module level, localparam
A['a24_modlevel_lp'] = TY + '''
module m (input bk_t x, output logic [5:0] y);
  localparam int L = 3;
  assign y = x.ent[L-1].lo[5:0];
endmodule
module dut (input bk_t x, output logic [5:0] y);
  m u (.*);
endmodule
'''
A['a25_gen_always_comb'] = TY + '''
module m (input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    always_comb y[d-2] = x.ent[d-2].lo[5:0];
  end
endmodule
module dut (input bk_t x, output logic [1:0][5:0] y);
  m u (.*);
endmodule
'''
A['a26_gen_always_ff'] = TY + '''
module m (input logic c, input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    always_ff @(posedge c) y[d-2] <= x.ent[d-2].lo[5:0];
  end
endmodule
module dut (input logic c, input bk_t x, output logic [1:0][5:0] y);
  m u (.*);
endmodule
'''
A['a27_nested_loop'] = TY + '''
module m (input bk_t x, output logic [1:0][1:0][5:0] y);
  for (genvar d = 0; d <= 1; d++) begin : go
    for (genvar e = 0; e <= 1; e++) begin : gi
      assign y[d][e] = x.ent[d+e].lo[5:0];
    end
  end
endmodule
module dut (input bk_t x, output logic [1:0][1:0][5:0] y);
  m u (.*);
endmodule
'''
A['a28_if_gen'] = TY + '''
module m #(parameter int K = 2) (input bk_t x, output logic [5:0] y);
  if (K > 1) begin : gi
    assign y = x.ent[K-1].lo[5:0];
  end
endmodule
module dut (input bk_t x, output logic [5:0] y);
  m u (.*);
endmodule
'''
A['a29_case_gen'] = TY + '''
module m #(parameter int K = 2) (input bk_t x, output logic [5:0] y);
  case (K)
    2: begin : gc
      assign y = x.ent[K-1].lo[5:0];
    end
    default: begin : gd
      assign y = '0;
    end
  endcase
endmodule
module dut (input bk_t x, output logic [5:0] y);
  m u (.*);
endmodule
'''
A['a30_function'] = TY + '''
module m (input bk_t x, input int k, output logic [5:0] y);
  function automatic logic [5:0] get(input bk_t b, input int j);
    return b.ent[j+1].lo[5:0];
  endfunction
  assign y = get(x, k);
endmodule
module dut (input bk_t x, input int k, output logic [5:0] y);
  m u (.*);
endmodule
'''
A['a31_portconn'] = TY + '''
module s (input logic [5:0] a, output logic [5:0] b);
  assign b = a;
endmodule
module m (input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    s us (.a(x.ent[d-2].lo[5:0]), .b(y[d-2]));
  end
endmodule
module dut (input bk_t x, output logic [1:0][5:0] y);
  m u (.*);
endmodule
'''
A['a32_initial_sig'] = TY + '''
module m (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  always @* y = x.ent[k-1].lo[5:0];
endmodule
module dut (input bk_t x, input logic [1:0] k, output logic [5:0] y);
  m u (.*);
endmodule
'''
A['a33_top_noinst'] = TY + '''
module dut (input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-2].lo[5:0];
  end
endmodule
'''
A['a34_base_unpacked'] = TY + '''
module m (input bk_t x [2], output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x[d-2].ent[1].lo[5:0];
  end
endmodule
module dut (input bk_t x [2], output logic [1:0][5:0] y);
  m u (.*);
endmodule
'''
A['a35_two_inst'] = TY + '''
module m #(parameter int K = 2) (input bk_t x, output logic [1:0][5:0] y);
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-K].lo[5:0];
  end
endmodule
module dut (input bk_t x, output logic [1:0][5:0] y, output logic [1:0][5:0] y2);
  m #(.K(2)) u (.x(x), .y(y));
  m #(.K(1)) u2 (.x(x), .y(y2));
endmodule
'''
A['a36_genvar_name_ctrl'] = gen_ca('d')  # control (out of range? d=2,3 within 0..3)
A['a37_interface'] = TY + '''
interface ifc;
  bk_t x;
  logic [1:0][5:0] y;
  for (genvar d = 2; d <= 3; d++) begin : gl
    assign y[d-2] = x.ent[d-2].lo[5:0];
  end
endinterface
module dut (input bk_t xi, output logic [1:0][5:0] yo);
  ifc i ();
  assign i.x = xi;
  assign yo = i.y;
endmodule
'''
for k, v in A.items():
    w('VA', k, v)

# ---------------------------------------------------------------- VP: the index's parent
def gp(expr, stmt='assign y[d-2] = {e};', head='', ports='input bk_t x, input logic v, input logic [5:0] w, output logic [1:0][5:0] y', inst='m u (.*);'):
    s = stmt.replace('{e}', expr)
    return TY + f'''
module m #(parameter int K = 2) ({ports});
{head}  for (genvar d = 2; d <= 3; d++) begin : gl
    {s}
  end
endmodule
module dut ({ports});
  {inst}
endmodule
'''
P = 'x.ent[d-2].lo[5:0]'
VP = {
 'p01_and_sized': gp(f'{P} & 6\'d5'),
 'p02_and_unsized_dec': gp(f'{P} & 5'),
 'p03_and_x': gp(f"{P} & 'x"),
 'p04_and_z': gp(f"{P} & 'z"),
 'p05_and_param': gp(f'{P} & K'),
 'p06_and_net': gp(f'{P} & w'),
 'p07_and_path': gp(f'{P} & x.ent[d-1].lo[5:0]'),
 'p08_tern_fill0': gp(f"v ? {P} : '0"),
 'p09_cond_eq_fill': gp(f"({P} == '0) ? w : 6'd0"),
 'p10_tern_fill_first': gp(f"v ? '1 : {P}"),
 'p11_concat': gp("{x.ent[d-2].lo[2:0], 3'd0}"),
 'p12_repl': gp("{2{x.ent[d-2].lo[2:0]}}"),
 'p13_unary_not': gp(f'~{P}'),
 'p14_none': gp(P),
 'p15_two_level_outer_fill': gp(f"({P} & w) | '1"),
 'p16_two_level_inner_fill': gp(f"({P} | '0) & w"),
 'p17_always_comb_tern': gp(f"v ? {P} : '0", stmt="always_comb y[d-2] = {e};"),
 'p18_always_ff_tern': gp(f"v ? {P} : '0", stmt="always_ff @(posedge v) y[d-2] <= {e};"),
 'p19_plus_fill1': gp(f"{P} + '1"),
 'p20_fill_first_and': gp(f"'1 & {P}"),
 'p21_paren_fill': gp(f"v ? {P} : ('0)"),
 'p22_paren_path_fill': gp(f"v ? ({P}) : '0"),
 'p23_cast_fill': gp(f"v ? {P} : 6'('0)"),
 'p24_eq_fill_unsized': gp(f"{{5'd0, {P} == '1}}"),
 'p25_or_fill_x': gp(f"{P} | 'x"),
 'p26_tern_cond_path': gp("x.ent[d-2].lo[0:0] ? '0 : w"),
 'p27_tern_sized_both': gp(f"v ? {P} : 6'h3f"),
}
VP['p28_modlevel_tern_fill'] = TY + '''
module m #(parameter int K = 2) (input bk_t x, input logic v, output logic [5:0] y);
  assign y = v ? x.ent[K-1].lo[5:0] : '0;
endmodule
module dut (input bk_t x, input logic v, output logic [5:0] y);
  m u (.*);
endmodule
'''
VP['p29_modlevel_none'] = TY + '''
module m #(parameter int K = 2) (input bk_t x, input logic v, output logic [5:0] y);
  assign y = x.ent[K-1].lo[5:0];
endmodule
module dut (input bk_t x, input logic v, output logic [5:0] y);
  m u (.*);
endmodule
'''
VP['p30_signal_idx_fill'] = TY + '''
module m (input bk_t x, input logic v, input logic [1:0] k, output logic [5:0] y);
  assign y = v ? x.ent[k+1].lo[5:0] : '0;
endmodule
module dut (input bk_t x, input logic v, input logic [1:0] k, output logic [5:0] y);
  m u (.*);
endmodule
'''
for k, v in VP.items():
    w('VP', k, v)

# ---------------------------------------------------------------- VK: the package struct copy
PKG = '''
package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
'''
def kk(leaf_ports, leaf_body, top_ports, top_body, pkg=PKG, leaf_params='parameter type U = logic [5:0]', extra=''):
    return pkg + extra + f'''
module lf #({leaf_params}) ({leaf_ports});
{leaf_body}endmodule
module dut ({top_ports});
{top_body}endmodule
'''
TP = 'input logic [5:0] a, output logic [5:0] b'
INST = '  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));\n'
K = {}
K['k01_always_comb'] = kk('input U i, output U o', '  always_comb o = i;\n', TP, INST)
K['k02_always_ff'] = kk('input logic c, input U i, output U o', '  always_ff @(posedge c) o <= i;\n', 'input logic c, ' + TP, '  lf #(.U(pq::rec_t)) c0 (.c(c), .i(a), .o(b));\n')
K['k03_initial'] = kk('input U i, output U o', '  initial o = i;\n', TP, INST)
K['k04_child_out'] = kk('input U i, output U o', '  sub #(.V(U)) s0 (.p(i), .q(o));\n', TP, INST,
                        extra='module sub #(parameter type V = logic) (input V p, output V q);\n  assign q = p;\nendmodule\n')
K['k05_task_out'] = kk('input U i, output U o', '  task automatic t(input U p, output U q); q = p; endtask\n  always_comb t(i, o);\n', TP, INST)
K['k06_partial_ca'] = kk('input U i, output U o', '  assign o.lo = i.lo;\n  assign o.hi = i.hi;\n', TP, INST)
K['k07_wire_ca'] = kk('input wire U i, output wire U o', '  assign o = i;\n', TP, INST)
K['k08_var_ca'] = kk('input var U i, output var U o', '  assign o = i;\n', TP, INST)
K['k09_unpacked_port'] = kk('input U i [2], output U o [2]', '  assign o = i;\n', 'input logic [5:0] a [2], output logic [5:0] b [2]', '  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));\n')
K['k10_unused_body'] = kk('input U i, output U o', '  U t;\n  wire U w;\n  assign o = i;\n', TP, INST)
K['k11_inout'] = kk('input U i, inout wire U io, output U o', '  assign o = i;\n', 'input logic [5:0] a, inout wire [5:0] z, output logic [5:0] b', '  lf #(.U(pq::rec_t)) c0 (.i(a), .io(z), .o(b));\n')
K['k12_two_inputs'] = kk('input U i, input U j, output U o', '  assign o = i ^ j;\n', 'input logic [5:0] a, input logic [5:0] a2, output logic [5:0] b', '  lf #(.U(pq::rec_t)) c0 (.i(a), .j(a2), .o(b));\n')
K['k13_packed_arr_port'] = kk('input U [1:0] i, output U [1:0] o', '  assign o = i;\n', 'input logic [11:0] a, output logic [11:0] b', '  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));\n')
K['k14_func_arg_ret'] = kk('input U i, output U o', '  function automatic U f(U p); return p; endfunction\n  assign o = f(i);\n', TP, INST)
K['k15_body_var_ff'] = kk('input logic c, input U i, output logic [5:0] o', '  U r;\n  always_ff @(posedge c) r <= i;\n  assign o = r;\n', 'input logic c, ' + TP, '  lf #(.U(pq::rec_t)) c0 (.c(c), .i(a), .o(b));\n')
K['k16_body_var_ca'] = kk('input U i, output logic [5:0] o', '  U r;\n  assign r = i;\n  assign o = r;\n', TP, INST)
K['k17_body_var_comb'] = kk('input U i, output logic [5:0] o', '  U r;\n  always_comb r = i;\n  assign o = r;\n', TP, INST)
K['k18_input_only'] = kk('input U i, output logic [5:0] o', '  assign o = i;\n', TP, INST)
# override variants
K['k19_alias_of_alias'] = kk('input U i, output U o', '  assign o = i;\n', TP, INST, pkg='''
package pq;
  typedef logic [2:0] nib0_t;
  typedef nib0_t nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
''')
K['k20_array_of_typedef_member'] = kk('input U i, output U o', '  assign o = i;\n', 'input logic [8:0] a, output logic [8:0] b', INST, pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t [1:0] lo; logic [2:0] hi; } rec_t;
endpackage
''')
K['k21_enum_and_scalar'] = kk('input U i, output U o', '  assign o = i;\n', 'input logic [7:0] a, output logic [7:0] b', INST, pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef enum logic [1:0] { A0, A1 } md_t;
  typedef struct packed { md_t m; nib_t lo; logic [2:0] hi; } rec_t;
endpackage
''')
K['k22_one_bit_typedef'] = kk('input U i, output U o', '  assign o = i;\n', 'input logic [3:0] a, output logic [3:0] b', INST, pkg='''
package pq;
  typedef logic flag_t;
  typedef struct packed { flag_t f; logic [2:0] hi; } rec_t;
endpackage
''')
K['k23_signed_typedef'] = kk('input U i, output U o', '  assign o = i;\n', TP, INST, pkg='''
package pq;
  typedef logic signed [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
''')
K['k24_struct_alias_ovr'] = kk('input U i, output U o', '  assign o = i;\n', TP, '  lf #(.U(pq::rec2_t)) c0 (.i(a), .o(b));\n', pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef rec_t rec2_t;
endpackage
''')
K['k25_two_type_params'] = kk('input U i, input W j, output U o, output W p', '  assign o = i;\n  assign p = j;\n',
                              'input logic [5:0] a, input logic [3:0] a2, output logic [5:0] b, output logic [3:0] b2',
                              '  lf #(.U(pq::rec_t), .W(pq::rec4_t)) c0 (.i(a), .j(a2), .o(b), .p(b2));\n',
                              leaf_params='parameter type U = logic [5:0], parameter type W = logic [3:0]', pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef logic [1:0] two_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef struct packed { two_t lo; two_t hi; } rec4_t;
endpackage
''')
K['k26_relay'] = kk('input U i, output U o', '  assign o = i;\n', TP, '  mid #(.U(pq::rec_t)) m0 (.i(a), .o(b));\n',
                    extra='module mid #(parameter type U = logic [5:0]) (input U i, output U o);\n  lf #(.U(U)) c1 (.i(i), .o(o));\nendmodule\n')
K['k27_default_pkg'] = kk('input U i, output U o', '  assign o = i;\n', TP, '  lf c0 (.i(a), .o(b));\n', leaf_params='parameter type U = pq::rec_t')
K['k28_two_ovr_two_inst'] = kk('input U i, output U o', '  assign o = i;\n',
                               'input logic [5:0] a, output logic [5:0] b, input logic [3:0] a2, output logic [3:0] b2',
                               '  lf #(.U(pq::rec_t)) c0 (.i(a), .o(b));\n  lf #(.U(pq::rec4_t)) c1 (.i(a2), .o(b2));\n', pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef logic [1:0] two_t;
  typedef struct packed { nib_t lo; logic [2:0] hi; } rec_t;
  typedef struct packed { two_t lo; two_t hi; } rec4_t;
endpackage
''')
K['k29_gen_loop_inst'] = kk('input U i, output U o', '  assign o = i;\n', 'input logic [1:0][5:0] a, output logic [1:0][5:0] b',
                            '  for (genvar g = 0; g < 2; g++) begin : gk\n    lf #(.U(pq::rec_t)) c0 (.i(a[g]), .o(b[g]));\n  end\n')
K['k30_localparam_of_T'] = kk('input U i, output U o', '  localparam U Z = \'0;\n  assign o = i | Z;\n', TP, INST)
K['k31_gen_block_net'] = kk('input U i, output U o', '  for (genvar g = 0; g < 1; g++) begin : gb\n    U t;\n    assign t = i;\n    assign o = t;\n  end\n', TP, INST)
K['k32_mod_struct_holds_pkg'] = kk('input U i, output U o', '  assign o = i;\n', 'input logic [6:0] a, output logic [6:0] b',
                                   '  typedef struct packed { logic e; pq::rec_t r; } ms_t;\n  lf #(.U(ms_t)) c0 (.i(a), .o(b));\n')
K['k33_interface_tp'] = PKG + '''
interface ifk #(parameter type U = logic [5:0]);
  U d;
endinterface
module dut (input logic [5:0] a, output logic [5:0] b);
  ifk #(.U(pq::rec_t)) k ();
  assign k.d = a;
  assign b = k.d;
endmodule
'''
K['k34_import_bare_alwayscomb'] = kk('input U i, output U o', '  always_comb o = i;\n', TP, '  lf #(.U(rec_t)) c0 (.i(a), .o(b));\n').replace('module dut (', 'module dut import pq::*; (')
K['k35_union'] = kk('input U i, output U o', '  always_comb o = i;\n', 'input logic [2:0] a, output logic [2:0] b', INST, pkg='''
package pq;
  typedef logic [2:0] nib_t;
  typedef union packed { nib_t lo; logic [2:0] hi; } rec_t;
endpackage
''')
K['k36_output_first_comb'] = kk('output U o, input U i', '  always_comb o = i;\n', TP, INST)
K['k37_ctrl_ca'] = kk('input U i, output U o', '  assign o = i;\n', TP, INST)
for k, v in K.items():
    w('VK', k, v)
print(len(A), len(VP), len(K))
