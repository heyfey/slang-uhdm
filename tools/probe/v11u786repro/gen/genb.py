import os, sys
root = sys.argv[1]
OPS = [("add", "+="), ("sub", "-="), ("mul", "*="), ("div", "/=")]
def cell(rt, vt, ft, body, act, pre="", decl=""):
    return f"""{pre}module m(output logic [31:0] o);
  function automatic {rt} f({ft} a);
    {vt} nn;{body} return nn;
  endfunction
{decl}  assign o = f({act});
endmodule
"""
cells = {}
RHS = [("lit", " nn = 6; nn {op} 2;", "", "3"),
       ("formal", " nn = 6; nn {op} a;", "", "2"),
       ("local", " int k; k = 2; nn = 6; nn {op} k;", "", "3"),
       ("cond", " nn = 6; nn {op} (a > 2) ? 2 : 1;", "", "3"),
       ("lparam", " nn = 6; nn {op} P;", "  localparam int P = 2;\n", "3"),
       ("oper", " nn = 6; nn {op} 1 + 1;", "", "3"),
       ("sized", " nn = 6; nn {op} 8'd2;", "", "3")]
for on, op in OPS:
    for rn, body, decl, act in RHS:
        cells[f"b_{on}_{rn}_int"] = cell("int", "int", "int", body.format(op=op), act, decl=decl)
TYPES = [("l8", "logic [7:0]"), ("l32", "logic [31:0]"), ("b32", "bit [31:0]"), ("ls32", "logic signed [31:0]"),
         ("integer", "integer"), ("b8", "bit [7:0]"), ("bs8", "bit signed [7:0]")]
for on, op in OPS:
    for tn, t in TYPES:
        cells[f"t_{on}_lit_{tn}"] = cell(t, t, "int", f" nn = 6; nn {op} 2;", "3")
        cells[f"t_{on}_formal_{tn}"] = cell(t, t, t, f" nn = 6; nn {op} a;", "8'd2" if "8" in tn else "2")
    # variable type differs from return type
    cells[f"v_{on}_l8var_intret"] = cell("int", "logic [7:0]", "int", f" nn = 6; nn {op} 2;", "3")
    cells[f"v_{on}_intvar_l8ret"] = cell("logic [7:0]", "int", "int", f" nn = 6; nn {op} 2;", "3")
    cells[f"v_{on}_formal_l8_intvar"] = cell("int", "int", "logic [7:0]", f" nn = 6; nn {op} a;", "8'd2")
    cells[f"v_{on}_formal_int_sizedact"] = cell("int", "int", "int", f" nn = 6; nn {op} a;", "8'd2")
# structure
S = {
 "s_two_mixed": (" nn = 6; nn += 2; nn -= 1;", "3"),
 "s_two_mixed_rev": (" nn = 6; nn -= 1; nn += 2;", "3"),
 "s_loop0": (" nn = 6; for (int i = 0; i < 0; i++) nn += 2;", "3"),
 "s_loop1": (" nn = 6; for (int i = 0; i < 1; i++) nn += 2;", "3"),
 "s_loop3": (" nn = 6; for (int i = 0; i < 3; i++) nn += 2;", "3"),
 "s_loop3_sub": (" nn = 6; for (int i = 0; i < 3; i++) nn -= 1;", "3"),
 "s_plain_after": (" nn = 6; nn += 2; nn = 5;", "3"),
 "s_plain_after_read": (" nn = 6; nn += 2; nn = nn;", "3"),
 "s_plain_before": (" nn = a; nn += 2;", "3"),
 "s_if_taken": (" nn = 6; if (a > 2) nn += 2;", "3"),
 "s_if_not_taken": (" nn = 6; if (a > 5) nn += 2;", "3"),
 "s_if_else": (" nn = 6; if (a > 5) nn += 2; else nn -= 1;", "3"),
 "s_div_zero": (" nn = 6; nn /= a;", "0"),
 "s_mul_neg": (" nn = 6; nn *= -2;", "3"),
 "s_sub_neg_result": (" nn = 1; nn -= 3;", "3"),
 "s_add_formal_twice": (" nn = 6; nn += a; nn += a;", "2"),
 "s_compound_in_begin": (" nn = 6; begin nn += 2; end", "3"),
 "s_while": (" nn = 6; while (nn < 9) nn += 2;", "3"),
}
for n, (body, act) in S.items():
    cells[n] = cell("int", "int", "int", body, act)
cells["s_retname"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    f = 6; f -= 2;
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_retname_mul"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    f = 6; f *= a;
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_element"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int arr [2]; arr[0] = 6; arr[0] += 2; return arr[0];
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_member"] = """module m(output logic [31:0] o);
  typedef struct packed { int x; int y; } s_t;
  function automatic int f(int a);
    s_t s; s.x = 6; s.x += 2; return s.x;
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_nested_call"] = """module m(output logic [31:0] o);
  function automatic int g(int a);
    int nn; nn = 6; nn += a; return nn;
  endfunction
  function automatic int f(int a);
    return g(a);
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_nested_call_local"] = """module m(output logic [31:0] o);
  function automatic int g(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  function automatic int f(int a);
    int r; r = g(a); return r;
  endfunction
  assign o = f(3);
endmodule
"""
cells["s_two_calls_add"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn += a; return nn;
  endfunction
  assign o = f(3) + f(4);
endmodule
"""
cells["s_two_assigns_same_fn"] = """module m(output logic [31:0] o, p);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = f(3);
  assign p = f(4);
endmodule
"""
cells["s_lparam_init"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  localparam int P = f(3);
  assign o = P;
endmodule
"""
cells["s_net_decl"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  wire [31:0] w = f(3);
  assign o = w;
endmodule
"""
cells["s_pkg_fn_sub"] = """package pk;
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = pk::f(3);
endmodule
"""
cells["s_gen_for"] = """module m(output logic [31:0] o [3]);
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(3);
  end
endmodule
"""
cells["s_gen_for_genvar"] = """module m(output logic [31:0] o [3]);
  function automatic int f(int a);
    int nn; nn = 6; nn += a; return nn;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = f(i);
  end
endmodule
"""
cells["s_gen_if"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn *= 2; return nn;
  endfunction
  if (1) begin : g
    assign o = f(3);
  end
endmodule
"""
cells["s_inst_genfor"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
module top(output logic [31:0] t [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.o(t[i]));
  end
endmodule
"""
cells["s_port_param_act"] = """module m #(parameter int P = 2)(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = f(P);
endmodule
module top(output logic [31:0] t);
  m u(.o(t));
endmodule
"""
cells["s_tern_arm_785"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = 1 ? f(3) : 0;
endmodule
"""
cells["s_tern_arm_785_add"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn += a; return nn;
  endfunction
  assign o = 1 ? f(3) : 0;
endmodule
"""
cells["s_tern_arm_785_else"] = """module m(output logic [31:0] o);
  function automatic int f(int a);
    int nn; nn = 6; nn *= a; return nn;
  endfunction
  assign o = 0 ? 5 : f(3);
endmodule
"""
cells["s_tern_arm_785_param"] = """module m(output logic [31:0] o);
  localparam bit C = 1;
  function automatic int f(int a);
    int nn; nn = 6; nn -= a; return nn;
  endfunction
  assign o = C ? f(3) : 32'd0;
endmodule
"""
for n, s in cells.items():
    os.makedirs(f"{root}/{n}", exist_ok=True)
    open(f"{root}/{n}/dut.sv", "w").write(s)
print(len(cells))
