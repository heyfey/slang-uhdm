`timescale 1ns/1ps
module dut(output logic [1:0][31:0] t);
  assign t[0] = 2ns;
  assign t[1] = 32'd0;
endmodule
