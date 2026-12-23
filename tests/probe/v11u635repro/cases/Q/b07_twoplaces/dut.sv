package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [3:0] m; } s_t;
  typedef struct packed { p::t [3:0] n; } u_t;
  p::t [3:0] v;
  s_t s;
  u_t u;
  assign o = s ^ u ^ v;
endmodule
