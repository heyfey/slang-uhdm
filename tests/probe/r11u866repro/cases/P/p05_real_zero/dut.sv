// a `real` parameter of value 0.000: the parent's UINT:0 of 64 bits
module top(input logic a);
  parameter real PZ = 0.000;
  foo #(.W(PZ)) u1(.x(a));
endmodule
