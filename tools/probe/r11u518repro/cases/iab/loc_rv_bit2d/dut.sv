// § hpLitIdxElemBitSel518 residue: grid iab case loc_rv_bit2d (tools/probe/r11u518repro/README.md)
interface bif(); logic [3:0][7:0] v; endinterface
module top(input logic [7:0] x, output logic [7:0] y); bif f[3](); assign f[1].v[0] = x; assign y = f[1].v[0]; endmodule
