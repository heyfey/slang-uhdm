// § hpLitIdxElemBitSel518: grid iab case port_rv_bit_var (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] v; logic [7:0] s; modport mp(input v, s); endinterface
module m(bif.mp r[3], input logic [2:0] k, output logic y); assign y = r[2].s[k]; endmodule
module top(input logic [7:0] x, input logic [2:0] k, output logic y); bif f[3](); assign f[2].s = x; m u(.r(f), .k(k), .y(y)); endmodule
