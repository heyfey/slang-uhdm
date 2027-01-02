module top(input a, output y);
  parameter A = 3'd5;
  localparam [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
