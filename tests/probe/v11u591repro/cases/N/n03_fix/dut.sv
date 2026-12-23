`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire time w = 1.5ns;
  assign o = w;
endmodule
