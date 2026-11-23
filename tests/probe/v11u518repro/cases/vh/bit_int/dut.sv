// § ifaceMemberActualKeepsPath518: verifier grid vh case bit_int (tools/probe/v11u518repro/README.md)
interface bif(); bit [7:0] a; int r; modport mp(input a, output r); endinterface
module leaf(input bit [7:0] i, output int o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input bit [7:0] x, output int y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
