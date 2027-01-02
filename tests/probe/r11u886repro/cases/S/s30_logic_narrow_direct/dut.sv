module top(input a, output y);
  parameter S = "ABC";
  localparam logic [15:0] SR = "ABC";
  foo u1(.x(SR), .y(y), .a(a));
endmodule
