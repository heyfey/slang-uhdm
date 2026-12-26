`include "inc.svh"
module dut(input logic x, input logic e, output logic y);
  `INST(u_a, x)
endmodule
module sub #(parameter int W = 1) (input logic [W-1:0] a, input logic b, output logic [W-1:0] y);
  assign y = b ? a : ~a;
endmodule
