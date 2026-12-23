package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  assign o = $bits(t_t);
endmodule
