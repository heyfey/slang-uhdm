`define I(X) sub u(.a(X));
module sub(input logic a, input logic b = 1'b1);
endmodule
module top(input logic a);
  `I(a)
endmodule
