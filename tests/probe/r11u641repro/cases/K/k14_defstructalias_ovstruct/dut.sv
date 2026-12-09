typedef struct packed { logic a; } s0_t;
interface bif #(parameter type T = s0_t) ();
  T u;
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u.a;
endmodule
