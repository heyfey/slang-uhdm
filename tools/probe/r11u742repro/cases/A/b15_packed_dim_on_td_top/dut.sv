package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input t_t [1:0] a, output t_t [1:0] b);
  assign b = a;
endmodule
