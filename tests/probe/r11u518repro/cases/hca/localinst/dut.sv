// § ifaceMemberActualKeepsPath518: grid hca case localinst (tools/probe/r11u518repro/README.md)
interface bif(); logic [7:0] a; logic [7:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x; assign y = b.r; leaf u(.i(b.a), .o(b.r)); endmodule
