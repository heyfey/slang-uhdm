// § hpLitIdxElemBitSel518: verifier grid vb case large_idx (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, output logic y); bif f[12](); assign f[10].v = a; assign y = f[10].v[7]; endmodule
