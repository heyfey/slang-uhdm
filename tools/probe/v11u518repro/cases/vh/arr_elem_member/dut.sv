interface bif(); logic [7:0] a; logic [7:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p[2]); leaf u(.i(p[1].a), .o(p[0].r)); endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b[2](); assign b[1].a = x; assign y = b[0].r; mid m(.p(b)); endmodule
