package p;
typedef bit [3:0] t;
typedef struct packed { t [0:0] a; logic b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
