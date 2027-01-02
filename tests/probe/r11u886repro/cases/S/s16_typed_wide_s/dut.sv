module top(input a, output y);
  parameter [31:0] S = "ABC";
  localparam [40:1] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
