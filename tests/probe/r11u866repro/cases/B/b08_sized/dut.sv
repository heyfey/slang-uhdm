// the pair of b07: the same literal outside a concatenation keeps the
// base's form
module top(input logic a);
  foo #(.W(4'b1010)) u1(.x(a));
endmodule
