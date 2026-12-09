package p;
typedef logic [3:0] t;
typedef struct packed { t [1:0] a; p::t [1:0] b; } s_t;
endpackage
module top(output logic [15:0] o);
  p::s_t s;
  assign o = s;
endmodule
