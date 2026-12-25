`define C(X) .a(X)
`define I(X) sub u(`C(X), .y(y));
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  `I(a)
endmodule
