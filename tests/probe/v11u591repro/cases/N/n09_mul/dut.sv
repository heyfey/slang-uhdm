`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire time w = 2 * 9ns;
  assign o = w;
endmodule
