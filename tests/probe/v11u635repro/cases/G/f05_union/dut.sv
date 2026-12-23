package p;
typedef logic [1:0] t;
typedef union packed { t [1:0] a; logic [3:0] b; } s_t;
endpackage
module top(output logic [3:0] o);
  p::s_t s;
  assign o = s;
endmodule
