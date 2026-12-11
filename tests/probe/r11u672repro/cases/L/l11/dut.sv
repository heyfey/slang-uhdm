package p;
  typedef logic [1:0] t;
  typedef bit [1:0] tb;
endpackage
module sub ();
  p::t [1:0][7:0] x;
endmodule
module dut ();
  sub u1 ();
  sub u2 ();
endmodule
