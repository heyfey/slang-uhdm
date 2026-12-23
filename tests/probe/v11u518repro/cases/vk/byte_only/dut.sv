// § ifaceMemberActualKeepsPath518: verifier grid vk case byte_only (tools/probe/v11u518repro/README.md)
interface bif(); byte a; byte r; modport mp(input a, output r); endinterface
module leaf(input byte i, output byte o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a), .o(p.r)); endmodule
module top(input byte x, output byte y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
