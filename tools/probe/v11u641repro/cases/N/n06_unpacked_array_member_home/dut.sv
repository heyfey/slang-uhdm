interface bif #(parameter type T = logic) ();
  T u [2];
endinterface
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  assign o = b.u[0].a;
endmodule
