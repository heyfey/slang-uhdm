module top(input a, output y);
  parameter A = 4'hA;
  localparam logic [7:0] P = A;
  foo u1(.x(P), .y(y), .a(a));
endmodule
