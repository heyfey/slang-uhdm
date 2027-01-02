module top(input a, output y);
  parameter A = 1'b1;
  localparam int P = 1;
  foo u1(.x(P), .y(y), .a(a));
endmodule
