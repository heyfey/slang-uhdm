module top(input a, output y);
  parameter [1:0] A = 2;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
