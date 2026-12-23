`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter time P = 'b101;
  assign o = P;
endmodule
