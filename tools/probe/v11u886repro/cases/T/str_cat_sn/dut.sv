module top(input a, input [15:0] v, output y);
  parameter S = {"AB", "C"};
  localparam string SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
