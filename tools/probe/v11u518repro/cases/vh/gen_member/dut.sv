interface bif(); logic [7:0] a [2]; logic [7:0] r [2]; modport mp(input a, output r); endinterface
module leaf(input logic [7:0] i, output logic [7:0] o); assign o = i; endmodule
module mid(bif.mp p); for (genvar g = 0; g < 2; g++) begin : G leaf u(.i(p.a[g]), .o(p.r[g])); end endmodule
module top(input logic [7:0] x, output logic [7:0] y); bif b(); assign b.a[0] = x; assign b.a[1] = x; assign y = b.r[1]; mid m(.p(b)); endmodule
