package p; localparam int unsigned N = 1024; localparam int unsigned W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [7:0] t_t [W-1:0];
  t_t x;
  assign x[0] = a[7:0];
  assign o = {2'b0, x[0]};
endmodule
