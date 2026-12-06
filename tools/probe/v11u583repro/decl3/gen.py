#!/usr/bin/env python3
"""gen.py <out dir> — round 3 of v11u583: the DECLARATION axis around the
member read `D.a` in a reading pattern `C = '{a: D.a, b: 3}`: how the base D
and the reader C are declared (type form, home, parameter kind, order).
Writes <out>/<cell>/dut.sv.  Pairs differ in the one property named."""
import os, sys

S = "typedef struct packed { int a; int b; } cfg_t;"
TOP = "module top (output int o);\n  assign o = p::C.b;\nendmodule\n"


def pkg(body, top=TOP, pre=""):
    return pre + "package p;\n" + "".join("  " + l + "\n" for l in body) + "endpackage\n" + top


C = {}
# --- the boundary in the package (minimal pairs against d00) ---------------
C["d00_direct"] = pkg([S, "localparam cfg_t D = '{a: 1, b: 2};",
                       "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d01_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                      "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d01u_alias_unused"] = pkg([S, "typedef cfg_t alias_t;", "localparam cfg_t D = '{a: 1, b: 2};",
                              "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d02_alias2"] = pkg([S, "typedef cfg_t alias_t;", "typedef alias_t alias2_t;",
                       "localparam alias2_t D = '{a: 1, b: 2};",
                       "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d03_alias_scoped"] = pkg([S, "typedef p::cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                             "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d04_reader_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam cfg_t D = '{a: 1, b: 2};",
                             "localparam alias_t C = '{a: D.a, b: 3};"])
C["d05_both_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                           "localparam alias_t C = '{a: D.a, b: 3};"])
C["d06_other_struct"] = pkg([S, "typedef struct packed { int a; int b; } oth_t;",
                             "localparam oth_t D = '{a: 1, b: 2};",
                             "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d07_anon_struct"] = pkg([S, "localparam struct packed { int a; int b; } D = '{a: 1, b: 2};",
                            "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d08_typeparam"] = pkg([S, "parameter type T = cfg_t;", "localparam T D = '{a: 1, b: 2};",
                          "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d08c_typeparam_ctl"] = pkg([S, "parameter type T = cfg_t;", "localparam cfg_t D = '{a: 1, b: 2};",
                               "localparam cfg_t C = '{a: D.a, b: 3};"])
C["d09_param_alias"] = pkg([S, "typedef cfg_t alias_t;", "parameter alias_t D = '{a: 1, b: 2};",
                            "parameter cfg_t C = '{a: D.a, b: 3};"])
C["d09c_param_direct"] = pkg([S, "parameter cfg_t D = '{a: 1, b: 2};",
                              "parameter cfg_t C = '{a: D.a, b: 3};"])
C["d10_alias_dim"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                          "localparam cfg_t C = '{a: D.a, b: 3};",
                          "localparam cfg_t E = '{a: D.b, b: 4};"])
C["d10c_direct_two"] = pkg([S, "localparam cfg_t D = '{a: 1, b: 2};",
                            "localparam cfg_t C = '{a: D.a, b: 3};",
                            "localparam cfg_t E = '{a: D.b, b: 4};"])
C["d11_alias_chain"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                            "localparam cfg_t D2 = D;", "localparam cfg_t C = '{a: D2.a, b: 3};"])
C["d11c_direct_chain"] = pkg([S, "localparam cfg_t D = '{a: 1, b: 2};",
                              "localparam cfg_t D2 = D;", "localparam cfg_t C = '{a: D2.a, b: 3};"])
C["d12_chain_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam cfg_t D = '{a: 1, b: 2};",
                            "localparam alias_t D2 = D;", "localparam cfg_t C = '{a: D2.a, b: 3};"])

# --- other packages ---------------------------------------------------------
SP = "package s;\n  " + S + "\nendpackage\n"
C["e00_other_struct_scoped"] = pkg(["localparam s::cfg_t D = '{a: 1, b: 2};",
                                    "localparam s::cfg_t C = '{a: D.a, b: 3};"], pre=SP)
C["e01_other_struct_import"] = pkg(["import s::*;", "localparam cfg_t D = '{a: 1, b: 2};",
                                    "localparam cfg_t C = '{a: D.a, b: 3};"], pre=SP)
C["e02_alias_other_pkg"] = pkg(["localparam q::alias_t D = '{a: 1, b: 2};",
                                "localparam s::cfg_t C = '{a: D.a, b: 3};"],
                               pre=SP + "package q;\n  typedef s::cfg_t alias_t;\nendpackage\n")
C["e03_local_alias_of_other"] = pkg(["typedef s::cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                     "localparam s::cfg_t C = '{a: D.a, b: 3};"], pre=SP)
C["e04_base_in_other_pkg_alias"] = pkg(["import s::cfg_t;", "localparam cfg_t C = '{a: s::D.a, b: 3};"],
                                       pre="package s;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                       "  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n")
C["e04c_base_in_other_pkg_direct"] = pkg(["import s::cfg_t;", "localparam cfg_t C = '{a: s::D.a, b: 3};"],
                                         pre="package s;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                         "  localparam cfg_t D = '{a: 1, b: 2};\nendpackage\n")

# --- unpacked struct --------------------------------------------------------
U = "typedef struct { int a; int b; } cfg_t;"
C["f00_unpacked_direct"] = pkg([U, "localparam cfg_t D = '{a: 1, b: 2};",
                                "localparam cfg_t C = '{a: D.a, b: 3};"])
C["f01_unpacked_alias"] = pkg([U, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                               "localparam cfg_t C = '{a: D.a, b: 3};"])

# --- other member kinds beside the read -------------------------------------
E = "typedef enum int { E0, E1, E2 } e_t;"
SE = "typedef struct packed { e_t e; int a; } cfg_t;"
C["g00_enum_direct"] = pkg([E, SE, "localparam cfg_t D = '{e: E2, a: 1};",
                            "localparam cfg_t C = '{e: D.e, a: D.a};"],
                           top="module top (output int o);\n  assign o = p::C.a;\nendmodule\n")
C["g01_enum_alias"] = pkg([E, SE, "typedef cfg_t alias_t;", "localparam alias_t D = '{e: E2, a: 1};",
                           "localparam cfg_t C = '{e: D.e, a: D.a};"],
                          top="module top (output int o);\n  assign o = p::C.a;\nendmodule\n")
C["g02_arr_direct"] = pkg([S, "localparam int ARR [2] = '{5, 6};", "localparam cfg_t D = '{a: 1, b: 2};",
                           "localparam cfg_t C = '{a: D.a, b: ARR[1]};"])
C["g03_arr_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam int ARR [2] = '{5, 6};",
                          "localparam alias_t D = '{a: 1, b: 2};",
                          "localparam cfg_t C = '{a: D.a, b: ARR[1]};"])

# --- module, interface, $unit homes -----------------------------------------
def mod(body, kw="module", name="top", tail=""):
    return (f"{kw} {name} (output int o);\n" + "".join("  " + l + "\n" for l in body)
            + f"  assign o = C.b;\nend{kw}\n" + tail)


C["h00_mod_direct"] = mod([S, "localparam cfg_t D = '{a: 1, b: 2};", "localparam cfg_t C = '{a: D.a, b: 3};"])
C["h01_mod_alias"] = mod([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                          "localparam cfg_t C = '{a: D.a, b: 3};"])
C["h02_mod_param_alias"] = ("module m #(parameter p::alias_t D = '{a: 1, b: 2},\n"
                            "           parameter p::cfg_t C = '{a: D.a, b: 3}) (output int o);\n"
                            "  assign o = C.b;\nendmodule\nmodule top (output int o);\n  m u (.o(o));\nendmodule\n")
C["h02_mod_param_alias"] = "package p;\n  " + S + "\n  typedef cfg_t alias_t;\nendpackage\n" + C["h02_mod_param_alias"]
C["h02c_mod_param_direct"] = C["h02_mod_param_alias"].replace("p::alias_t D", "p::cfg_t D")
C["h03_mod_param_alias_ovr"] = C["h02_mod_param_alias"].replace("m u (.o(o))", "m #(.D('{a: 7, b: 8})) u (.o(o))")
C["h03c_mod_param_direct_ovr"] = C["h02c_mod_param_direct"].replace("m u (.o(o))", "m #(.D('{a: 7, b: 8})) u (.o(o))")
C["h04_ifc_direct"] = (mod([S, "localparam cfg_t D = '{a: 1, b: 2};", "localparam cfg_t C = '{a: D.a, b: 3};"],
                           kw="interface", name="ifc")
                       + "module top (output int o);\n  ifc i (.o(o));\nendmodule\n")
C["h05_ifc_alias"] = C["h04_ifc_direct"].replace("localparam cfg_t D", "localparam alias_t D").replace(
    S, S + "\n  typedef cfg_t alias_t;")
C["h06_unit_direct"] = (S + "\nlocalparam cfg_t D = '{a: 1, b: 2};\nlocalparam cfg_t C = '{a: D.a, b: 3};\n"
                        "module top (output int o);\n  assign o = C.b;\nendmodule\n")
C["h07_unit_alias"] = (S + "\ntypedef cfg_t alias_t;\nlocalparam alias_t D = '{a: 1, b: 2};\n"
                       "localparam cfg_t C = '{a: D.a, b: 3};\n"
                       "module top (output int o);\n  assign o = C.b;\nendmodule\n")
C["h08_gen_direct"] = mod([S, "localparam cfg_t D = '{a: 1, b: 2};",
                           "if (1) begin : g\n    localparam cfg_t C2 = '{a: D.a, b: 3};\n  end",
                           "localparam cfg_t C = '{a: D.a, b: 3};"])
C["h09_gen_alias"] = C["h08_gen_direct"].replace("localparam cfg_t D", "localparam alias_t D").replace(
    S, S + "\n  typedef cfg_t alias_t;")
C["h10_class_alias"] = ("package p;\n  " + S + "\n  typedef cfg_t alias_t;\n  class k;\n"
                        "    localparam alias_t D = '{a: 1, b: 2};\n"
                        "    localparam cfg_t C = '{a: D.a, b: 3};\n  endclass\n"
                        "  localparam cfg_t C = '{a: 4, b: 3};\nendpackage\n" + TOP)
C["h11_mod_reads_pkg_alias"] = ("package p;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                "  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                + mod(["localparam p::cfg_t C = '{a: p::D.a, b: 3};"]))
C["h11c_mod_reads_pkg_direct"] = C["h11_mod_reads_pkg_alias"].replace("localparam alias_t D", "localparam cfg_t D")
C["h12_mod_import_alias"] = ("package p;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                             "  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                             + mod(["import p::*;", "localparam cfg_t C = '{a: D.a, b: 3};"]))
C["h12c_mod_import_direct"] = C["h12_mod_import_alias"].replace("localparam alias_t D", "localparam cfg_t D")

# --- signed / packed dims / nested structs ----------------------------------
SS = "typedef struct packed signed { int a; int b; } cfg_t;"
C["i00_signed_direct"] = pkg([SS, "localparam cfg_t D = '{a: 1, b: 2};", "localparam cfg_t C = '{a: D.a, b: 3};"])
C["i01_signed_alias"] = pkg([SS, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                             "localparam cfg_t C = '{a: D.a, b: 3};"])
SL = "typedef struct packed { logic [7:0] a; logic [3:0] b; } cfg_t;"
C["i02_logic_direct"] = pkg([SL, "localparam cfg_t D = '{a: 1, b: 2};", "localparam cfg_t C = '{a: D.a, b: 3};"])
C["i03_logic_alias"] = pkg([SL, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                            "localparam cfg_t C = '{a: D.a, b: 3};"])
SN = "typedef struct packed { int x; int y; } in_t;\n  typedef struct packed { in_t h; int a; int b; } cfg_t;"
C["i04_nested_direct"] = pkg([SN, "localparam cfg_t D = '{h: '{x: 5, y: 6}, a: 1, b: 2};",
                              "localparam cfg_t C = '{h: '{x: 7, y: 8}, a: D.a, b: 3};"])
C["i05_nested_alias"] = pkg([SN, "typedef cfg_t alias_t;",
                             "localparam alias_t D = '{h: '{x: 5, y: 6}, a: 1, b: 2};",
                             "localparam cfg_t C = '{h: '{x: 7, y: 8}, a: D.a, b: 3};"])
C["i06_two_readers_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                  "localparam cfg_t C = '{a: D.a, b: 3};",
                                  "localparam alias_t E = '{a: 4, b: D.b};"])
C["i07_int_unsigned_alias"] = pkg(["typedef struct packed { int unsigned a; int unsigned b; } cfg_t;",
                                   "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["i08_positional_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{1, 2};",
                                 "localparam cfg_t C = '{a: D.a, b: 3};"])
C["i09_positional_direct"] = pkg([S, "localparam cfg_t D = '{1, 2};", "localparam cfg_t C = '{a: D.a, b: 3};"])

# --- where the alias is declared (second batch) -----------------------------
C["e05_unit_alias_pkg_reader"] = pkg(["localparam alias_t D = '{a: 1, b: 2};",
                                      "localparam cfg_t C = '{a: D.a, b: 3};"],
                                     pre=S + "\ntypedef cfg_t alias_t;\n")
C["e05c_unit_struct_pkg_reader"] = pkg(["localparam cfg_t D = '{a: 1, b: 2};",
                                        "localparam cfg_t C = '{a: D.a, b: 3};"],
                                       pre=S + "\ntypedef cfg_t alias_t;\n")
C["e06_import_alias"] = pkg(["import q::*;", "localparam alias_t D = '{a: 1, b: 2};",
                             "localparam s::cfg_t C = '{a: D.a, b: 3};"],
                            pre=SP + "package q;\n  typedef s::cfg_t alias_t;\nendpackage\n")
C["e06c_local_alias"] = pkg(["typedef s::cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                             "localparam s::cfg_t C = '{a: D.a, b: 3};"],
                            pre=SP + "package q;\n  typedef s::cfg_t alias_t;\nendpackage\n")
C["e07_scoped_own_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam p::alias_t D = '{a: 1, b: 2};",
                                 "localparam cfg_t C = '{a: D.a, b: 3};"])
C["e08_forward_typedef"] = pkg(["typedef cfg_t;", S, "localparam cfg_t D = '{a: 1, b: 2};",
                                "localparam cfg_t C = '{a: D.a, b: 3};"])
SA = ("package s;\n  " + S + "\n  typedef cfg_t alias_t;\n  localparam alias_t D = '{a: 1, b: 2};\n"
      "  localparam cfg_t C = '{a: D.a, b: 3};\nendpackage\n")
C["e09_reader_in_alias_pkg"] = pkg(["import s::cfg_t;", "localparam cfg_t C = '{a: 4, b: 3};"], pre=SA)
C["e09r_reader_in_other_pkg"] = pkg(["import s::cfg_t;", "localparam cfg_t C = '{a: s::D.a, b: 3};"],
                                    pre=SA.replace("  localparam cfg_t C = '{a: D.a, b: 3};\n", ""))
C["e10_alias_of_typeparam"] = pkg([S, "parameter type T = cfg_t;", "typedef T alias_t;",
                                   "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["e11_typeparam_of_alias"] = pkg([S, "typedef cfg_t alias_t;", "parameter type T = alias_t;",
                                   "localparam T D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["e12_alias_signed_dim_reader"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                        "localparam alias_t C = '{a: D.a, b: D.b};"])
C["e13_import_s_local_alias"] = pkg(["import s::*;", "typedef cfg_t alias_t;",
                                     "localparam alias_t D = '{a: 1, b: 2};",
                                     "localparam cfg_t C = '{a: D.a, b: 3};"], pre=SP)

C["e11s_typeparam_of_scoped_alias"] = pkg([S, "typedef cfg_t alias_t;", "parameter type T = p::alias_t;",
                                           "localparam T D = '{a: 1, b: 2};",
                                           "localparam cfg_t C = '{a: D.a, b: 3};"])
C["e11d_typeparam_direct_name"] = pkg([S, "typedef cfg_t alias_t;", "parameter type T = cfg_t;",
                                       "localparam T D = '{a: 1, b: 2};",
                                       "localparam cfg_t C = '{a: D.a, b: 3};"])
C["e14_typedef_of_typeparam_of_struct"] = pkg([S, "parameter type T = cfg_t;", "typedef T alias_t;",
                                               "localparam T D = '{a: 1, b: 2};",
                                               "localparam cfg_t C = '{a: D.a, b: 3};"])
for k in ("e05_unit_alias_pkg_reader", "e05c_unit_struct_pkg_reader"):
    del C[k]

# --- held-out batch k (written after the rule was stated, run once) ---------
S3 = "typedef struct packed { int a; int b; int c; } cfg_t;"
C["k01_three_members_alias"] = pkg([S3, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2, c: 5};",
                                    "localparam cfg_t C = '{a: D.a, b: 3, c: D.c};"])
C["k02_two_pkgs_two_aliases"] = pkg(["typedef s::cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                     "localparam s::cfg_t C = '{a: D.a, b: s::E.b};"],
                                    pre="package s;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                    "  localparam alias_t E = '{a: 6, b: 7};\nendpackage\n")
C["k03_local_alias_of_other_alias"] = pkg(["typedef q::alias_t a2_t;", "localparam a2_t D = '{a: 1, b: 2};",
                                           "localparam s::cfg_t C = '{a: D.a, b: 3};"],
                                          pre=SP + "package q;\n  typedef s::cfg_t alias_t;\nendpackage\n")
C["k06_param_base_localparam_reader"] = pkg([S, "typedef cfg_t alias_t;", "parameter alias_t D = '{a: 1, b: 2};",
                                             "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k07_two_readers_mixed"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                  "localparam cfg_t C = '{a: D.a, b: 3};",
                                  "localparam alias_t E = '{a: D.b, b: D.a};"])
C["k08_logic_signed_alias"] = pkg(["typedef struct packed { logic signed [7:0] a; logic [7:0] b; } cfg_t;",
                                   "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k09_signed_struct_read_b"] = pkg([SS, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                     "localparam cfg_t C = '{a: 4, b: D.b};"])
C["k12_reader_pkg_imports_alias_pkg"] = ("package s;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                         "  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                         + pkg(["import s::*;", "localparam cfg_t C = '{a: D.a, b: 3};"]))
C["k13_typeparam_of_alias2"] = pkg([S, "typedef cfg_t alias_t;", "typedef alias_t alias2_t;",
                                    "parameter type T = alias2_t;", "localparam T D = '{a: 1, b: 2};",
                                    "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k15_alias_reads_direct_holder"] = pkg([S, "typedef cfg_t alias_t;", "localparam cfg_t B0 = '{a: 1, b: 2};",
                                          "localparam alias_t D = B0;", "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k18_mod_unpacked_alias"] = mod([U, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k21_scoped_read_own_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                      "localparam cfg_t C = '{a: p::D.a, b: 3};"])
C["k21c_scoped_read_own_direct"] = pkg([S, "typedef cfg_t alias_t;", "localparam cfg_t D = '{a: 1, b: 2};",
                                        "localparam cfg_t C = '{a: p::D.a, b: 3};"])
C["k22_alias_after_import"] = pkg(["import q::*;", S, "typedef cfg_t alias_t;",
                                   "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"],
                                  pre="package q;\n  localparam int Z = 1;\nendpackage\n")
C["k23_forward_then_alias"] = pkg(["typedef cfg_t;", "typedef cfg_t alias_t;", S,
                                   "localparam alias_t D = '{a: 1, b: 2};",
                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k24_nested_reader_alias_base"] = pkg(["typedef struct packed { int x; int y; } in_t;",
                                         "typedef struct packed { in_t h; int b; } out_t;", S,
                                         "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                         "localparam out_t C = '{h: '{x: D.a, y: 9}, b: 3};"])
C["k26_hex_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 'h5, b: 2};",
                          "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k27_enum_only_alias"] = pkg([E, SE, "typedef cfg_t alias_t;", "localparam alias_t D = '{e: E1, a: 1};",
                                "localparam cfg_t C = '{e: D.e, a: 4};"],
                               top="module top (output int o);\n  assign o = p::C.a;\nendmodule\n")
C["k28_localparam_type_alias"] = pkg([S, "typedef cfg_t alias_t;", "localparam type T = alias_t;",
                                      "localparam T D = '{a: 1, b: 2};",
                                      "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k29_mod_port_reader_pkg_alias"] = ("package p;\n  " + S + "\n  typedef cfg_t alias_t;\n"
                                      "  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                      "module m #(parameter p::cfg_t C = '{a: p::D.a, b: 3}) (output int o);\n"
                                      "  assign o = C.b;\nendmodule\nmodule top (output int o);\n  m u (.o(o));\nendmodule\n")
C["k30_two_insts_alias_ovr"] = C["h02_mod_param_alias"].replace(
    "m u (.o(o));", "int o2;\n  m u (.o(o));\n  m #(.D('{a: 7, b: 8})) v (.o(o2));")
C["k31_unit_alias_two"] = (S + "\ntypedef cfg_t alias_t;\nlocalparam alias_t D = '{a: 1, b: 2};\n"
                           "localparam cfg_t C = '{a: D.a, b: 3};\nlocalparam alias_t E = '{a: D.b, b: 4};\n"
                           "module top (output int o);\n  assign o = C.b + E.a;\nendmodule\n")
C["k32_ifc_param_port_alias"] = ("package p;\n  " + S + "\n  typedef cfg_t alias_t;\nendpackage\n"
                                 "interface ifc #(parameter p::alias_t D = '{a: 1, b: 2}) (output int o);\n"
                                 "  localparam p::cfg_t C = '{a: D.a, b: 3};\n  assign o = C.b;\nendinterface\n"
                                 "module top (output int o);\n  ifc i (.o(o));\nendmodule\n")
C["k33_gen_alias_in_gen"] = mod([S, "typedef cfg_t alias_t;",
                                 "if (1) begin : g\n    localparam alias_t D = '{a: 1, b: 2};\n"
                                 "    localparam cfg_t C2 = '{a: D.a, b: 3};\n  end",
                                 "localparam cfg_t C = '{a: 4, b: 3};"])
C["k34_alias_pkg_reader_mod_and_pkg"] = pkg([S, "typedef cfg_t alias_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                             "localparam cfg_t C = '{a: D.a, b: 3};"],
                                            top="module top (output int o);\n  localparam p::cfg_t M = '{a: p::D.a, b: 5};\n"
                                            "  assign o = p::C.b + M.b;\nendmodule\n")
C["k35_typedef_struct_named_like_alias"] = pkg(["typedef struct packed { int a; int b; } alias_t;",
                                                "typedef alias_t cfg_t;", "localparam alias_t D = '{a: 1, b: 2};",
                                                "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k36_reader_alias_base_typeparam_struct"] = pkg([S, "typedef cfg_t alias_t;", "parameter type T = cfg_t;",
                                                   "localparam T D = '{a: 1, b: 2};",
                                                   "localparam alias_t C = '{a: D.a, b: 3};"])

# --- the forward-declared target (after batch k) ----------------------------
C["k23c_forward_struct_then_alias"] = pkg(["typedef cfg_t;", S, "typedef cfg_t alias_t;",
                                           "localparam alias_t D = '{a: 1, b: 2};",
                                           "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k23s_forward_then_alias_scoped_read"] = pkg(["typedef cfg_t;", "typedef cfg_t alias_t;", S,
                                                "localparam alias_t D = '{a: 1, b: 2};",
                                                "localparam cfg_t C = '{a: p::D.a, b: 3};"])
C["k23r_forward_then_alias_reader_other_pkg"] = ("package p;\n  typedef cfg_t;\n  typedef cfg_t alias_t;\n  " + S +
                                                 "\n  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                                 "package r;\n  localparam p::cfg_t C = '{a: p::D.a, b: 3};\nendpackage\n"
                                                 "module top (output int o);\n  assign o = r::C.b;\nendmodule\n")
C["k23m_forward_then_alias_module"] = mod(["typedef cfg_t;", "typedef cfg_t alias_t;", S,
                                           "localparam alias_t D = '{a: 1, b: 2};",
                                           "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k23mc_forward_struct_then_alias_module"] = mod(["typedef cfg_t;", S, "typedef cfg_t alias_t;",
                                                   "localparam alias_t D = '{a: 1, b: 2};",
                                                   "localparam cfg_t C = '{a: D.a, b: 3};"])
C["k23d_forward_direct_holder"] = pkg(["typedef cfg_t;", "typedef cfg_t alias_t;", S,
                                       "localparam cfg_t D = '{a: 1, b: 2};",
                                       "localparam alias_t C = '{a: D.a, b: 3};"])

C["k23i_forward_alias_module_reader"] = ("package p;\n  typedef cfg_t;\n  typedef cfg_t alias_t;\n  " + S +
                                          "\n  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                          + mod(["localparam p::cfg_t C = '{a: p::D.a, b: 3};"]))
C["k23ic_alias_module_reader"] = ("package p;\n  typedef cfg_t;\n  " + S + "\n  typedef cfg_t alias_t;"
                                  "\n  localparam alias_t D = '{a: 1, b: 2};\nendpackage\n"
                                  + mod(["localparam p::cfg_t C = '{a: p::D.a, b: 3};"]))

C["k23t_forward_alias_scoped_type"] = pkg(["typedef cfg_t;", "typedef cfg_t alias_t;", S,
                                          "localparam p::alias_t D = '{a: 1, b: 2};",
                                          "localparam cfg_t C = '{a: D.a, b: 3};"])

C["k34c_direct_pkg_reader_mod_and_pkg"] = C["k34_alias_pkg_reader_mod_and_pkg"].replace(
    "localparam alias_t D", "localparam cfg_t D")
C["k34p_direct_pkg_reader_only"] = C["k34c_direct_pkg_reader_mod_and_pkg"].replace(
    "  localparam p::cfg_t M = '{a: p::D.a, b: 5};\n", "  localparam p::cfg_t M = '{a: 6, b: 5};\n")

C["k34r_direct_pkg_reader_and_other_pkg_reader"] = ("package p;\n  " + S + "\n  localparam cfg_t D = '{a: 1, b: 2};\n"
                                                    "  localparam cfg_t C = '{a: D.a, b: 3};\nendpackage\n"
                                                    "package r;\n  localparam p::cfg_t E = '{a: p::D.a, b: 4};\nendpackage\n"
                                                    "module top (output int o);\n  assign o = p::C.b + r::E.b;\nendmodule\n")

out = sys.argv[1]
for n, src in C.items():
    os.makedirs(os.path.join(out, n), exist_ok=True)
    with open(os.path.join(out, n, "dut.sv"), "w") as f:
        f.write(src)
print(len(C), "cells")
