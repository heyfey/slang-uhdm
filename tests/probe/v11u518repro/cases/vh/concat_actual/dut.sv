// § ifaceMemberActualKeepsPath518: verifier grid vh case concat_actual (tools/probe/v11u518repro/README.md)
interface bif(); logic [3:0] a; logic [3:0] c; logic [7:0] r; modport mp(input a, c, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i({p.a, p.c}), .o(p.r)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x[3:0]; assign b.c = x[7:4]; assign y = b.r; mid m(.p(b)); endmodule
