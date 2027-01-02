module top(input a, input [15:0] v, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1(.x({P{a}}), .y(y), .a(a));
endmodule
