package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; #(parameter int M = 2) (input logic [11:0] a, output logic [11:0] o);
  typedef logic [W+M-1:0] t_t;
  t_t x;
  assign x = a;
  assign o = x;
endmodule
