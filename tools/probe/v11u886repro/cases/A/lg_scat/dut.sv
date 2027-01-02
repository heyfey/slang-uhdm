module top(input a, input [15:0] v, output y);
  parameter A = 2'b11;
  localparam logic [7:0] P = A;
  foo u1(.x({P, 8'h0}), .y(y), .a(a));
endmodule
