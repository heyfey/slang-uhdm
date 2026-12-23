package p;
  typedef logic [1:0] t;
endpackage
module top #(parameter int N = 2)(output logic o);
  p::t [N-1:0][3:0] x;
  assign x = '0;
  assign o = ^x;
endmodule
