package p;
typedef logic [3:0] t;
typedef struct packed { struct packed { t a; } in; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
