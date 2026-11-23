// § ifaceMemberActualKeepsPath518: verifier grid vh case struct_whole (tools/probe/v11u518repro/README.md)
typedef struct packed { logic [3:0] x; logic [3:0] y; } s_t;
interface bif(); s_t s; logic [7:0] r; modport mp(input s, output r); endinterface
module leaf(input s_t i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.s), .o(p.r)); endmodule
module top(input s_t x, output logic [7:0] y); bif b(); assign b.s = x; assign y = b.r; mid m(.p(b)); endmodule
