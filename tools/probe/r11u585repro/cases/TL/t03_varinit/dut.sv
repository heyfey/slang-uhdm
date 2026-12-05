`timescale 1ns/1ps
module dut (output logic [63:0] o);
  logic [63:0] v = 2ns;
  assign o = v;
endmodule
