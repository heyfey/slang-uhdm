package p;
  typedef logic [1:0] t;
endpackage
module ch(output logic o);
  p::t [1:0][3:0] x;
  always_comb x = '0;
  assign o = ^x;
endmodule
module top(output logic [1:0] o, output logic [1:0] q);
  ch u0(.o(o[0]));
  ch u1(.o(o[1]));
  ch ua[1:0](.o(q));
endmodule
