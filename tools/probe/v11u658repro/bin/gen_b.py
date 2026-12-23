#!/usr/bin/env python3
# gen_b.py <out dir>: the held-out grid of law 2 (a binary-operation bound of
# a package typedef of a packed array of an aggregate).
import os, sys
out = sys.argv[1]

ELEM = {
    'enum': "typedef enum logic [1:0] {OP_A, OP_B, OP_C} op_e;",
    'struct': "typedef struct packed {logic [1:0] f;} op_e;",
    'union': "typedef union packed {logic [1:0] f; logic [1:0] g;} op_e;",
    'logic': "typedef logic [1:0] op_e;",
    'enumalias': "typedef enum logic [1:0] {OP_A, OP_B, OP_C} op0_e;\n  typedef op0_e op_e;",
}


def cell(name, src):
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)


def pkg(dims, elem='enum', params="  parameter int WIDTH = 4;\n", extra='',
        use="  regs::slots_t q;\n", mhead='', after=''):
    return ("package regs;\n" + params + "  " + ELEM[elem] + "\n" +
            f"  typedef op_e {dims} slots_t;\n" + extra + "endpackage\n" +
            f"module dut{mhead};\n" + use + "endmodule\n" + after)


# the operator (right bound, ascending)
for nm, b in [('b01_sub', 'WIDTH-1'), ('b02_add', 'WIDTH+1'), ('b03_mul', 'WIDTH*2'),
              ('b04_div', 'WIDTH/2'), ('b05_shl', 'WIDTH<<1'), ('b06_mod', 'WIDTH%3'),
              ('b07_lt', '(WIDTH>1)'), ('b08_sub3', 'WIDTH-1-1-1'), ('b09_sub4', 'WIDTH-1-1-1-1'),
              ('b10_parl', '(WIDTH-1)-1'), ('b11_rnest', 'WIDTH-(1+1)'), ('b12_paren', '(WIDTH-1)'),
              ('b13_neg', '-WIDTH+5'), ('b14_lit_l', "4'd5-WIDTH"), ('b15_unsz_l', "'d5-WIDTH"),
              ('b16_unszh_r', "WIDTH-'h1"), ('b17_szh_r', "WIDTH-4'h1"), ('b18_clog2', '$clog2(WIDTH)-1'),
              ('b19_bits', '$bits(op_e)-1'), ('b20_add_unszd', "WIDTH+'d1"), ('b21_add_szd', "WIDTH+4'd1"),
              ('b22_pow', 'WIDTH**1'), ('b23_and', 'WIDTH&7'), ('b24_mulparen', '(WIDTH*2)-1'),
              ('b25_bare', 'WIDTH'), ('b26_lit', '3')]:
    cell(nm, pkg(f"[0:{b}]"))
# the operands
cell('b30_lp', pkg("[0:DEPTH-1]", params="  localparam int DEPTH = 4;\n"))
cell('b31_untyped', pkg("[0:DEPTH-1]", params="  parameter DEPTH = 4;\n"))
cell('b32_enum_impl_sub', pkg("[0:OP_C-1]", params=''))
cell('b33_enum_impl_add', pkg("[0:OP_C+1]", params=''))
cell('b34_enum_expl_add', "package regs;\n  typedef enum logic [1:0] {OP_A, OP_B, OP_C=2} op_e;\n"
     "  typedef op_e [0:OP_C+1] slots_t;\nendpackage\nmodule dut;\n  regs::slots_t q;\nendmodule\n")
cell('b35_enum_expl_sub', "package regs;\n  typedef enum logic [1:0] {OP_A, OP_B, OP_C=2} op_e;\n"
     "  typedef op_e [0:OP_C-1] slots_t;\nendpackage\nmodule dut;\n  regs::slots_t q;\nendmodule\n")
cell('b36_two_params', pkg("[0:WIDTH+DEPTH]", params="  parameter int WIDTH = 4;\n  parameter int DEPTH = 2;\n"))
cell('b37_intuns', pkg("[0:WIDTH+1]", params="  parameter int unsigned WIDTH = 4;\n"))
cell('b38_param_of_param', pkg("[0:DEPTH+1]", params="  parameter int WIDTH = 4;\n  parameter int DEPTH = WIDTH-1;\n"))
# which bound, which direction
cell('b40_left_desc', pkg("[WIDTH-1:0]"))
cell('b41_both', pkg("[WIDTH+1:WIDTH-2]"))
cell('b42_left_add', pkg("[WIDTH+1:0]"))
cell('b43_asc_left', pkg("[WIDTH-3:WIDTH]"))
# the element
for e in ['struct', 'union', 'logic', 'enumalias']:
    cell(f'b50_elem_{e}', pkg("[0:WIDTH-1]", elem=e))
    cell(f'b51_elem_{e}_add', pkg("[0:WIDTH+1]", elem=e))
