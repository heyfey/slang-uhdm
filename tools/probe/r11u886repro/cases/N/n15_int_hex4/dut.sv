module top(input a, output y);
  parameter A = 4'hA;
  localparam int P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
