`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire [63:0] w = 9ns;
  assign o = w;
endmodule
