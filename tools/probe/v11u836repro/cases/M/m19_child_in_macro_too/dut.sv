`define SUB module sub(input logic a, input logic b = 1'b0); endmodule
`define I sub u(.a(a));
`SUB
module top(input logic a);
  `I
endmodule
