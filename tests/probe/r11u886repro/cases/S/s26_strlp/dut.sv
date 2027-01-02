module top(input a, output y);
  parameter S = "ABC";
  localparam string SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
