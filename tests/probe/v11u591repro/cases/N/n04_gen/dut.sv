`timescale 1ns/1ps
module dut(output wire [63:0] o);
  if (1) begin : g
    wire time w = 9ns;
  end
  assign o = g.w;
endmodule
