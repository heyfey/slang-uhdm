module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam [48:1] S1 = S;
  localparam [40:1] SR = S1;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
