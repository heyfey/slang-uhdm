`timescale 1ns/1ps
module dut(output wire [63:0] o);
  wire time a = 9ns, b = 5ps;
  assign o = a + b;
endmodule
