package p;
  typedef logic [1:0] v_t;
  typedef v_t u_t;
  typedef struct packed { u_t m; logic [1:0] k; } s_t;
endpackage

module top (input p::s_t i, output logic o);
  assign o = i.m[0];
endmodule
