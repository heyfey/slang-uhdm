`define K(x) x``ic
module top(input logic b, output logic y);
  `K(log) a;
  assign a = b;
  assign y = a;
endmodule
