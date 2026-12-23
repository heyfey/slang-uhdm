`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter time P = 64'hFFFF_FFFF_FFFF_FFFF;
  assign o = P;
endmodule
