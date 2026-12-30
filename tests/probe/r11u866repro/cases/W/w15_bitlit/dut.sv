// the pair of w14: a literal index (written on the base too)
module top(input logic [3:0] v);
  parameter P = 2;
  foo u1(.x(v[1]));
endmodule
