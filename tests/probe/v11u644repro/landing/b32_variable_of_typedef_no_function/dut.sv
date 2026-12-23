package p;
  typedef logic [3:0] t_t;
endpackage
module top import p::*; (input logic s, output logic [3:0] o);
  t_t v;
  assign v = {4{s}};
  assign o = v;
endmodule
