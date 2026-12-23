typedef struct packed { logic a; } s0_t;
interface bif #(parameter type T = s0_t) ();
  T u;
  modport s (input u);
endinterface
module c (bif.s inp, output logic o);
  assign o = inp.u.a;
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
