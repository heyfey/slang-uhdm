// § ifaceMemberActualKeepsPath518: grid hca case ownport_net (tools/probe/r11u518repro/README.md)
interface bif(input logic clk); logic [7:0] a; modport mp(input clk, a); endinterface
module leaf(input logic c, input logic [7:0] i, output logic [7:0] o); always_ff @(posedge c) o <= i; endmodule
module mid(bif.mp p, output logic [7:0] o); leaf u(.c(p.clk), .i(p.a), .o(o)); endmodule
module top(input logic clk, input logic [7:0] x, output logic [7:0] y); bif b(clk); assign b.a = x; mid m(.p(b), .o(y)); endmodule
