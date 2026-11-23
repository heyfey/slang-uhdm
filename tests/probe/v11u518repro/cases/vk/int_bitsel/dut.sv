// § ifaceMemberActualKeepsPath518: verifier grid vk case int_bitsel (tools/probe/v11u518repro/README.md)
interface bif(); int a; logic r; modport mp(input a, output r); endinterface
module leaf(input logic i, output logic o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a[3]), .o(p.r)); endmodule
module top(input int x, output logic y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
