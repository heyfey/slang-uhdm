interface bif(); logic [15:0] a; logic [3:0] r; modport mp(input a, output r); endinterface
module leaf(input logic [3:0] i, output logic [3:0] o); assign o = i; endmodule
module mid #(parameter int K = 4)(bif.mp p); leaf u(.i(p.a[K+:4]), .o(p.r)); endmodule
module top(input logic [15:0] x, output logic [3:0] y); bif b(); assign b.a = x; assign y = b.r; mid #(.K(8)) m(.p(b)); endmodule
