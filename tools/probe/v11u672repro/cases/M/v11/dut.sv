package p;
  typedef logic [1:0] t;
endpackage
module top(output logic o, output logic [1:0] r);
  p::t [1:0][3:0] x;
  assign x = '0;
  assign r = x[1][2];
  assign o = x[1][2][0];
endmodule
