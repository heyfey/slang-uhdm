package p;
  typedef logic [1:0] t;
  typedef t t2;
endpackage
module top(output logic o);
  p::t2 [1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
