package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
endpackage
module dut (input p::t_t a, output p::t_t b);
  assign b = a;
endmodule
