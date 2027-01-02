module top(input a, output y);
  parameter integer A = 1;
  localparam int P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
