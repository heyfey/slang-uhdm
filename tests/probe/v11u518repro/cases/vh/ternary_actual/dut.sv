// § ifaceMemberActualKeepsPath518: verifier grid vh case ternary_actual (tools/probe/v11u518repro/README.md)
interface bif(); logic [7:0] a; logic [7:0] c; logic s; logic [7:0] r; modport mp(input a, c, s, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.s ? p.a : p.c), .o(p.r)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x; assign b.c = ~x; assign b.s = x[0]; assign y = b.r; mid m(.p(b)); endmodule
