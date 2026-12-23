package p;
  typedef logic [1:0] t;
endpackage
module dut ();
  p::t [7:0] y;
  p::t [1:0][7:0] x;
endmodule
