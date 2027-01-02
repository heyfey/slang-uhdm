module top(input a, output y);
  parameter integer S = 8;
  localparam [3:0] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
