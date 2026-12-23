`timescale 1ns/1ps
module dut(output logic [63:0] t);
  assign t[7:0] = 8'd1;
  assign t[63:8] = 1ns;
endmodule
