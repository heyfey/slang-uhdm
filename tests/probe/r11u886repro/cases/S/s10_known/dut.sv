module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
module foo(input [40:1] x, output y, input a);
endmodule
