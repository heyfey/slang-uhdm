`timescale 1ps/1fs
module dut(output logic [63:0] o);
  parameter time P = 5ns;
  assign o = P;
endmodule
