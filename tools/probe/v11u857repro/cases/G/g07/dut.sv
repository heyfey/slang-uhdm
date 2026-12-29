`timescale 1ns/1ps
module top(input a, c, output y, z);
  not #(1ns) n0 (y, a);
  assign z = a;
endmodule
