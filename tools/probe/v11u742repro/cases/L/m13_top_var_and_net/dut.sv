package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input logic [3:0] a, output logic [3:0] b);
  var t_t v;
  wire t_t w;
  assign w = a;
  always_comb v = w;
  assign b = v;
endmodule
