module top(input a, output y);
  parameter S = "AB";
  localparam int SR = S;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
