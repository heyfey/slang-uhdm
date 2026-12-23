package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [10:0] a, output logic [10:0] o);
  typedef logic [W:0] t_t;
  t_t x;
  assign x = a;
  assign o = x;
endmodule
