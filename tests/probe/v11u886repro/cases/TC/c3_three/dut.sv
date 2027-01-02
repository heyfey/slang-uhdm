module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam S1 = S;
  localparam [48:1] S2 = S1;
  localparam [40:1] SR = S2;
  foo u1(.x(SR), .y(y), .a(a));
endmodule
