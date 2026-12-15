package p;
  parameter int W = 3;
  typedef logic [W:0] t_t;
endpackage
module dut import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
