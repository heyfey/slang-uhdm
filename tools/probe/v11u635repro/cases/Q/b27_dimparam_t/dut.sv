package p;
parameter int W = 4;
typedef logic [W-1:0] t;
endpackage
package q;
typedef struct packed { p::t [p::W-1:0] m; } s_t;
endpackage
module top(output logic [15:0] o);
  q::s_t s;
  assign o = s;
endmodule
