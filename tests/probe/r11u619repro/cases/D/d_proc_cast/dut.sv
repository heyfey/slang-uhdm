package pk; parameter logic [31:0] P = 32'(7'h73); endpackage
module dut import pk::*; (input logic [31:0] a, output logic o);
  always_comb o = a == P;
endmodule
