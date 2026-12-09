package p;
  typedef struct packed { logic a; } s0_t;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
endpackage
interface bif #(parameter type T = p::s0_t) ();
  T u;
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u.a;
endmodule
