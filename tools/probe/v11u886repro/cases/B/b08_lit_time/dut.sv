module top(input a, input [15:0] v, output y);
  parameter A = 1ns;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
