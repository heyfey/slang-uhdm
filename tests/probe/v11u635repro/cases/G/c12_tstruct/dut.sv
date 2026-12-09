package p;
typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
typedef struct packed { t a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
