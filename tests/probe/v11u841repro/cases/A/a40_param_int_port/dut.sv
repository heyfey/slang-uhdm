module sub(input int a, output int y);
  assign y = a;
endmodule
module top(input logic [7:0] x, output int y);
  parameter W = 3;
  sub u(.a(W + 1), .y(y));
endmodule
