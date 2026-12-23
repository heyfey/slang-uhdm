// § ifaceMemberActualKeepsPath518: verifier grid vh case inout_port (tools/probe/v11u518repro/README.md)
interface bif(); wire [7:0] a; modport mp(inout a); endinterface
module leaf(inout wire [7:0] io); endmodule
module mid(bif.mp p); leaf u(.io(p.a)); endmodule
module top(); bif b(); mid m(.p(b)); endmodule
