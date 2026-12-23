package p;
parameter int N = 2;
typedef logic [1:0] t;
typedef struct packed { t [N-1:0] a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
