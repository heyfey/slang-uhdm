import os, sys
root = sys.argv[1]
OPS = [("add", "+="), ("sub", "-="), ("mul", "*="), ("div", "/=")]
cells = {}
for on, op in OPS:
    cells[f"b_{on}_lparam_int"] = f"""module m(output logic [31:0] o);
  localparam int P = 2;
  function automatic int f(int a);
    int nn; nn = 6; nn {op} P; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
for tn, t in [("int", "int"), ("b32", "bit [31:0]"), ("b8", "bit [7:0]"), ("integer", "integer"), ("bs8", "bit signed [7:0]"), ("l32", "logic [31:0]"), ("i64", "longint")]:
    cells[f"n_sub_neg_{tn}"] = f"""module m(output logic [31:0] o);
  function automatic {t} f(int a);
    {t} nn; nn = 1; nn -= 3; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
    cells[f"n_mul_neg_{tn}"] = f"""module m(output logic [31:0] o);
  function automatic {t} f(int a);
    {t} nn; nn = 3; nn *= a; return nn;
  endfunction
  assign o = f(-2);
endmodule
"""
cells["n_reg8_sub"] = """module m(output logic [31:0] o);
  function automatic reg [7:0] f(int a);
    reg [7:0] nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_enum_ret_sub"] = """module m(output logic [31:0] o);
  typedef enum int {A = 0, B = 4, C = 6} e_t;
  function automatic int f(int a);
    int nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_typedef_logic_ret_sub"] = """module m(output logic [31:0] o);
  typedef logic [15:0] w_t;
  function automatic w_t f(int a);
    w_t nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_typedef_bit_ret_sub"] = """module m(output logic [31:0] o);
  typedef bit [15:0] w_t;
  function automatic w_t f(int a);
    w_t nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_logic_ret_bit_var_sub"] = """module m(output logic [31:0] o);
  function automatic logic [31:0] f(int a);
    bit [31:0] nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_bit_ret_logic_var_sub"] = """module m(output logic [31:0] o);
  function automatic bit [31:0] f(int a);
    logic [31:0] nn; nn = 6; nn -= 2; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_logic_ret_local_sub"] = """module m(output logic [31:0] o);
  function automatic logic [31:0] f(int a);
    int nn; int k; k = 2; nn = 6; nn -= k; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_logic_unsized_ret_sub"] = """module m(output logic [31:0] o);
  function automatic logic f(int a);
    logic nn; nn = 1; nn -= 0; return nn;
  endfunction
  assign o = f(3);
endmodule
"""
cells["n_pkg_logic_ret_mul"] = """package pk;
  function automatic logic [31:0] f(int a);
    logic [31:0] nn; nn = 6; nn *= a; return nn;
  endfunction
endpackage
module m(output logic [31:0] o);
  assign o = pk::f(3);
endmodule
"""
for n, s in cells.items():
    os.makedirs(f"{root}/{n}", exist_ok=True)
    open(f"{root}/{n}/dut.sv", "w").write(s)
print(len(cells))
