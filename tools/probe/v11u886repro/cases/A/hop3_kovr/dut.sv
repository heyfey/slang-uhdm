module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam B = A;
  localparam C = B;
  localparam [3:0] P = C;
  bar #(.Q(P)) u1(.x(1'b0), .y(y), .a(a));
endmodule
module bar #(parameter Q = 0) (input [7:0] x, output y, input a);
endmodule
