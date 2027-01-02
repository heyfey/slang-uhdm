module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  parameter [3:0] P = A;
  foo #(.Q(P), .R(A)) u1(.x(P), .y(y), .a(a));
endmodule
