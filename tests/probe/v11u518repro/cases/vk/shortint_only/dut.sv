// § ifaceMemberActualKeepsPath518: verifier grid vk case shortint_only (tools/probe/v11u518repro/README.md)
interface bif(); shortint a; shortint r; modport mp(input a, output r); endinterface
module leaf(input shortint i, output shortint o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input shortint x, output shortint y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
