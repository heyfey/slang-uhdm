`timescale 1ns/1ps
module dut(output logic o);
  time r;
  assign r = 2ns;
  assign o = 1'b0;
endmodule
