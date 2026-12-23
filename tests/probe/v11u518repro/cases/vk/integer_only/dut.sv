// § ifaceMemberActualKeepsPath518: verifier grid vk case integer_only (tools/probe/v11u518repro/README.md)
interface bif(); integer a; integer r; modport mp(input a, output r); endinterface
module leaf(input integer i, output integer o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input integer x, output integer y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
