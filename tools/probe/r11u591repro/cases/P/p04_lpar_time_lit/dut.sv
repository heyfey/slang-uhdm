`timescale 1ns/1ps
module dut(output logic [63:0] o);
  localparam time P = 5ns;
  assign o = P;
endmodule
