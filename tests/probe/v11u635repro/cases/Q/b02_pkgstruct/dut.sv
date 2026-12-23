package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [3:0] m; } s_t;
endpackage
module top(output logic [15:0] o);
  q::s_t s;
  assign o = s;
endmodule
