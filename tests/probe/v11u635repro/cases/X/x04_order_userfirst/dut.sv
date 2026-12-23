package p;
typedef logic [3:0] t;
endpackage
package q;
typedef struct packed { p::t [1:0] m; } s_t;
endpackage
package r;
typedef struct packed { p::t [1:0] n; logic x; } u_t;
endpackage
module top(output logic [8:0] o);
  r::u_t u;
  q::s_t s;
  assign o = u ^ {1'b0, s};
endmodule
