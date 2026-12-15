package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input t_t a, output t_t b);
  t_t x;
  assign x = a;
  assign b = x;
endmodule
