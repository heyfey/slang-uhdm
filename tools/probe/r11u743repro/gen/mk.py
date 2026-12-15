#!/usr/bin/env python3
# mk.py <root>: writes the grid cases of pass 743 (one dut.sv per case directory).
# Template: FuncStructValSimple's three packages (equal on the base) with one
# written member X whose right side is the property under test.
import os, sys
root = sys.argv[1]
def src(x, mt="int unsigned", locals_="", extra_body="", holder="module", calls=1):
    head = f"""package config_pkg;
  typedef struct packed {{
    bit                          RVC;
    int unsigned                 W;
    logic [15:0][63:0]           PMPCfgRstVal;
  }} cva6_user_cfg_t;
  typedef struct packed {{
    int unsigned FETCH_WIDTH;
    {mt} X;
    logic [15:0][63:0]           PMPCfgRstVal;
  }} cva6_cfg_t;
  typedef enum logic [1:0] {{ E0, E1, E2 }} e_t;
endpackage
package cva6_config_pkg;
  localparam CVA6ConfigCExtEn = 1;
  localparam CVA6ConfigW = 32;
  localparam config_pkg::cva6_user_cfg_t cva6_cfg = '{{
      RVC: bit'(CVA6ConfigCExtEn),
      W: unsigned'(CVA6ConfigW),
      PMPCfgRstVal: {{16{{64'h0}}}}
  }};
endpackage
package build_config_pkg;
  function automatic config_pkg::cva6_cfg_t build_config_func(config_pkg::cva6_user_cfg_t CVA6Cfg);
{locals_}    config_pkg::cva6_cfg_t cfg;
    cfg.PMPCfgRstVal = CVA6Cfg.PMPCfgRstVal;
    cfg.FETCH_WIDTH = 32;
{extra_body}    cfg.X = {x};
    return cfg;
  endfunction
endpackage
"""
    if holder == "module":
        top = "module top();\n" + "".join(
            f"  parameter config_pkg::cva6_cfg_t CVA6Cfg{'' if i == 0 else i} = build_config_pkg::build_config_func(cva6_config_pkg::cva6_cfg);\n"
            for i in range(calls)) + "endmodule\n"
    elif holder == "package":
        top = ("package hold_pkg;\n  localparam config_pkg::cva6_cfg_t CVA6Cfg = build_config_pkg::build_config_func(cva6_config_pkg::cva6_cfg);\nendpackage\n"
               "module top();\n  localparam int unsigned Q = hold_pkg::CVA6Cfg.FETCH_WIDTH;\nendmodule\n")
    elif holder == "two_inst":
        top = ("module leaf();\n  parameter config_pkg::cva6_cfg_t CVA6Cfg = build_config_pkg::build_config_func(cva6_config_pkg::cva6_cfg);\nendmodule\n"
               "module top();\n  leaf u1();\n  leaf u2();\nendmodule\n")
    elif holder == "gen3":
        top = ("module leaf();\n  parameter config_pkg::cva6_cfg_t CVA6Cfg = build_config_pkg::build_config_func(cva6_config_pkg::cva6_cfg);\nendmodule\n"
               "module top();\n  for (genvar g = 0; g < 3; g++) begin : gl\n    leaf u();\n  end\nendmodule\n")
    elif holder == "none":
        top = "module top();\nendmodule\n"
    return head + top
cases = {}
def case(grid, name, x, **kw):
    cases[(grid, name)] = src(x, **kw)
