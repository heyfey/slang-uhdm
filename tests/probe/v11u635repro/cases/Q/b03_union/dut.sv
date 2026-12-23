package p;
typedef logic [3:0] t;
endpackage
module top(output logic [15:0] o);
  typedef union packed { p::t [3:0] m; logic [15:0] r; } s_t;
  s_t s;
  assign o = s;
endmodule
