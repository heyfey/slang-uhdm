module sub(input int a, output int y);
  assign y = a;
endmodule
module top(input logic [7:0] x, output logic [7:0] y);
  parameter W = 3;
  sub u[1:0] (.a(W + 1), .y());
endmodule
