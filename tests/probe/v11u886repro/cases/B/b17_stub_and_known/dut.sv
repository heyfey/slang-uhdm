module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
  bar u2(.x(P), .y(), .a(a));
endmodule
module bar #(parameter Q = 0) (input [40:1] x, output y, input a);
endmodule
