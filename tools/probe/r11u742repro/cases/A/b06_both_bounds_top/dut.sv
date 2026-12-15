package p;
  parameter int W = 4;
  parameter int R = 0;
  typedef logic [W-1:R] t_t;
endpackage
module dut import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
