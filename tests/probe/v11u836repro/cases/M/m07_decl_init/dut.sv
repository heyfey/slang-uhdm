`define D wire w = a;
module top(input logic a, output logic y);
  `D
  assign y = w;
endmodule
