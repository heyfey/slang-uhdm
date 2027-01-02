module top(input a, input [15:0] v, output y);
  parameter A = 2'b10;
  localparam [3:0] B = A;
  localparam [7:0] P = B;
  bar u1(.x(P), .y(y), .a(a));
endmodule
module bar #(parameter Q = 0) (input [7:0] x, output y, input a);
endmodule