cell('b52_inline_struct', "package regs;\n  parameter int WIDTH = 4;\n"
     "  typedef struct packed {logic [1:0] f;} [0:WIDTH-1] slots_t;\nendpackage\n"
     "module dut;\n  regs::slots_t q;\nendmodule\n")
# the dimensions
cell('b55_two_dims', pkg("[0:WIDTH-1][1:0]"))
cell('b56_two_dims_inner', pkg("[1:0][0:WIDTH-1]"))
cell('b57_unpacked', "package regs;\n  parameter int WIDTH = 4;\n  " + ELEM['enum'] +
     "\n  typedef op_e slots_t [0:WIDTH-1];\nendpackage\nmodule dut;\n  regs::slots_t q;\nendmodule\n")
cell('b58_typedef_of_arr', pkg("[0:WIDTH-1]", extra="  typedef slots_t [1:0] grid_t;\n",
                               use="  regs::grid_t q;\n"))
cell('b59_alias_twin', pkg("[0:WIDTH-1]", extra="  typedef slots_t slots2_t;\n",
                           use="  regs::slots2_t q;\n"))
# where the typedef stands
cell('b60_module', "module dut;\n  parameter int WIDTH = 4;\n  " + ELEM['enum'] +
     "\n  typedef op_e [0:WIDTH-1] slots_t;\n  slots_t q;\nendmodule\n")
cell('b61_unit', "parameter int WIDTH = 4;\n" + ELEM['enum'] +
     "\ntypedef op_e [0:WIDTH-1] slots_t;\nmodule dut;\n  slots_t q;\nendmodule\n")
cell('b62_iface', "interface bus;\n  parameter int WIDTH = 4;\n  " + ELEM['enum'] +
     "\n  typedef op_e [0:WIDTH-1] slots_t;\n  slots_t q;\nendinterface\nmodule dut;\n  bus b ();\nendmodule\n")
cell('b63_class', "class cfg;\n  parameter int WIDTH = 4;\n  " + ELEM['enum'] +
     "\n  typedef op_e [0:WIDTH-1] slots_t;\n  slots_t q;\nendclass\nmodule dut;\n  cfg c;\nendmodule\n")
# how the typedef is used and reached (the import axis)
cell('b70_unused', pkg("[0:WIDTH-1]", use=''))
cell('b71_param_type', pkg("[0:WIDTH-1]", use="  parameter regs::slots_t P = '0;\n"))
cell('b72_port', pkg("[0:WIDTH-1]", use='', mhead='(input regs::slots_t q)'))
cell('b73_struct_member', pkg("[0:WIDTH-1]", use="  struct packed {regs::slots_t m;} s;\n"))
cell('b74_wild_bare', pkg("[0:WIDTH-1]", use="  import regs::*;\n  slots_t q;\n"))
cell('b75_wild_qual', pkg("[0:WIDTH-1]", use="  import regs::*;\n  regs::slots_t q;\n"))
cell('b76_expl_imp', pkg("[0:WIDTH-1]", use="  import regs::slots_t;\n  slots_t q;\n"))
cell('b77_hdr_imp', pkg("[0:WIDTH-1]", use="  slots_t q;\n", mhead=' import regs::*; ()'))
cell('b78_pkg_var', pkg("[0:WIDTH-1]", extra="  slots_t pq;\n", use="  logic z;\n"))
cell('b79_two_users', pkg("[0:WIDTH-1]", use="  regs::slots_t q;\n  regs::slots_t r;\n"))
# generate scopes
cell('b80_genfor3', pkg("[0:WIDTH-1]", use="  for (genvar i = 0; i < 3; i++) begin : g\n"
                        "    regs::slots_t q;\n  end\n"))
cell('b81_genif', pkg("[0:WIDTH-1]", use="  if (1) begin : g\n    regs::slots_t q;\n  end\n"))
cell('b82_genmod', pkg("[0:WIDTH-1]", use="  for (genvar i = 0; i < 3; i++) begin : g\n"
                       "    sub u ();\n  end\n", after="module sub;\n  regs::slots_t q;\nendmodule\n"))
cell('b83_twice', pkg("[0:WIDTH-1]", use="  sub a ();\n  sub b ();\n",
                      after="module sub;\n  regs::slots_t q;\nendmodule\n"))
cell('b84_genfor3_unsz', pkg("[0:WIDTH-'d1]", use="  for (genvar i = 0; i < 3; i++) begin : g\n"
                             "    regs::slots_t q;\n  end\n"))
cell('b85_genfor3_szd', pkg("[0:WIDTH-4'd1]", use="  for (genvar i = 0; i < 3; i++) begin : g\n"
                            "    regs::slots_t q;\n  end\n"))
cell('b86_genfor3_add', pkg("[0:WIDTH+'d1]", use="  for (genvar i = 0; i < 3; i++) begin : g\n"
                            "    regs::slots_t q;\n  end\n"))
cell('b87_genfor2_struct', pkg("[0:WIDTH-1]", elem='struct',
                               use="  for (genvar i = 0; i < 2; i++) begin : g\n    regs::slots_t q;\n  end\n"))
