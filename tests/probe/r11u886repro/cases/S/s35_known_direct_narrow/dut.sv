module top(input a, output y);
  parameter S = "ABC";
  localparam logic [15:0] SR = "ABC";
  foo u1(.x(SR), .y(y), .a(a));
endmodule
module foo(input [15:0] x, output y, input a);
endmodule
