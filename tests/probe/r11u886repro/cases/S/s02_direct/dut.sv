module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = "ABC";
  foo u1(.x(SR), .y(y), .a(a));
endmodule
