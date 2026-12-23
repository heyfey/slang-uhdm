// § hpLitIdxElemBitSel518: grid iab case scalar_rv_bit (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module top(input logic [7:0] x, output logic y); bif f(); assign f.v = x; assign y = f.v[6]; endmodule
