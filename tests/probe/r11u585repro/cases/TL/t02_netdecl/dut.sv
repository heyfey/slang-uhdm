`timescale 1ns/1ps
module dut (output logic [63:0] o);
  wire [63:0] w = 2ns;
  assign o = w;
endmodule
