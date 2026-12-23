package p;
  typedef logic [3:0] v_t;
  typedef v_t u_t;
  typedef struct packed { u_t m; logic [1:0] o; } s_t;
endpackage
module top (input p::s_t i, output logic [3:0] o);
  assign o = i.m;
endmodule
