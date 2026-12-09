package p;
typedef logic [3:0] t;
endpackage
typedef struct packed { p::t [3:0] m; } s_t;
module top(output logic [15:0] o);
  s_t s;
  assign o = s;
endmodule
