// § hpLitIdxElemBitSel518 residue: grid iab case loc_lv_bit_comb (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module top(input logic x, output logic [7:0] y); bif f[3](); always_comb begin f[1].v = 0; f[1].v[2] = x; end assign y = f[1].v; endmodule
