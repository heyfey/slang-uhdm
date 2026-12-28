// v848 grid P: control of p03 without the package p
module top(input logic i, output logic o);
  wire \p::q ;
  assign \p::q = i;
  assign o = \p::q ;
endmodule
