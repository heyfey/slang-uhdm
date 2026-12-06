`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter time P = 36'h123456789;
  assign o = P;
endmodule
