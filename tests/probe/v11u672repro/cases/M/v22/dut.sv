package p;
  typedef logic [1:0] t;
endpackage
module c3(output logic o);
  p::t [1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
module c2(output logic o);
  p::t [1:0][3:0] y;
  always_comb y = '0;
  c3 u(.o(o));
endmodule
module top(output logic o);
  p::t [1:0][3:0] z;
  always_comb z = '0;
  c2 u(.o(o));
endmodule
