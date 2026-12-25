`define I(S) sub u(.a(S), .y(y));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic [1:0] a, output logic y);
  `I(a[1])
endmodule
