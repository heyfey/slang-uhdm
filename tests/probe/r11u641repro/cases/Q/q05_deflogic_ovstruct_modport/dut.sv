interface bif #(parameter type T = logic) ();
  T u;
  modport s (input u);
endinterface
module c (bif.s inp, output logic o);
  assign o = inp.u[0];
endmodule
module dut (output logic o);
  typedef struct packed { logic a; logic [5:0] b; } s_t;
  bif #(.T(s_t)) b ();
  c u (.inp(b), .o(o));
endmodule
