package p;
  parameter int W = 4;
  typedef logic signed [W-1:0] t_t;
endpackage
module dut import p::*; (input t_t a, output t_t b);
  assign b = a;
endmodule
