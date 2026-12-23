`timescale 1ns/1ps
module dut (output logic [63:0] o);
  assign o = 2ns + 1ns;
endmodule
