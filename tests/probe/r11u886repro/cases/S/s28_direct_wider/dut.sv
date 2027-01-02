module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = "ABCDEFG";
  foo u1(.x(SR), .y(y), .a(a));
endmodule
