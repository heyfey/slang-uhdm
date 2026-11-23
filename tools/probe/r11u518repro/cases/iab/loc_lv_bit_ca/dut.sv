// § hpLitIdxElemBitSel518 residue: grid iab case loc_lv_bit_ca (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module top(input logic x, output logic [7:0] y); bif f[3](); assign f[1].v[2] = x; assign y = f[1].v; endmodule
