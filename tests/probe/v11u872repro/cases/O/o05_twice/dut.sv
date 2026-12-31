package p;
  localparam int Z = 0;
`define NM A
`include "x.vh"
`undef NM
  localparam int M = 0;
`define NM B
`include "x.vh"
`undef NM
  localparam int N = 0;
endpackage
module top;
  import p::*;
  logic [Z+A+M+B+N:0] v;
endmodule
