`define I sub u(.a(a));
module sub(input logic a, input logic b = 1'b1, output logic y);
  assign y = a & b;
endmodule
module top(input logic a);
  `I
endmodule
