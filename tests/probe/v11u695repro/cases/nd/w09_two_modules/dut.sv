package p;
  typedef logic [7:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module ma (input logic [15:0] r, output logic [15:0] o);
  p::sh_t v;
  assign v = r;
  assign o = v;
endmodule
module mb (input logic [15:0] r, output logic [15:0] o);
  p::sh_t w;
  assign w = ~r;
  assign o = w;
endmodule
module top (input logic [15:0] r, output logic [15:0] o1, o2);
  ma a (r, o1);
  mb b (r, o2);
endmodule
