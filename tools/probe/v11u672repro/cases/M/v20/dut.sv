package p;
  typedef logic [1:0] t;
endpackage
module top(output logic o);
  p::t [1:0][3:0] x;
  p::t [1:0] y;
  assign x = '0;
  assign y = '0;
  assign o = ^x ^ ^y;
endmodule
