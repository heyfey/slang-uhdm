module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  parameter S = "ABC";
  localparam [40:1] SR = S;
  foo #(.Q(P), .R(SR), .T(3)) u1(.x(SR), .y(y), .a(a));
endmodule
