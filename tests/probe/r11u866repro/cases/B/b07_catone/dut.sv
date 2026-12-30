// a concatenation of one literal is the binary form too
module top(input logic a);
  foo #(.W({4'b1010})) u1(.x(a));
endmodule
