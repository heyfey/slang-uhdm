module top(input a, output y);
  parameter S = "ABC";
  localparam [15:0] SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
