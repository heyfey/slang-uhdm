`define I(X) sub u(X, y);
module sub(input logic a, output logic y);
  assign y = a;
endmodule
module top(input logic a, output logic y);
  `I(a)
endmodule
