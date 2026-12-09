package p2;
typedef logic [1:0] t2;
endpackage
package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [1:0] m; p2::t2 [3:0] n; } s_t;
endpackage
module top(output logic [15:0] o);
  q::s_t s;
  assign o = s;
endmodule
