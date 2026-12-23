package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut #(parameter int N = 2, parameter int W = 8) ();
  p::t [N-1:0][W-1:0] x;
endmodule
