`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire time w = 4'h9;
  assign o = w;
endmodule
