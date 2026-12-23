// § hpLitIdxElemBitSel518: grid iab case loc_proc_rv_bit (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; endinterface
module top(input logic [7:0] x, output logic y); bif f[3](); assign f[1].v = x; always_comb y = f[1].v[3]; endmodule
