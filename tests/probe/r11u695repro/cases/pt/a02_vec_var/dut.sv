package p;
  typedef logic [31:0] ele_t;
  typedef logic [1:0][31:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  p::sh_t src;
  assign src = r;
  assign o = src;
endmodule
