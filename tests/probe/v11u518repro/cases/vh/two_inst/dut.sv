// § ifaceMemberActualKeepsPath518: verifier grid vh case two_inst (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] a; logic [7:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); leaf v(.i(p.r), .o()); endmodule
module top(input logic [7:0] x, output logic [7:0] y, output logic [7:0] z); bif b(); bif c(); assign b.a = x; assign c.a = ~x; assign y = b.r; assign z = c.r; mid m0(.p(b)); mid m1(.p(c)); endmodule
