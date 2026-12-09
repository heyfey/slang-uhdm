package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  import p::*;
  typedef struct packed { t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
