module top(input a, input [15:0] v, output y);
  parameter A = 4'hA;
  localparam [7:0] P = A;
  foo #(.Q(P)) u1(.y(y), .a(a));
endmodule
