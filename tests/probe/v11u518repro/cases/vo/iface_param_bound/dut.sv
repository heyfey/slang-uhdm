// § hpSelOpHierPathRender518: verifier grid vo case iface_param_bound (tools/probe/v11u518repro/README.md)
interface bif #(parameter int W = 8)(); logic [W-1:0] d; modport mp(input d); endinterface
module m(bif.mp p, output logic [3:0] y); assign y = p.d[p.W-1:p.W-4]; endmodule
module top(input logic [7:0] x, output logic [3:0] y); bif #(.W(8)) b(); assign b.d = x; m u(.p(b), .y(y)); endmodule
