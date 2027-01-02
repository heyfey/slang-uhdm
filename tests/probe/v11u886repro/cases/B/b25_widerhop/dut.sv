module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [7:0] B = A;
  localparam [3:0] P = B;
  foo u1(.x(P), .y(y), .a(a));
endmodule
