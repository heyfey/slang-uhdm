// § ifaceMemberActualKeepsPath518: verifier grid vh case unpacked_whole (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] m [4]; logic [7:0] r; modport mp(input m, output r); endinterface
module leaf(input logic [7:0] i [4], output logic [7:0] o); assign o = i[1]; endmodule
module mid(bif.mp p); leaf u(.i(p.m), .o(p.r)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.m[1] = x; assign y = b.r; mid m(.p(b)); endmodule
