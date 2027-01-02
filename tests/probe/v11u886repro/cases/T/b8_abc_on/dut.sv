module top(input a, input [15:0] v, output y);
  parameter S = "ABC";
  localparam bit [7:0] SR = S;
  foo #(.Q(SR)) u1(.y(y), .a(a));
endmodule
