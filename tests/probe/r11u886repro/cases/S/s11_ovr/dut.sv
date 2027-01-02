module top(input a, output y);
  parameter S = "ABC";
  localparam [40:1] SR = S;
  foo #(.Q(SR)) u1(.y(y), .a(a));
endmodule
