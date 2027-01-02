module top(input a, input [15:0] v, output y);
  parameter S = "\101BC";
  localparam [40:1] SR = S;
  and g1(y, a, SR[1]);
endmodule
