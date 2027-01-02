module top(input a, input [15:0] v, output y);
  parameter A = 2'b10;
  localparam [3:0] B = A;
  localparam [7:0] P = B;
  foo u1(.x({P, 8'h0}), .y(y), .a(a));
endmodule
