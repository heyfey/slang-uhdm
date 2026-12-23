package p;
typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
