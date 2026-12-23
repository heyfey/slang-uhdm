`timescale 1ns/1ps
module dut(output logic [63:0] t);
  wire [63:0] w = 5ns;
  assign t = w;
endmodule
