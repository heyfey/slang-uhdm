// the pair of p01: a literal override (written on the base too)
module top(input logic a);
  parameter P = 2;
  foo #(.W(4)) u1(.x(a));
endmodule
