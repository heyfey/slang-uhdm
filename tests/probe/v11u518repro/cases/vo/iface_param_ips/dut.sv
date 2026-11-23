// § hpSelOpHierPathRender518: verifier grid vo case iface_param_ips (tools/probe/v11u518repro/README.md)
interface bif #(parameter int W = 8)(); logic [W-1:0] d; modport mp(input d); endinterface
module m(bif.mp p, output logic [1:0] y); assign y = p.d[p.W-2 +: 2]; endmodule
module top(input logic [7:0] x, output logic [1:0] y); bif #(.W(8)) b(); assign b.d = x; m u(.p(b), .y(y)); endmodule
