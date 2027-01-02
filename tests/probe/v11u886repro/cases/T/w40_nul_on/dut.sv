module top(input a, input [15:0] v, output y);
  parameter S = "A\000B";
  localparam [40:1] SR = S;
  foo #(.Q(SR)) u1(.y(y), .a(a));
endmodule
