module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  parameter S = "ABC";
  localparam [40:1] SR = S;
  foo u1(.x(P), .y(y), .a(a));
  foo u2(.x(SR), .y(), .a(a));
endmodule
