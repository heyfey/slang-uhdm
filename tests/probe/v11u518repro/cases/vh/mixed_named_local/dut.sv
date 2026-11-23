// § ifaceMemberActualKeepsPath518: verifier grid vh case mixed_named_local (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] a; logic [7:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, input logic [7:0] j, output logic [7:0] o); assign o = i ^ j; endmodule
module mid(bif.mp p); bif l(); assign l.a = 8'h5; leaf u(.i(p.a), .j(l.a), .o(p.r)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
