package p;
typedef logic [1:0] t;
typedef struct packed { struct packed { t [1:0] a; } in; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
