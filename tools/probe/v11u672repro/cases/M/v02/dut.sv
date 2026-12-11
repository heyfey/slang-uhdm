package p;
  typedef logic [1:0] t;
endpackage
module c3(output logic o);
  p::t [1:0][3:0] x;
  assign x = '0;
  assign o = ^x;
endmodule
module c2(output logic o);
  p::t [1:0][3:0] y;
  assign y = '0;
  c3 u(.o(o));
endmodule
module top(output logic o);
  p::t [1:0][3:0] z;
  assign z = '0;
  c2 u(.o(o));
endmodule
