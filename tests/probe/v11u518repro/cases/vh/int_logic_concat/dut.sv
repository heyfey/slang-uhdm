// § ifaceMemberActualKeepsPath518: verifier grid vh case int_logic_concat (tools/probe/v11u518repro/README.md)
interface bif(); int a; logic [7:0] c; logic [39:0] r; modport mp(input a, c, output r); endinterface
module leaf(input logic [39:0] i, output logic [39:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i({p.a, p.c}), .o(p.r)); endmodule
module top(input int x, output logic [39:0] y); bif b(); assign b.a = x; assign b.c = 8'h1; assign y = b.r; mid m(.p(b)); endmodule
