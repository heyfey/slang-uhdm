module sub (input logic [1:0] a, output logic y);
  assign y = ^a;
endmodule
module top #(parameter logic [3:0] K = 4'b1010) (output logic [1:0] y);
  sub u0 (.a(K[1:0]), .y(y[0]));
  sub u1 (.a(K[3:2]), .y(y[1]));
endmodule
