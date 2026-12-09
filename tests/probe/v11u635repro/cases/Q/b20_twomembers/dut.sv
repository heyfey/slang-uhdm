package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [1:0] m1, m2; } s_t;
  s_t s;
  assign o = s;
endmodule
