`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter time P = 8'hFF;
  assign o = P;
endmodule
