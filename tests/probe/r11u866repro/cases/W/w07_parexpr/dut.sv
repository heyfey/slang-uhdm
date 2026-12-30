// an operation over a parameter and a literal
module top(input logic a);
  parameter P = 2;
  foo u1(.x(P + 1));
endmodule
