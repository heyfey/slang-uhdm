package p;
parameter int W = 3;
typedef logic [W:0] t;
endpackage
module top(output logic [7:0] o);
  typedef struct packed { p::t [1:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
