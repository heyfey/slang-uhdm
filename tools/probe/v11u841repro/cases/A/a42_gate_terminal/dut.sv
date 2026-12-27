module top(input logic [7:0] x, output wire y);
  parameter W = 3;
  and g1(y, x[0], W > 2);
endmodule
