`timescale 1ns/1ps
module dut(output logic [63:0] t);
  assign t = 1ns + 2ns;
endmodule
