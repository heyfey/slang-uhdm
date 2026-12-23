// § ifaceMemberActualKeepsPath518: verifier grid vk case int_arr (tools/probe/v11u518repro/README.md)
interface bif(); int a [2]; int r; modport mp(input a, output r); endinterface
module leaf(input int i, output int o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a[1]), .o(p.r)); endmodule
module top(input int x, output int y); bif b(); assign b.a[1] = x; assign y = b.r; mid m(.p(b)); endmodule
