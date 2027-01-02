module top(input a, input [15:0] v, output y);
  parameter A = 3'd5;
  localparam int P = A;
  foo u1(.x({P, 8'h0}), .y(y), .a(a));
endmodule
