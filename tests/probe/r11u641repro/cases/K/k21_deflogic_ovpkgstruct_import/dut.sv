package pk;
  typedef struct packed { logic a; logic [5:0] b; } s_t;
endpackage
interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut import pk::*; (output logic o);
  bif #(.T(s_t)) b ();
  assign o = b.u.a;
endmodule
