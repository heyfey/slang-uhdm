package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
program prg import p::*; (input logic [9:0] a);
  typedef logic [W-1:0] t_t;
  t_t x;
  initial x = a;
endprogram
