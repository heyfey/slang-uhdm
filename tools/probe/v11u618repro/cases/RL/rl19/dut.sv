`timescale 1ns/1ps
module top(output real o);
  parameter realtime T = 1.5ns / 0;
  parameter real P = 2.5 * 1.0 / 0.0;
  assign o = P;
endmodule
