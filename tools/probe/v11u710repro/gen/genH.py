import os,sys
D=sys.argv[1]
W='''package pk;
  function automatic int unsigned w(int unsigned i);
    return i + 1;
  endfunction
'''
cells={
'h_wide_caller': ("logic [3:0] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);",
   "logic [7:0] res;\n    automatic logic [3:0] t;\n    res = 8'hA5;\n    t = g(k);\n    return {res[7:4], t};"),
'h_narrow_caller': ("logic [3:0] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);",
   "logic [1:0] res;\n    automatic logic [3:0] t;\n    res = 2'b10;\n    t = g(k);\n    return {res, res, t};"),
'h_part_write': ("logic [3:0] res;", "res[3:2] = 2'b01;\n    for (int i = 0; i < 2; i++) res[i] = (w(i) > k);",
   "logic [3:0] res;\n    automatic logic [3:0] t;\n    res = 4'b1010;\n    t = g(k);\n    return {res, t};"),
'h_callee_compound': ("logic [3:0] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);\n    res[0] ^= 1'b1;",
   "logic [3:0] res;\n    automatic logic [3:0] t;\n    res = 4'b1010;\n    t = g(k);\n    return {res, t};"),
'h_twice': ("logic [3:0] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);",
   "logic [3:0] res;\n    automatic logic [3:0] t, u;\n    res = 4'b1010;\n    t = g(k);\n    u = g(k + 1);\n    return {u, t};"),
'h_desc_callee': ("logic [0:3] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);",
   "logic [3:0] res;\n    automatic logic [3:0] t;\n    res = 4'b1010;\n    t = g(k);\n    return {res, t};"),
'h_return_direct': ("logic [3:0] res;", "for (int i = 0; i < 4; i++) res[i] = (w(i) > k);",
   "logic [3:0] res;\n    res = 4'b1010;\n    return {res, g(k)};"),
}
for n,(cd,cb,fb) in cells.items():
    os.makedirs(f"{D}/{n}",exist_ok=True)
    src=W+f"  function automatic logic [3:0] g(int unsigned k);\n    automatic {cd}\n    {cb}\n    return res;\n  endfunction\n"
    src+=f"  function automatic logic [7:0] f(int unsigned k);\n    automatic {fb}\n  endfunction\nendpackage\n"
    src+="module top (output logic [7:0] o);\n  localparam logic [7:0] A = pk::f(1);\n  assign o = A;\nendmodule\n"
    open(f"{D}/{n}/dut.sv","w").write(src)
