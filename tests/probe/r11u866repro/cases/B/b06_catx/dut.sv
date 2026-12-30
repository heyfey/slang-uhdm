// an x bit of a concatenation is `X`
module top(input logic a);
  foo #(.W({1'bx, 2'b01})) u1(.x(a));
endmodule
