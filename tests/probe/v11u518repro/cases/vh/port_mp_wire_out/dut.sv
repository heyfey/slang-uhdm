// § ifaceMemberActualKeepsPath518: verifier grid vh case port_mp_wire_out (tools/probe/v11u518repro/README.md)
interface bif(); wire [7:0] a; wire [7:0] r; modport mp(input a, output r); endinterface
module leaf(input wire [7:0] i, output wire [7:0] o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.a[7:0]), .o(p.r[3:0])); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a = x; assign y = b.r; mid m(.p(b)); endmodule
