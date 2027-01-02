module top(input a, output y);
  parameter A = 1'b1;
  localparam int P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
