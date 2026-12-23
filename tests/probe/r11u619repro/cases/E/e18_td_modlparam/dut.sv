package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  localparam int M = 10;
  typedef logic [M-1:0] t_t;
  t_t x;
  assign x = a;
  assign o = x;
endmodule
