package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
  a_t [1:0] pv;
endpackage
module top(output logic [15:0] o);
  assign o = p::pv;
endmodule
