package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t a; p::t [2:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
