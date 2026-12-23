// § hpLitIdxElemBitSel518: grid iab case loc_rv_part (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module top(input logic [7:0] x, output logic [3:0] y); bif f[3](); assign f[1].v = x; assign y = f[1].v[3:0]; endmodule
