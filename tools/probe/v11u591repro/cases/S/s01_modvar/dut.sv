`timescale 1ns/1ps
module dut(output logic [63:0] o);
  time t = 5ns;
  assign o = t;
endmodule
