`define C(a, b) a``b
module top(input logic b, output logic y);
  logic x_q;
  assign `C(x_, q) = b;
  assign y = x_q;
endmodule
