module top(input a, output y);
  parameter A = 4'sd3;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
