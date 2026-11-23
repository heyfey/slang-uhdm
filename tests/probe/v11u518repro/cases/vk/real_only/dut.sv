// § ifaceMemberActualKeepsPath518: verifier grid vk case real_only (tools/probe/v11u518repro/README.md)
interface bif(); real a; real r; modport mp(input a, output r); endinterface
module leaf(input real i, output real o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input real x, output real y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
