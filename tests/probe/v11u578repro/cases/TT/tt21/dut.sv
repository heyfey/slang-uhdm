`timescale 1ns/1ps
module dut(output logic [63:0] t);
  assign t[31:0] = 2ns;
  assign t[63:32] = '0;
endmodule
