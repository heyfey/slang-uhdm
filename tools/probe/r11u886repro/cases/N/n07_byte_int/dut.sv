module top(input a, output y);
  parameter byte A = 3;
  localparam int P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
