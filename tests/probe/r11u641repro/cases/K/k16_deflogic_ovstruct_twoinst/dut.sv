interface bif #(parameter type T = logic) ();
  T u;
endinterface
module dut (output logic o, output logic p);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  bif c ();
  assign o = b.u.a;
  assign p = c.u;
endmodule
