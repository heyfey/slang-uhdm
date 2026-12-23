package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { struct packed { p::t [3:0] m; } in; } s_t;
  s_t s;
  assign o = s;
endmodule
