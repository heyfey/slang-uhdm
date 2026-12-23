`timescale 1ns/1ps
module dut(output logic [7:0] t [2]);
  assign t[0] = 3ns;
  assign t[1] = 1.5ns;
endmodule
