`timescale 1ns/1ps
module dut(output logic [63:0] t);
  logic [63:0] u = 2ns;
  assign t = 1ns + 1;
endmodule
