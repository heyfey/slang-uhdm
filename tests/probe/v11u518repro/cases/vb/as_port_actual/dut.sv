// § hpLitIdxElemBitSel518: verifier grid vb case as_port_actual (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module leaf(input logic i, output logic o); assign o = i; endmodule
module top(input logic [7:0] a, output logic y); bif f[2](); assign f[1].v = a; leaf u(.i(f[1].v[5]), .o(y)); endmodule
