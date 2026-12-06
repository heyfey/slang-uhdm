`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter time P = 68'h1;
  assign o = P;
endmodule
