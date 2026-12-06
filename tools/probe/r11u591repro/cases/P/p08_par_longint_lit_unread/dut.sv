`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter longint P = 5ns;
  assign o = 0;
endmodule
