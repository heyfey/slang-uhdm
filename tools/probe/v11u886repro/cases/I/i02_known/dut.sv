module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  bar u1(.x(v[P]), .y(y), .a(a));
endmodule
module bar(input x, output y, input a);
endmodule
