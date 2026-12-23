package p; localparam N = 1024; localparam W = $clog2(N); endpackage
module dut import p::*; (input logic [9:0] a, output logic [9:0] o);
  typedef logic [W-1:0] t_t;
  t_t x;
  assign x = a;
  assign o = x;
endmodule
