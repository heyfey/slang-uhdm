package p;
typedef logic [3:0] t;
typedef struct packed { t a; logic b; } s_t;
endpackage
module m2(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
module top(output logic [4:0] o, output logic [4:0] o2);
  p::s_t s;
  assign o = s;
  m2 u(.o(o2));
endmodule
