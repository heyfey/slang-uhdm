module top(input a, input [15:0] v, output y);
  parameter A = 1'b1 + 1'b0;
  localparam [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
