`timescale 1ns/1ps
module dut(output logic [63:0] t);
  localparam time P = 3ns;
  assign t = P;
endmodule
