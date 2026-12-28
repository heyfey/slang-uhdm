module sub #(parameter int W = 4) (input logic [7:0] a, output logic [7:0] y);
  assign y = (W)'(a);
endmodule
module top (input logic [7:0] a, output logic [7:0] y, z);
  sub #(3) u1 (.a(a), .y(y));
  sub #(5) u2 (.a(a), .y(z));
endmodule
