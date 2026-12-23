`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire time #2 w = 9ns;
  assign o = w;
endmodule
