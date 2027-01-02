module top(input a, output y);
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
module foo(input [3:0] x, output y, input a);
endmodule
