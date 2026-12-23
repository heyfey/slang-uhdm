package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct { p::t m [2]; } s_t;
  s_t s;
  assign o = {s.m[0], s.m[1], 8'h0};
endmodule
