module top(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo #(.Q(P)) u1(.y(y), .a(a));
endmodule
