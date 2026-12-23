package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; #(parameter int M = 10) (input logic [9:0] a, output logic [9:0] o);
  typedef logic [M-1:0] t_t;
  t_t x;
  assign x = a;
  assign o = x;
endmodule
