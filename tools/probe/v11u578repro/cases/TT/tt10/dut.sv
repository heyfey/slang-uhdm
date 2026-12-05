`timescale 1ns/1ps
module dut(input logic a, output logic t);
  assign #1ns t = a;
endmodule
