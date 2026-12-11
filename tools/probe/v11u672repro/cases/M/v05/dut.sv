package p;
  typedef logic t;
endpackage
module top(output logic o);
  p::t [1:0][3:0] x;
  assign x = '0;
  assign o = ^x;
endmodule
