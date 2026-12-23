package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [0:1] sh_t;
endpackage
module top (input logic [15:0] r, output logic [15:0] o);
  p::sh_t v;
  assign v = r;
  assign o = v;
endmodule
