`timescale 1ns/1ps
module dut (output int o);
  wire integer w = 2ns;
  assign o = w;
endmodule
