`timescale 1ns/1ps
module dut (output logic [3:0] o);
  wire [3:0] w = 20ns;
  assign o = w;
endmodule
