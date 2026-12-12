package p;
  typedef logic [31:0] ele_t;
  typedef ele_t [1:0] sh_t;
endpackage
module top(input logic [63:0] r, output logic [63:0] o);
  typedef struct packed { p::sh_t m; } s_t;
  s_t v;
  assign v = r;
  assign o = v.m;
endmodule
