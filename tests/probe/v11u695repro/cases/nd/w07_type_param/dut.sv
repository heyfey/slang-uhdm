package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module leaf #(parameter type T = p::sh_t) (input logic [15:0] r, output logic [15:0] o);
  T v;
  assign v = r;
  assign o = v;
endmodule
module top (input logic [15:0] r, output logic [15:0] o);
  leaf u (r, o);
endmodule
