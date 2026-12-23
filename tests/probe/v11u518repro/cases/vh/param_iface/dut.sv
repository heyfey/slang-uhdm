// § ifaceMemberActualKeepsPath518: verifier grid vh case param_iface (tools/probe/v11u518repro/README.md)
interface bif #(parameter int W = 4)(); logic [W-1:0] a; logic [W-1:0] r; modport mp(input a, output r); endinterface
module leaf #(parameter int W = 4)(input logic [W-1:0] i, output logic [W-1:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf #(.W(6)) u(.i(p.a), .o(p.r)); endmodule
module top(input logic [5:0] x, output logic [5:0] y); bif #(.W(6)) b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
