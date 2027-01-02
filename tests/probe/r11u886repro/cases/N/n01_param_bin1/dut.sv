module top(input a, output y);
  parameter A = 1'b1;
  parameter [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
