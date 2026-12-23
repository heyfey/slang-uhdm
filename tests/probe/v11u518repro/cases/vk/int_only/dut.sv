// § ifaceMemberActualKeepsPath518: verifier grid vk case int_only (tools/probe/v11u518repro/README.md)
interface bif(); int a; int r; modport mp(input a, output r); endinterface
module leaf(input int i, output int o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input int x, output int y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
