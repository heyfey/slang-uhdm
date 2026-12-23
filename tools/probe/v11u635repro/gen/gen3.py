import os, sys
R = sys.argv[1]
C = {}
IF = "interface ifc;\n  logic [3:0] d;\n  function automatic logic [3:0] g(input logic [3:0] x);\n    return d ^ x;\n  endfunction\n  function automatic logic [3:0] h();\n    return d;\n  endfunction\n  task automatic tk(input logic [3:0] x);\n    d = x;\n  endtask\nendinterface\n"
def mc(body, pre=""):
    return IF + pre + "module top(input logic [3:0] i, output logic [3:0] o);\n  ifc a[2]();\n" + body + "\nendmodule\n"
C['M/e01_varbinop'] = mc("  assign o = a[1].d + 4'd1;")
C['M/e02_varcond'] = mc("  assign o = i[0] ? a[1].d : a[0].d;")
C['M/e03_callbinop_genvar'] = mc("  logic [3:0] oo [2];\n  for (genvar j = 0; j < 2; j++) begin : gl\n    assign oo[j] = a[j].g(i) + 4'd1;\n  end\n  assign o = oo[0];")
C['M/e04_callbinop_param'] = mc("  localparam int K = 1;\n  assign o = a[K].g(i) + 4'd1;")
C['M/e05_alwaysbinop'] = mc("  always_comb o = a[1].g(i) + 4'd1;")
C['M/e06_unary'] = mc("  assign o = ~a[1].g(i);")
C['M/e07_concat'] = mc("  assign o = {a[1].g(i)};")
C['M/e08_callarg'] = mc("  function automatic logic [3:0] f(input logic [3:0] x);\n    return x;\n  endfunction\n  assign o = f(a[1].g(i));")
for k, v in C.items():
    d = os.path.join(R, k); os.makedirs(d, exist_ok=True)
    open(os.path.join(d, 'dut.sv'), 'w').write(v)
