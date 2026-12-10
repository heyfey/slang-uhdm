#!/usr/bin/env python3
# gen_v.py <out dir>: the held-out grid of law 3 (the element var of an
# unpacked array of a packed union written as a named type).
import os, sys
out = sys.argv[1]
U = "typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;"
UB = "typedef union packed {bit [7:0] lo; bit [7:0] hi;} word_u;"
PK = "package defs;\n  " + U + "\nendpackage\n"


def cell(name, src):
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)


def m(body, td=U, pre='', post='', hdr='dut'):
    return pre + f"module {hdr};\n" + (f"  {td}\n" if td else '') + body + "endmodule\n" + post


cell('v01_base', m("  word_u mem [4];\n"))
cell('v02_asc', m("  word_u mem [0:3];\n"))
cell('v03_desc', m("  word_u mem [3:0];\n"))
cell('v04_two_dims', m("  word_u mem [2][3];\n"))
cell('v05_twostate', m("  word_u mem [4];\n", td=UB))
cell('v06_struct_member', m("  word_u mem [4];\n", td="typedef struct packed {logic [3:0] a; logic [3:0] b;} pair_s;\n"
                            "  typedef union packed {pair_s p; logic [7:0] raw;} word_u;"))
cell('v07_pkg_qual', m("  defs::word_u mem [4];\n", td='', pre=PK))
cell('v08_pkg_wild', m("  import defs::*;\n  word_u mem [4];\n", td='', pre=PK))
cell('v09_pkg_wild_qual', m("  import defs::*;\n  defs::word_u mem [4];\n", td='', pre=PK))
cell('v10_pkg_expl', m("  import defs::word_u;\n  word_u mem [4];\n", td='', pre=PK))
cell('v11_pkg_hdr', m("  word_u mem [4];\n", td='', pre=PK, hdr='dut import defs::*; ()'))
cell('v12_unit', m("  word_u mem [4];\n", td='', pre=U + "\n"))
cell('v13_alias', m("  typedef word_u alt_u;\n  alt_u mem [4];\n"))
cell('v14_inline', m("  union packed {logic [7:0] lo; logic [7:0] hi;} mem [4];\n", td=''))
cell('v15_unpacked_union', m("  word_u mem [4];\n", td="typedef union {logic [7:0] lo; logic [7:0] hi;} word_u;"))
cell('v16_tagged', m("  word_u mem [4];\n", td="typedef union tagged packed {logic [7:0] lo; logic [7:0] hi;} word_u;"))
cell('v17_packed_dims', m("  word_u [1:0] mem [4];\n"))
cell('v18_td_packed_arr', m("  typedef word_u [1:0] pair_t;\n  pair_t mem [4];\n"))
cell('v19_queue', m("  word_u mem [$];\n"))
cell('v20_dyn', m("  word_u mem [];\n"))
cell('v21_assoc', m("  word_u mem [int];\n"))
cell('v22_net', m("  wire word_u mem [4];\n"))
cell('v23_port', PK + "module dut (input defs::word_u mem [4]);\nendmodule\n")
cell('v24_unp_struct_member', m("  struct {word_u m [2]; logic z;} s;\n"))
cell('v25_func_local', m("  function automatic logic [7:0] f();\n    word_u loc [2];\n    loc[0] = '0;\n"
                         "    return loc[0].lo;\n  endfunction\n"))
cell('v26_class_prop', "class holder;\n  " + U + "\n  word_u mem [4];\nendclass\nmodule dut;\n  holder h;\nendmodule\n")
cell('v27_initial_local', m("  initial begin : blk\n    word_u loc [2];\n    loc[0] = '0;\n  end\n"))
cell('v28_genfor3', m("  for (genvar i = 0; i < 3; i++) begin : g\n    word_u mem [4];\n  end\n"))
cell('v29_genif', m("  if (1) begin : g\n    word_u mem [4];\n  end\n"))
cell('v30_genmod', m("  for (genvar i = 0; i < 3; i++) begin : g\n    sub u ();\n  end\n", td='',
                     pre=PK + "module sub;\n  import defs::*;\n  word_u mem [4];\nendmodule\n"))
cell('v31_twice', m("  sub a ();\n  sub b ();\n", td='',
                    pre=PK + "module sub;\n  defs::word_u mem [4];\nendmodule\n"))
cell('v32_iface', "interface bus;\n  " + U + "\n  word_u mem [4];\nendinterface\nmodule dut;\n  bus b ();\nendmodule\n")
cell('v33_signed', m("  word_u mem [4];\n", td="typedef union packed signed {logic [7:0] lo; logic [7:0] hi;} word_u;"))
cell('v34_write', m("  word_u mem [4];\n  always_comb mem[1].lo = 8'h5;\n"))
cell('v35_var_kw', m("  var word_u mem [4];\n"))
cell('v36_one', m("  word_u mem [1];\n"))
cell('v37_param_size', m("  localparam int N = 3;\n  word_u mem [N];\n"))
cell('v38_init', m("  word_u mem [2] = '{default: '0};\n"))
cell('v39_task_local', m("  task automatic t();\n    word_u loc [2];\n    loc[1] = '1;\n  endtask\n"))
cell('v40_genfor3_twostate', m("  for (genvar i = 0; i < 3; i++) begin : g\n    word_u mem [4];\n  end\n", td=UB))
cell('v41_genfor3_pkg', m("  for (genvar i = 0; i < 3; i++) begin : g\n    defs::word_u mem [4];\n  end\n", td='', pre=PK))
cell('v42_genfor3_imp', m("  import defs::*;\n  for (genvar i = 0; i < 3; i++) begin : g\n    word_u mem [4];\n  end\n", td='', pre=PK))
cell('v43_two_arrays', m("  word_u mem [4];\n  word_u buf2 [2];\n"))
cell('v44_union_of_union', m("  word_u mem [4];\n", td="typedef union packed {logic [7:0] x; logic [7:0] y;} in_u;\n"
                             "  typedef union packed {in_u i; logic [7:0] raw;} word_u;"))
cell('v45_wide_member', m("  word_u mem [4];\n", td="typedef union packed {logic [15:0] w; logic [15:0] v;} word_u;"))
cell('v46_twostate_write', m("  word_u mem [4];\n  always_comb mem[2].hi = 8'h1;\n", td=UB))
