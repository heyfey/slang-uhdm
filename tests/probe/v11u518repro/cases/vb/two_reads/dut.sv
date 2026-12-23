// § hpLitIdxElemBitSel518: verifier grid vb case two_reads (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; endinterface
module top(input logic [7:0] a, output logic [1:0] y); bif f[4](); assign f[3].v = a; assign f[0].s = ~a;
  assign y = {f[3].v[1], f[0].s[0]}; endmodule
