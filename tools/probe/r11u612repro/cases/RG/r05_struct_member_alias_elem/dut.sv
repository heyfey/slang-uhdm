package q;
  typedef logic [0:0] r_t;
endpackage
package p;
  parameter int unsigned N = 2;
  typedef struct packed { q::r_t [N-1:0] v; logic [3:0] w; } s_t;
endpackage
module top(output p::s_t o);
  assign o = '0;
endmodule
