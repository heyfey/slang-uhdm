module sub #(parameter W = 4) (input logic [7:0] a, output logic [7:0] y);
  assign y = (W)'(a);
endmodule
module top (input logic [7:0] a, output logic [7:0] y);
  sub #(6) u1 (.a(a), .y(y));
endmodule
