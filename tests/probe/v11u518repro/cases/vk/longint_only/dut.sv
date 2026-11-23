// § ifaceMemberActualKeepsPath518: verifier grid vk case longint_only (tools/probe/v11u518repro/README.md)
interface bif(); longint a; longint r; modport mp(input a, output r); endinterface
module leaf(input longint i, output longint o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input longint x, output longint y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
