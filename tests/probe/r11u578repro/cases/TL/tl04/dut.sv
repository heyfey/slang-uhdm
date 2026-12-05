`timescale 100ps/10ps
module dut(output logic [63:0] a, output logic [63:0] b);
  assign a = 2.1ms;
  assign b = 1_0ns;
endmodule
module unit_decl(output logic [63:0] t_ns, output logic [63:0] t_half);
  timeunit 1ns / 1ps;
  assign t_ns   = 1ns;
  assign t_half = 0.5us;
endmodule
