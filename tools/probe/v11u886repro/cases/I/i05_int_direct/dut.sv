module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam int P = A;
  foo u1(.x(v[P]), .y(y), .a(a));
endmodule
