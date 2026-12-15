package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut import p::*; (input t_t a [2], output t_t b [2]);
  assign b = a;
endmodule
