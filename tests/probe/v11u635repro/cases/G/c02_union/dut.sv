package p;
typedef logic [4:0] t;
typedef union packed { t a; logic [4:0] b; } s_t;
endpackage
module top(output logic [4:0] o);
  p::s_t s;
  assign o = s;
endmodule
