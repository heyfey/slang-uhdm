`timescale 1ns/1ps
module dut(output logic [63:0] o);
  parameter logic [3:0] P = 20ns;
  assign o = P;
endmodule