# T: the taken arm of a conditional
case("T", "t01_lit_true", "(CVA6Cfg.W == 32) ? 32 : 64")
case("T", "t02_lit_false", "(CVA6Cfg.W == 64) ? 32 : 64")
case("T", "t03_lit_plain", "32")
case("T", "t04_div_arm", "(CVA6Cfg.W == 32) ? (CVA6Cfg.W / 2) : 64")
case("T", "t05_clog2_arm", "(CVA6Cfg.W == 32) ? $clog2(CVA6Cfg.W) : 64")
case("T", "t06_formal_arm", "(CVA6Cfg.W == 16) ? 1 : CVA6Cfg.W")
case("T", "t07_nested", "(CVA6Cfg.W == 64) ? 1 : (CVA6Cfg.W == 32) ? 2 : 3")
case("T", "t08_sized_bit", "(CVA6Cfg.W == 32) ? 1'b1 : 1'b0", mt="bit")
case("T", "t09_same_vals", "(CVA6Cfg.W == 32) ? 4 : 4")
case("T", "t10_enum_arm", "(CVA6Cfg.W == 32) ? config_pkg::E1 : config_pkg::E2")
case("T", "t11_local_cond", "L ? 32 : 64", locals_="    bit L = (CVA6Cfg.W == 32);\n")
case("T", "t12_sized_dec", "(CVA6Cfg.W == 32) ? 32'd7 : 32'd9")
case("T", "t13_fill_arm", "(CVA6Cfg.W == 32) ? '1 : '0")
case("T", "t14_bit_cond", "CVA6Cfg.RVC ? 32 : 64")
case("T", "t15_clog2_tie", "(CVA6Cfg.RVC == 1'b1) ? $clog2(cfg.FETCH_WIDTH / 16) : 1")
case("T", "t16_div_plain", "CVA6Cfg.W / 2")
case("T", "t17_clog2_plain", "$clog2(CVA6Cfg.W)")
case("T", "t18_formal_plain", "CVA6Cfg.W")
case("T", "t19_self_cond", "(cfg.FETCH_WIDTH == 32) ? 5 : 6")
case("T", "t20_self_cond_false", "(cfg.FETCH_WIDTH == 64) ? 5 : 6")
case("P", "p01_cast_bit_read", "CVA6Cfg.RVC", mt="bit")
case("P", "p02_cast_bit_tern", "(CVA6Cfg.W == 16) ? 1'b0 : CVA6Cfg.RVC", mt="bit")
# L: a read of a local
case("L", "l01_tern_bit", "L", mt="bit", locals_="    bit L = (CVA6Cfg.W == 32) ? 1'b1 : 1'b0;\n")
case("L", "l02_clog2", "L", locals_="    int unsigned L = $clog2(CVA6Cfg.W);\n")
case("L", "l03_lit", "L", locals_="    int unsigned L = 7;\n")
case("L", "l05_tern_cast", "unsigned'(L)", locals_="    int unsigned L = (CVA6Cfg.W == 32) ? 5 : 4;\n")
case("L", "l06_two_writes", "L", locals_="    int unsigned L = 3;\n", extra_body="    L = 4;\n")
case("L", "l07_tern_int", "L", locals_="    int unsigned L = (CVA6Cfg.W == 32) ? 5 : 4;\n")
case("L", "l08_add", "L", locals_="    int unsigned L = CVA6Cfg.W + 1;\n")
case("L", "l09_formal_read", "L", locals_="    int unsigned L = CVA6Cfg.W;\n")
case("L", "l10_chain", "L2", locals_="    int unsigned L = (CVA6Cfg.W == 32) ? 5 : 4;\n    int unsigned L2 = L;\n")
case("L", "l11_tern_direct", "(CVA6Cfg.W == 32) ? 5 : 4")
case("L", "l12_lit_direct", "7")
# H: who holds the call, how many evaluations
T01 = "(CVA6Cfg.W == 32) ? 32 : 64"
L01 = dict(mt="bit", locals_="    bit L = (CVA6Cfg.W == 32) ? 1'b1 : 1'b0;\n")
for tag, hold, calls in (("pkg", "package", 1), ("two_inst", "two_inst", 1), ("gen3", "gen3", 1),
                         ("two_calls", "module", 2), ("none", "none", 1)):
    case("H", f"h_t01_{tag}", T01, holder=hold, calls=calls)
    case("H", f"h_l01_{tag}", "L", holder=hold, calls=calls, **L01)
# M: the builder is a module function (no package body listing)
mf = src(T01).replace("package build_config_pkg;\n", "").replace("endpackage\nmodule top();\n  parameter config_pkg::cva6_cfg_t CVA6Cfg = build_config_pkg::build_config_func", "module top();\n  parameter config_pkg::cva6_cfg_t CVA6Cfg = build_config_func")
mf = mf.replace("  function automatic config_pkg::cva6_cfg_t build_config_func", "XXFN")
fn_start = mf.index("XXFN"); fn_end = mf.index("  endfunction\n") + len("  endfunction\n")
fn = mf[fn_start:fn_end].replace("XXFN", "  function automatic config_pkg::cva6_cfg_t build_config_func")
mf = mf[:fn_start] + mf[fn_end:]
mf = mf.replace("module top();\n", "module top();\n" + fn)
cases[("M", "m01_t01_modfn")] = mf
# P03: the caller pattern is a module localparam (no package holds it)
p3 = src("CVA6Cfg.RVC", mt="bit")
p3 = p3.replace("build_config_pkg::build_config_func(cva6_config_pkg::cva6_cfg)", "build_config_pkg::build_config_func(ucfg)")
p3 = p3.replace("module top();\n", "module top();\n  localparam config_pkg::cva6_user_cfg_t ucfg = '{RVC: bit'(1), W: unsigned'(32), PMPCfgRstVal: {16{64'h0}}};\n")
cases[("P", "p03_cast_bit_modpat")] = p3
for (g, n), text in cases.items():
    d = os.path.join(root, g, n); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, "dut.sv"), "w").write(text)
print(len(cases))
