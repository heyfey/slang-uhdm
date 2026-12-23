package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  parameter t_t On = 4'b0101;
endpackage
module dut (input p::t_t a, output p::t_t b);
  assign b = a;
endmodule
