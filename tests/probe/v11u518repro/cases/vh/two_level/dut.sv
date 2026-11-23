// § ifaceMemberActualKeepsPath518: verifier grid vh case two_level (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] a; logic [7:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp q); leaf u(.i(q.a), .o(q.r)); endmodule
module up(bif.mp p); mid k(.q(p)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x; assign y = b.r; up m(.p(b)); endmodule
