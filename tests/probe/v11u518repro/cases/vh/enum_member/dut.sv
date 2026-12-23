// § ifaceMemberActualKeepsPath518: verifier grid vh case enum_member (tools/probe/v11u518repro/README.md)
typedef enum logic [1:0] { A, B, C } e_t;
interface bif(); e_t e; e_t r; modport mp(input e, output r); endinterface
module leaf(input e_t i, output e_t o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.e), .o(p.r)); endmodule
module top(input e_t x, output e_t y); bif b(); assign b.e = x; assign y = b.r; mid m(.p(b)); endmodule
