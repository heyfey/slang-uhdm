module top(input a, output y);
  parameter A = 1'b1;
  localparam [1:0] B = A;
  localparam [3:0] P = B;
  foo u1(.x(P), .y(y), .a(a));
endmodule
