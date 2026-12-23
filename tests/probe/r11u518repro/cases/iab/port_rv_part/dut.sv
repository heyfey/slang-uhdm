// § hpLitIdxElemBitSel518: grid iab case port_rv_part (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module m(bif.mp r[3], output logic [3:0] y); assign y = r[2].s[3:0]; endmodule
module top(input logic [7:0] x, output logic [3:0] y); bif f[3](); assign f[2].s = x; m u(.r(f), .y(y)); endmodule
