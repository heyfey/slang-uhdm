// § hpLitIdxElemBitSel518: verifier grid vb case var_trailing_idx (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, input logic [2:0] i, output logic y); bif f[2](); assign f[1].v = a; assign y = f[1].v[i]; endmodule
