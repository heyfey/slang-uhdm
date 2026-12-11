package p;
  typedef logic [1:0] t;
endpackage
module top(output logic o);
  p::t [1:0][1:0][1:0][1:0] x;
  assign x = '0;
  assign o = ^x;
endmodule
