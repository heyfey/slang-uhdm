`timescale 1ns/1ps
module dut(output wire [63:0] o);
  typedef time tt_t;
  wire tt_t w = 9ns;
  assign o = w;
endmodule
