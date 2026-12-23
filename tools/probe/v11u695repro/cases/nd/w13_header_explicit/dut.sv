package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top import p::sh_t; (input logic [15:0] r, output logic [15:0] o);
  sh_t v;
  assign v = r;
  assign o = v;
endmodule
