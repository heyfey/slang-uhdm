package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module dut #(parameter int N = 2) ();
  p::t [N-1:0][7:0] x;
endmodule
module top ();
  dut #(.N(3)) u ();
endmodule
