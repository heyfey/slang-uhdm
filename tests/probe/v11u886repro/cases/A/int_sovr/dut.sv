module top(input a, input [15:0] v, output y);
  parameter A = 3'd5;
  localparam int P = A;
  foo #(.Q(P)) u1(.y(y), .a(a));
endmodule
