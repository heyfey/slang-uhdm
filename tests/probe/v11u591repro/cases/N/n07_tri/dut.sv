`timescale 1ns/1ps
module dut(output wire [63:0] o);
  tri time w = 9ns;
  assign o = w;
endmodule
