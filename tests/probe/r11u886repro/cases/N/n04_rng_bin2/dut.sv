module top(input a, output y);
  parameter A = 2'b10;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
