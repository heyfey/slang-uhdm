package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [3:0] m; } s_t;
endpackage
package q2;
typedef struct packed { p::t [3:0] m; } s2_t;
endpackage
module top(output logic [15:0] o);
  q::s_t s;
  q2::s2_t s2;
  assign o = s ^ s2;
endmodule
