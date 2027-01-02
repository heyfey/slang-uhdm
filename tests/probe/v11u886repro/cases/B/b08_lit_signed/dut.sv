module top(input a, input [15:0] v, output y);
  parameter A = 2'sb01;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
