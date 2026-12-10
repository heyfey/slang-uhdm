#!/usr/bin/env python3
# gen_k.py <out dir>: the held-out grid of law 1 (override actual over an
# enum constant).  One dut.sv per cell.
import os, sys
out = sys.argv[1]

CHILD = "module leaf #(parameter int W = 1) ();\nendmodule\n"


def cell(name, src):
    d = os.path.join(out, name)
    os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(src)


def mod(enum, actual, child=CHILD, pre='', extra='', inst=None, hdr='dut'):
    inst = inst or f"  leaf #(.W({actual})) u_leaf ();\n"
    return (pre + child + f"module {hdr};\n" + (f"  {enum}\n" if enum else '') +
            extra + inst + "endmodule\n")


EN = "typedef enum {RED, GREEN, BLUE} color_e;"
# the value of the constant
cell('k01_impl_third', mod(EN, 'BLUE+2'))
cell('k02_impl_first', mod(EN, 'RED+2'))
cell('k03_after_expl', mod("typedef enum {RED=4, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k04_expl_dec', mod("typedef enum {RED, GREEN, BLUE=2} color_e;", 'BLUE+2'))
cell('k05_expl_szd', mod("typedef enum {RED, GREEN, BLUE=32'd2} color_e;", 'BLUE+2'))
cell('k06_expl_unszd', mod("typedef enum {RED, GREEN, BLUE='d2} color_e;", 'BLUE+2'))
cell('k07_expl_unszh', mod("typedef enum {RED, GREEN, BLUE='h2} color_e;", 'BLUE+2'))
cell('k08_expl_expr', mod("typedef enum {RED, GREEN, BLUE=1+1} color_e;", 'BLUE+2'))
cell('k09_expl_param', mod("typedef enum {RED, GREEN, BLUE=TWO} color_e;", 'BLUE+2',
                           extra='') .replace("module dut;\n", "module dut;\n  localparam int TWO = 2;\n"))
cell('k10_neg_pred', mod("typedef enum {RED=-3, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k11_expl_szb', mod("typedef enum {RED, GREEN, BLUE=32'b10} color_e;", 'BLUE+2'))
# the base type of the enum
cell('k12_base_logic4', mod("typedef enum logic [3:0] {RED, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k13_base_bit8', mod("typedef enum bit [7:0] {RED, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k14_base_intuns', mod("typedef enum int unsigned {RED, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k15_base_integer', mod("typedef enum integer {RED, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k16_base_byte', mod("typedef enum byte {RED, GREEN, BLUE} color_e;", 'BLUE+2'))
cell('k17_base_logic4_expl', mod("typedef enum logic [3:0] {RED, GREEN, BLUE=4'd2} color_e;", 'BLUE+2'))
cell('k18_base_logic4_after', mod("typedef enum logic [3:0] {RED=4'd4, GREEN, BLUE} color_e;", 'BLUE+2'))
# where the enum stands / import axis
PK = "package colors;\n  typedef enum {RED, GREEN, BLUE} color_e;\nendpackage\n"
cell('k20_pkg_qual', mod('', 'colors::BLUE+2', pre=PK))
cell('k21_pkg_wild_bare', mod('', 'BLUE+2', pre=PK, extra='  import colors::*;\n'))
cell('k22_pkg_wild_qual', mod('', 'colors::BLUE+2', pre=PK, extra='  import colors::*;\n'))
cell('k23_pkg_expl_imp', mod('', 'BLUE+2', pre=PK, extra='  import colors::BLUE;\n'))
cell('k24_pkg_hdr_imp', mod('', 'BLUE+2', pre=PK, hdr='dut import colors::*; ()'))
cell('k25_unit', mod('', 'BLUE+2', pre="typedef enum {RED, GREEN, BLUE} color_e;\n"))
cell('k26_anon_enum_var', mod("enum {RED, GREEN, BLUE} col;", 'BLUE+2'))
cell('k27_alias', mod(EN + "\n  typedef color_e hue_e;", 'BLUE+2'))
PKX = "package colors;\n  typedef enum {RED, GREEN, BLUE=2} color_e;\nendpackage\n"
cell('k28_pkg_expl_qual', mod('', 'colors::BLUE+2', pre=PKX))
# the operators around the constant
for nm, act in [('k30_sub', 'BLUE-1'), ('k31_radd', '2+BLUE'), ('k32_uplus', '+BLUE'),
                ('k33_uminus', '-BLUE+5'), ('k34_shl', 'BLUE<<1'), ('k35_mul', 'BLUE*2'),
                ('k36_tern_in', '(1 ? BLUE : RED)+1'), ('k37_tern_out', '1 ? BLUE+1 : 0'),
                ('k38_concat', '{BLUE}+1'), ('k39_cast', 'int\'(BLUE)+1'),
                ('k40_clog2', '$clog2(BLUE)+1'), ('k41_bare', 'BLUE'),
                ('k42_two', 'BLUE+GREEN'), ('k43_lp', 'BLUE+TWO'),
                ('k44_szd', "BLUE+4'd2"), ('k45_unszd', "BLUE+'d2"),
                ('k46_szb', "BLUE+2'b10"), ('k47_unszh', "BLUE+'h2"),
                ('k48_paren', '(BLUE+2)'), ('k49_addadd', 'BLUE+1+1'),
                ('k50_or', 'BLUE|1'), ('k51_mixed_expl', 'GREEN+BLUE'),
                ('k52_uplus_add', '+BLUE+1')]:
    e = EN
    if nm == 'k51_mixed_expl':
        e = "typedef enum {RED, GREEN=5, BLUE} color_e;"
    src = mod(e, act)
    if nm == 'k43_lp':
        src = src.replace("module dut;\n", "module dut;\n  localparam TWO = 2;\n")
    cell(nm, src)
# the place
cell('k60_ordered', mod(EN, '', inst="  leaf #(BLUE+2) u_leaf ();\n"))
cell('k61_defparam', mod(EN, '', inst="  leaf u_leaf ();\n  defparam u_leaf.W = BLUE+2;\n"))
cell('k62_genfor3', mod(EN, '', inst="  for (genvar i = 0; i < 3; i++) begin : g\n"
                        "    leaf #(.W(BLUE+2)) u_leaf ();\n  end\n"))
cell('k63_genfor3_gv', mod(EN, '', inst="  for (genvar i = 0; i < 3; i++) begin : g\n"
                           "    leaf #(.W(BLUE+i)) u_leaf ();\n  end\n"))
cell('k64_genfor3_lits', mod(EN, '', inst="  for (genvar i = 0; i < 3; i++) begin : g\n"
                             "    leaf #(.W(BLUE+4'd2)) a ();\n    leaf #(.W(BLUE+'d2)) b ();\n"
                             "    leaf #(.W(BLUE+'h3)) c ();\n  end\n"))
cell('k65_genif', mod(EN, '', inst="  if (1) begin : g\n    leaf #(.W(BLUE+2)) u_leaf ();\n  end\n"))
cell('k66_instarr', mod(EN, '', inst="  leaf #(.W(BLUE+2)) u_leaf [2:0] ();\n"))
cell('k67_twice', mod(EN, '', inst="  leaf #(.W(BLUE+2)) a ();\n  leaf #(.W(BLUE+2)) b ();\n"))
cell('k68_genfor1', mod(EN, '', inst="  for (genvar i = 0; i < 1; i++) begin : g\n"
                        "    leaf #(.W(BLUE+2)) u_leaf ();\n  end\n"))
cell('k69_genfor2', mod(EN, '', inst="  for (genvar i = 0; i < 2; i++) begin : g\n"
                        "    leaf #(.W(BLUE+2)) u_leaf ();\n  end\n"))
cell('k70_hop_lp', mod(EN, 'L', extra="  localparam int L = BLUE+2;\n"))
cell('k71_hop_enumlp', mod(EN, 'L+2', extra="  localparam L = BLUE;\n"))
cell('k72_mid_chain', CHILD.replace('leaf', 'leaf2') +
     "module mid #(parameter int V = 1) ();\n  leaf2 #(.W(V+1)) u2 ();\nendmodule\n"
     "module dut;\n  " + EN + "\n  mid #(.V(BLUE+2)) u_mid ();\nendmodule\n")
cell('k73_genmod', "module leaf #(parameter int W = 1) ();\nendmodule\n"
     "module mid ();\n  " + EN + "\n  for (genvar i = 0; i < 3; i++) begin : g\n"
     "    leaf #(.W(BLUE+2)) u_leaf ();\n  end\nendmodule\n"
     "module dut;\n  mid a ();\n  mid b ();\nendmodule\n")
# target type of the overridden parameter
for nm, ty in [('k80_tgt_intuns', 'int unsigned'), ('k81_tgt_logic8', 'logic [7:0]'),
               ('k82_tgt_untyped', ''), ('k83_tgt_integer', 'integer'),
               ('k84_tgt_bit4', 'bit [3:0]'), ('k85_tgt_longint', 'longint')]:
    ch = f"module leaf #(parameter {ty} W = 1) ();\nendmodule\n".replace('  ', ' ')
    cell(nm, mod(EN, 'BLUE+2', child=ch))
# a parameter's own default (no override): the elab caller of the helper
PKD = PK
for nm, ty in [('k90_own_int', 'int'), ('k91_own_untyped', ''), ('k92_own_intuns', 'int unsigned'),
               ('k93_own_logic8', 'logic [7:0]')]:
    cell(nm, PKD + f"module leaf import colors::*; #(parameter {ty} W = BLUE+2) ();\nendmodule\n"
         "module dut;\n  leaf u_leaf ();\nendmodule\n")
cell('k94_own_local_int', "module dut;\n  " + EN + "\n  localparam int W = BLUE+2;\n"
     "  logic [W-1:0] v;\nendmodule\n")
cell('k95_own_param_int', "module dut #(parameter int W = 1);\n  " + EN + "\n  localparam int Q = BLUE+2;\n"
     "  parameter int R = BLUE+2;\nendmodule\n")
cell('k96_own_pkgparam', "package colors;\n  typedef enum {RED, GREEN, BLUE} color_e;\n"
     "  parameter int W = BLUE+2;\nendpackage\nmodule dut;\n  import colors::*;\n"
     "  logic [W-1:0] v;\nendmodule\n")
cell('k97_typeparam_dim', "module leaf #(parameter type T = logic) ();\n  T v;\nendmodule\n"
     "module dut;\n  " + EN + "\n  leaf #(.T(logic [BLUE+2:0])) u_leaf ();\nendmodule\n")
cell('k98_class_enum', "class cfg;\n  typedef enum {RED, GREEN, BLUE} color_e;\nendclass\n" +
     mod('', 'cfg::BLUE+2'))
