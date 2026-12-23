// § hpLitIdxElemBitSel518: verifier grid vb case in_always (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] a, output logic y); bif f[3](); assign f[2].v = a; always_comb begin y = f[2].v[7] ^ f[0].v[0]; end endmodule
