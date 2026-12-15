package p;
  parameter int W = 4;
  typedef logic [W-1:0] s_t;
  typedef s_t t_t;
endpackage
module dut import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
