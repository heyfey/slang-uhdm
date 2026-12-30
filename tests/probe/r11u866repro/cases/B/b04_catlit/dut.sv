// a concatenation of sized literals: BIN of the joined bits
module top(input logic a);
  foo #(.W({2'b01, 2'b10})) u1(.x(a));
endmodule
