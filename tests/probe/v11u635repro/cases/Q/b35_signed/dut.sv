package p;
typedef logic signed [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef struct packed { p::t [3:0] m; } s_t;
  s_t s;
  assign o = s;
endmodule
