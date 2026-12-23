`timescale 1ns/1ps
module dut(output logic [63:0] o);
  longint t = 5ns;
  assign o = t;
endmodule
